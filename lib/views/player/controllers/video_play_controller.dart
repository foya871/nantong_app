/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:56:27
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/player/controllers/video_play_controller.dart
 */

import 'dart:async';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:nantong_app/components/announcement/announcement.dart';
import 'package:nantong_app/components/common_permission_alert.dart';
import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/env/environment_service.dart';
import 'package:nantong_app/model/advertisements/ad_resp_model.dart';
import 'package:nantong_app/model/blogger/blogger_video_collection.dart';

import 'package:nantong_app/model/play/cdn_model.dart';
import 'package:nantong_app/model/play/video_detail_model.dart';
import 'package:nantong_app/model/serial_model.dart';
import 'package:nantong_app/utils/busy_future.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';
import 'package:nantong_app/utils/logger.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/views/player/views/av_permission_ui.dart';
import '../../../components/diolog/dialog.dart';
import '../../../http/service/api_service.dart';
import '../../../model/play/time_discount_model.dart';
import '../../../model/video_base_model.dart';
import '../../../routes/routes.dart';

class VideoPlayController extends GetxController with BusyFuture {
  static const aspRatio = 400 / 236.0;
  static double get videoH => Get.width / aspRatio;

  bool playerInitialized = false;

  TimeDiscountModel? discountModel;
  VideoDetail currentVideo = VideoDetail.fromJson({});
  List<VideoBaseModel> guessLikeItems = List<VideoBaseModel>.of([]);
  List<BloggerVideoCollectionModel> collects =
      List<BloggerVideoCollectionModel>.of([]);

  ///剧集
  SerialModel? serialModel;
  List<VideoBaseModel> representWorks = [];

  List<CdnRsp> lines = [];
  final us = Get.find<UserService>();
  late CdnRsp selectCdn;
  bool showTip = false;
  static const permissionDialogTag = 'videoplayerrrrrr';

  VideoController? playerVC;
  Player? player;
  StreamSubscription<bool>? _completePosSubs;
  StreamSubscription<bool>? _playingSubs;
  StreamSubscription<Duration>? _postionSubs;

  ///左下角倒计时广告
  RxInt adTimerCount = 0.obs;
  int discountTime = 0;
  bool showMarkAd = false;
  Timer? timer;
  var markAd = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_MARK);

  ///暂停广告
  AdvertisementInfos? stopAd;
  bool showStopAd = false;
  bool _startPlay = false;

  ///左下角小图标广告
  void resetleftBottomAd() {
    timer?.cancel();
    showMarkAd = false;
    markAd = initWeightAdvertisementInfo(AdPlaceNameEnum.PLAY_MARK);
    if (markAd != null) {
      adTimerCount.value = markAd!.minStaySecond ?? 15;
    }
  }

  ///左下角倒计时
  _leftBottomAdCountDown() {
    if (markAd == null) return;
    timer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (adTimerCount.value > 0) {
          adTimerCount.value -= 1;
        }
        // _updateUI();
      },
    );
  }

  void _updateUI() => update();

  ///暂停广告
  void resetStopAd() {
    final items = initSequenceAdvertisementInfo(AdPlaceNameEnum.VIDEO_PAUSED);
    if (items.isNotEmpty) {
      final randomIndex = Random().nextInt(items.length);
      stopAd = items[randomIndex];
    }
  }

  ///切换暂停广告
  void toggleShowStopAd() {
    showStopAd = !showStopAd;
    _updateUI();
  }

  @override
  void onInit() {
    us.updateAPIAssetsInfo();
    final id = int.tryParse(Get.parameters['id'] ?? '') ?? 0;

    showAllEntranceAds(
        justBullet: true,
        dismissAction: () {
          fetchVideoDetailByVideoId(id);
          getAllLines();
          _fetchDiscount();
        });

    super.onInit();
  }

  favCollection(int id) async {
    final favCollection = currentVideo.favoriteCollection ?? false;
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.favoriteUserCollect(
            collectionId: id,
            isCollect: favCollection,
          );
        });
    if (result) {
      currentVideo.favoriteCollection = !favCollection;
      _updateUI();
    }
  }

  ///切换播放源
  Future<void> fetchVideoDetailByVideoId(int videoId) async {
    final result = await busyCall(
      '$videoId',
      () => Api.fetchVideoDetailById(videoId: videoId),
    );
    if (!result.item1) return;
    final resp = result.item2;
    if (resp == null) return;
    resetleftBottomAd();
    resetStopAd();
    currentVideo = resp;
    selectCdn = resp.cdnRes!;
    _updateUI();
    representWorks = currentVideo.serialVideos ?? [];
    final playPath = currentVideo.authPlayUrl;
    changePlayPath(playPath);
    _getGuessLikeList(videoId: videoId, mark: currentVideo.mark ?? 1);
    _fetchCollectionListByUserId(resp.userId!);
    if (resp.videoSerial == true) {
      ///剧集
      serialModel =
          await Api.fetchSerialVideoList(serialId: currentVideo.serialId ?? 0);
      _updateUI();
    }
  }

  ///更换播放源
  changePlayPath(Uri _) async {
    playerInitialized = false;
    showTip = false;
    _startPlay = false;
    _updateUI();
    final videoURL = _.toString();
    logger.d("playPath:>>>>$videoURL");
    final config = PlayerConfiguration(
      muted: false, //web下静音可以实现自动播放
      title: '',
      osc: true,
      ready: () {
        playerInitialized = true;
        _updateUI();
      },
    );
    if (player != null) {
      ///
      player?.stop().then((_) {
        player!.open(Media(videoURL)).then((_) {
          playerInitialized = true;
          _updateUI();
        });
      });
    } else {
      player = Player(configuration: config);
      playerVC = VideoController(player!,
          configuration: const VideoControllerConfiguration(
              androidAttachSurfaceAfterVideoParameters: true));
      player!.open(Media(videoURL));
    }

    _addVideoListeners();
  }

  ///添加监听器
  void _addVideoListeners() {
    ///是否正在播放
    _playingSubs = player!.stream.playing.listen((event) {
      if (event) {
        ///正在播放
        if (!showMarkAd && adTimerCount > 0) {
          showMarkAd = true;
          _leftBottomAdCountDown();
        }
        if (showStopAd) {
          toggleShowStopAd();
        }
      } else {
        ///暂停了
        if (!showStopAd) {
          toggleShowStopAd();
        }
      }
    });

    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        if (currentVideo.canWatch == false) {
          showTip = true;
          _updateUI();
        }
      }
    });
    //播放位置
    _postionSubs = player!.stream.position.listen(_postionListener);
  }

  void _postionListener(Duration pos) async {
    if (pos.inMilliseconds > 500 && !kIsWeb && !_startPlay) {
      _startPlay = true;
      player!.seek(Duration.zero).then((_) {
        player!.play();
      });
    }
  }

  ///视频宽高比
  double videoAsp() {
    var w = currentVideo.width ?? 16.0;
    if (w == 0) w = 16;
    var h = currentVideo.height ?? 9.0;
    if (h == 0) h = 9.0;
    final asp = w / h;
    return asp;
  }

  ///销毁
  void _dispose() async {
    logger.d("destroy called,release memory!");
    _playingSubs?.cancel();
    _postionSubs?.cancel();
    _completePosSubs?.cancel();
    await _uploadWatchRC();
    player?.dispose();
  }

  @override
  void onClose() {
    _dispose();
    timer?.cancel();
    super.onClose();
  }

  ///切换线路
  void changeLine(CdnRsp resp) {
    selectCdn = resp;
    _updateUI();
  }

  void sureChangeLine() {
    currentVideo.cdnRes = selectCdn;
    changePlayPath(Environment.buildAuthPlayUrl(
        videoUrl: currentVideo.videoUrl,
        authKey: currentVideo.authKey,
        id: selectCdn.id));
  }

  /// 权限弹框
  void showFullPermissionUI() {
    if (SmartDialog.checkExist(tag: VideoPlayController.permissionDialogTag)) {
      return;
    }
    SmartDialog.show(
      alignment: Alignment.center,
      clickMaskDismiss: true,
      tag: VideoPlayController.permissionDialogTag,
      useAnimation: false,
      keepSingle: true,
      builder: (context) {
        return AvPermissionUI(
          model: currentVideo,
          payAction: () {
            purVideo();
            SmartDialog.dismiss(tag: VideoPlayController.permissionDialogTag);
          },
        );
      },
    );
  }

  ///业务操作接口处理

  ///猜你喜欢
  _getGuessLikeList({required int videoId, required int mark}) async {
    final items =
        await Api.fetchGuessLikeVideoList(videoId: videoId, mark: mark);
    if (items != null) {
      guessLikeItems = items;
      _updateUI();
    }
  }

  ///限时折扣
  _fetchDiscount() async {
    if (discountModel != null) return;
    final resp = await Api.timeDiscount();
    if (resp != null) discountModel = resp;
    _updateUI();
  }

  ///播放合集列表
  _fetchCollectionListByUserId(int userId) async {
    final players = await httpInstance.get<BloggerVideoCollectionModel>(
        url: 'bloggerCollection/queryCollectionByUser',
        queryMap: {'pageSize': 10, 'page': 1, 'userId': userId},
        complete: BloggerVideoCollectionModel.fromJson);
    if (players != null) {
      collects = players;
    }
  }

  int get _videoId => currentVideo.videoId ?? 0;

  //点赞
  likeVideo() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleLikeVideo(
              videoId: _videoId, needLike: !(currentVideo.like ?? false));
        });
    if (resp) {
      currentVideo.like = !currentVideo.like!;
      currentVideo.fakeLikes = currentVideo.like!
          ? currentVideo.fakeLikes! + 1
          : currentVideo.fakeLikes! - 1;
      _updateUI();
    }
  }

  //收藏
  favVideo() async {
    final resp = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.toggleFavVideo(
              videoId: _videoId, needFav: !(currentVideo.favorite ?? false));
        });
    if (resp) {
      currentVideo.favorite = !currentVideo.favorite!;
      _updateUI();
    }
  }

  /// 购买
  purVideo() async {
    if (us.assets.gold! < currentVideo.price!) {
      permission_alert(
        Get.context!,
        desc: "余额不足,请前往充值",
        oktitle: "去充值",
        okAction: () {
          Get.toNamed(Routes.recharge);
        },
      );
      return;
    }

    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.purVideo(videoId: _videoId);
        });
    if (result) {
      ///
      currentVideo.canWatch = true;
      showToast('购买成功!');
      fetchVideoDetailByVideoId(currentVideo.videoId!);
      us.updateAPIAssetsInfo();
    }
  }

  ///关注
  focusVideo() async {
    final result = await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          return await Api.focusAction(
              userId: currentVideo.userId!, attention: currentVideo.attention!);
        });
    if (result) {
      currentVideo.attention = !currentVideo.attention!;
      _updateUI();
    }
  }

  /// 获取全部的线路
  getAllLines() async {
    final rsp = await Api.fetchCdnLines();
    if (rsp != null) {
      lines = rsp;
    }
  }

  ///上报观影记录
  _uploadWatchRC() async {
    if (!playerInitialized) return;
    if (currentVideo.canWatch == false) return;
    final currentSeconds = player?.state.position.inSeconds ?? 0;
    if (currentSeconds < 5) return;
    //上报
    await Api.uploadWatchRc(
        duration: currentVideo.playTime ?? 0,
        lookType: _lookType(),
        videoId: currentVideo.videoId ?? 0,
        progress: currentSeconds);
  }

  ///观看方式 1:免费次数 2：vip观看 3： 金币观看 4：试看
  int _lookType() {
    /////视频类型：0-普通视频 1-VIP视频 2-付费视频
    int n = currentVideo.videoType!;
    switch (n) {
      case 0:
        return 1;
      case 1:
        return 2;
      case 2:
        return 3;
      default:
        return 0;
    }
  }
}
