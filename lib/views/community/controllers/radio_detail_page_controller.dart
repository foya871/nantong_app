import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/comment/comment_send_model.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/service/api_service.dart';
import '../../../model/community/audio_model.dart';

class RadioDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var dynamicId = 0.obs;
  var community = CommunityModel.fromJson({}).obs;
  final us = Get.find<UserService>().user;
  var hasMp3 = false.obs;

  VideoController? playerVC;
  Player? player;
  var playerInitialized = false.obs;
  AudioModel? audio;

  StreamSubscription<bool>? _completePosSubs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('受不了了，快掏出来填满我…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  var selectedIndex = 0.obs;
  late TabController tabController = TabController(length: 2, vsync: this);

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
      getDynamicInfo(dynamicId.value);
    }
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
    tabController.addListener(() {
      selectedIndex.value = tabController.index;
      setTabIndex(selectedIndex.value);
    });
  }

  @override
  void onClose() {
    focusNode.dispose();
    tabController.removeListener(() {});
    tabController.dispose();

    _completePosSubs?.cancel();
    player?.dispose();

    super.onClose();
  }

  ///添加监听器
  void _addVideoListeners() {
    ///播放完成
    _completePosSubs = player!.stream.completed.listen((event) {
      if (event) {
        player!.seek(Duration.zero).then((_) {
          player!.play();
        });
      }
    });
  }

  ///初始化播放器
  void _initPlayerAction() {
    if (audio != null) {
      final config = PlayerConfiguration(
        muted: false, //web下静音可以实现自动播放
        title: '',
        osc: true,
        ready: () {
          playerInitialized.value = true;
        },
      );
      player = Player(configuration: config);
      playerVC = VideoController(player!,
          configuration: VideoControllerConfiguration(
            enableHardwareAcceleration: !GetPlatform.isAndroid,
          ));
      player!.open(Media(audio?.audioUrl ?? ''));
      _addVideoListeners();
    }
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;
      if (result.contents == null) {
        hasMp3.value = false;
      } else {
        final v = result.contents!.firstWhereOrNull((v) => v.audio != null);
        audio = v?.audio;
        hasMp3.value = v != null;
      }
      _initPlayerAction();
    }
  }

  Future<bool> buyCommunity(int dynamicId) async {
    final result = await Api.buyCommunity(
      dynamicId: dynamicId,
    );

    return result;
  }

  Future handleComment() async {
    params.value.dynamicId = community.value.dynamicId;
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty) {
      showToast('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      showToast('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Future notifyDataSetChanged() async {
    bool canWatch = community.value.canWatch ?? false;
    community.update((data) {
      data?.canWatch = !canWatch;
      data?.reasonType = 0;
    });
    community.refresh();
  }

  Future setSelectedIndex(int index) async {
    selectedIndex.value = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    tabController.animateTo(index);
  }
}
