/*
 * @Author: wangdazhuang
 * @Date: 2024-08-19 11:55:58
 * @LastEditTime: 2025-06-25 16:50:16
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/player/video_play_page.dart
 */
import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/player/views/av_discount_new.dart';
import 'package:nantong_app/views/player/views/player_tab_widget.dart';
import 'package:nantong_app/views/player/views/permission_top_right_tip.dart';
import 'package:nantong_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';
import 'views/av_player_loading.dart';
import 'views/media_kit_custom_controls.dart' as custom;
import 'views/stop_ad.dart';

class VideoPlayPage extends StatelessWidget {
  const VideoPlayPage({super.key});

  _buildPlayer(VideoPlayController _, BuildContext context) {
    final unInitialized = !_.playerInitialized || _.player == null;
    if (unInitialized) return const AvPlayerLoading();
    final videoH = VideoPlayController.videoH;
    const themColor = COLOR.loading;
    final controls = MaterialVideoControlsTheme(
      normal: const MaterialVideoControlsThemeData(
          seekBarPositionColor: themColor,
          seekBarThumbColor: themColor,
          seekBarAlignment: Alignment.center),
      fullscreen: const MaterialVideoControlsThemeData(
        seekBarPositionColor: themColor,
        seekBarThumbColor: themColor,
        seekBarAlignment: Alignment.center,
      ),
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
        aspectRatio: _.videoAsp(),
      ),
    );
    // final videoAsp = _.videoAsp();
    return Video(
      key: Key('${_.currentVideo.videoId ?? 0}'),
      filterQuality: FilterQuality.none,
      controller: _.playerVC!,
      // aspectRatio: videoAsp,
      controls: (__) => controls,
      onEnterFullscreen: () async {
        _autoPlay(_, context);
      },
      onExitFullscreen: () async {
        _autoPlay(_, context);
      },
    );
  }

  _buildPlayerBox(VideoPlayController _, BuildContext context) {
    return SizedBox(
      width: Get.width,
      height: VideoPlayController.videoH,
      child: _buildPlayer(_, context),
    );
  }

  void btnFunction(bool isVip, [VideoPlayController? _]) {
    if (isVip) {
      if (_ != null) {
        Get.toNamed(Routes.vip);
      } else {
        Get.toShare();
      }
    } else {
      if (_ != null) {
        _.purVideo();
      } else {
        //  Get.toNamed(Routes.share);
      }
    }
  }

  _buildBtns(VideoPlayController _) {
    var isPay = _.currentVideo.videoType == 2;
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 7.w),
          decoration: BoxDecoration(
              color: COLOR.hexColor('#FEE041'),
              borderRadius: BorderRadius.circular(18.w)),
          child: Text(
            !isPay ? '邀请好友' : '上传视频',
            style: TextStyle(color: COLOR.hexColor('#0C0935'), fontSize: 16.w),
          ),
        ).onTap(() {
          btnFunction(!isPay);
        }),
        SizedBox(
          width: 20.w,
        ),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 7.w),
          decoration: BoxDecoration(
              color: COLOR.hexColor('#B93FFF'),
              borderRadius: BorderRadius.circular(18.w)),
          child: Text(
            !isPay ? '开通会员' : '${_.currentVideo.price}金币购买',
            style: TextStyle(color: COLOR.hexColor('#fff'), fontSize: 16.w),
          ),
        ).onTap(() {
          btnFunction(!isPay, _);
        })
      ],
    );
  }

  _buildPermission(VideoPlayController _) {
    if (_.showTip) {
      var isVipVideo = _.currentVideo.videoType != 2;
      var title = '试看结束';
      var tip = isVipVideo ? '开通会员观看完整版，邀请好友得会员' : '该视频为用户上传的金币视频，购买后永久观看';
      return Positioned.fill(
          child: Stack(
        children: [
          Container(
            color: const Color.fromRGBO(0, 0, 0, 0.5),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title,
                    style: TextStyle(fontSize: 16.w, color: Colors.white)),
                SizedBox(height: 8.w),
                Text(
                  tip,
                  style: TextStyle(
                    fontSize: 16.w,
                    color: Colors.white,
                  ),
                ).marginBottom(23.w),
                _buildBtns(_)
              ],
            ),
          ),
          Positioned(
              top: 24,
              left: 12,
              child: const Icon(
                Icons.arrow_back_ios,
                size: 25,
                color: COLOR.white,
              ).onTap(() {
                Get.back();
              }))
        ],
      ));
    }
    return const SizedBox.shrink();
  }

  Widget _buildPlayAdMark(VideoPlayController _) {
    return Obx(() {
      final hasAd = _.playerInitialized &&
          _.markAd != null &&
          _.markAd!.adImage != null &&
          _.markAd!.adImage!.isNotEmpty &&
          _.showMarkAd &&
          _.adTimerCount.value > 0;
      final size = Size(30.w, 30.w);
      final adSize = Size(160.w, 32.w);
      return Visibility(
        visible: hasAd,
        child: Positioned(
          left: 12.w,
          bottom: kIsWeb ? 10.w : 35.w,
          width: adSize.width + size.height / 2,
          height: adSize.height + size.height / 2,
          child: (_.markAd != null &&
                  _.markAd!.adImage != null &&
                  _.markAd!.adImage!.isNotEmpty)
              ? Stack(
                  children: [
                    Positioned(
                      bottom: 0,
                      left: 0,
                      child: ImageView(
                        src: _.markAd!.adImage ?? '',
                        fit: BoxFit.fill,
                        width: adSize.width,
                        height: adSize.height,
                      ),
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: size.width,
                        height: size.height,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: const Color.fromRGBO(0, 0, 0, 0.6),
                            borderRadius:
                                BorderRadius.circular(size.height / 2.0)),
                        child: Text(
                          '${_.adTimerCount.value}',
                          style: kTextStyle(Colors.white, fontsize: 12.w),
                        ),
                      ),
                    ),
                  ],
                ).onTap(() {
                  kAdjump(_.markAd, _.markAd!.adId);
                })
              : const SizedBox.shrink(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<VideoPlayController>();
    return VisibilityDetector(
      key: const Key('video-player'),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 1) {
        } else {
          /// push了或者销毁了
          final isLive = Get.isRegistered<VideoPlayController>() ||
              Get.isPrepared<VideoPlayController>();
          if (isLive) {
            ///暂停
            _.player?.pause();
          }
        }
      },
      child: SafeArea(
        bottom: false,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: GetBuilder<VideoPlayController>(
            init: _,
            autoRemove: false,
            builder: (__) {
              if (_.currentVideo.videoId == 0) return const AvPlayerLoading();
              return Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    height: Get.width > Get.height
                        ? Get.height
                        : VideoPlayController.videoH,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        _buildPlayerBox(_, context),
                        PermissionTopRightTip(vc: _),
                        _buildPermission(_),
                        _buildPlayAdMark(_),
                        StopAd(vc: _),
                      ],
                    ),
                  ),
                  AvDiscountNew(vc: _),
                  AvplayerTabWidget(vc: _)
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  void _autoPlay(VideoPlayController _, BuildContext context) {
    Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        _.player?.play();
        timer.cancel();
      },
    );
  }
}
