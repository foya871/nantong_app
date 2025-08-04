import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:nantong_app/components/base_page/base_loading_widget.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/comment/comment_send_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/radio_detail_page_controller.dart';
import 'package:nantong_app/views/community/views/comment_list.dart';
import 'package:nantong_app/views/community/views/radio_detail_child_page.dart';
import 'package:nantong_app/views/player/views/av_player_loading.dart';
import 'package:nantong_app/views/player/views/media_kit_custom_controls.dart'
    as custom;

class RadioDetailPage extends GetView<RadioDetailPageController> {
  const RadioDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      actionsIconTheme: const IconThemeData(color: COLOR.black),
      backgroundColor: Colors.white,
      title: Text(
        '电台',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 16.w,
        ),
      ),
    );
  }

  Widget _buildTabBar() {
    return Obx(() {
      return Row(
        children: <Widget>[
          Stack(
            children: <Widget>[
              Text(
                '电台详情',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                child: Image.asset(
                  controller.selectedIndex.value == 0
                      ? AppImagePath.community_tab_line
                      : AppImagePath.community_transparent,
                  width: 30.w,
                  height: 15.w,
                ),
              ),
            ],
          ).onOpaqueTap(() {
            controller.setSelectedIndex(0);
          }),
          Stack(
            children: <Widget>[
              Text(
                '共${controller.community.value.commentNum}条评论',
                style: TextStyle(
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                ),
              ),
              Positioned(
                left: 0,
                bottom: 0,
                child: Image.asset(
                  controller.selectedIndex.value == 1
                      ? AppImagePath.community_tab_line
                      : AppImagePath.community_transparent,
                  width: 30.w,
                  height: 15.w,
                ),
              ),
            ],
          ).marginOnly(left: 25.w).onOpaqueTap(() {
            controller.setSelectedIndex(1);
          }),
        ],
      ).marginOnly(left: 14.w);
    });
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        Obx(() {
          return RadioDetailChildPage(data: controller.community.value)
              .marginOnly(top: 20.w);
        }),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
          child: CommentList(
            reply: (CommentSendModel v, String nick) {
              controller.defaultText.value = '回复@$nick';
              controller.params.value = v;
              controller.focusNode.requestFocus();
            },
            gossipId: controller.dynamicId.value,
            type: CommentTypeEnumValue.topic,
            isDarkThem: false,
          ),
        ),
      ],
    );
  }

  Widget _buildBottom() {
    return Obx(() {
      return controller.selectedIndex.value == 1
          ? ValueListenableBuilder(
              valueListenable: controller.showComm,
              builder: (context, value, child) {
                return Container(
                  padding: EdgeInsets.all(14.w),
                  color: COLOR.white,
                  child: Row(
                    children: <Widget>[
                      Visibility(
                        visible: !value,
                        maintainState: true,
                        child: Container(
                          width: 372.w,
                          height: 40.w,
                          alignment: Alignment.centerLeft,
                          decoration: BoxDecoration(
                            color: COLOR.color_E9E9E9,
                            borderRadius: BorderRadius.circular(20.w),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '受不了了，快掏出来填满我…',
                                style: TextStyle(
                                  color: COLOR.color_999999,
                                  fontSize: 14.w,
                                ),
                              ).marginOnly(left: 15.w),
                              Image.asset(
                                AppImagePath.comment_send,
                                width: 24.w,
                                height: 24.w,
                                fit: BoxFit.fill,
                              ).marginOnly(right: 15.w),
                            ],
                          ),
                        ).onOpaqueTap(() {
                          controller.showComm.value = true;
                          controller.focusNode.requestFocus();
                        }),
                      ),
                      Visibility(
                        visible: value,
                        maintainState: true,
                        child: Row(
                          children: <Widget>[
                            Container(
                              width: 330.w,
                              height: 40.w,
                              clipBehavior: Clip.hardEdge,
                              decoration: BoxDecoration(
                                color: COLOR.color_E9E9E9,
                                borderRadius: BorderRadius.circular(20.w),
                              ),
                              child: ValueListenableBuilder(
                                  valueListenable: controller.defaultText,
                                  builder: (context, value, child) {
                                    return TextField(
                                      focusNode: controller.focusNode,
                                      maxLines: 1,
                                      style: TextStyle(
                                        color: COLOR.color_333333,
                                        fontSize: 14.w,
                                      ),
                                      controller: controller.commTextController,
                                      onSubmitted: (value) {
                                        controller.params.value.content = value;
                                      },
                                      decoration: InputDecoration(
                                          contentPadding: EdgeInsets.only(
                                              bottom: 10.w, left: 15.w),
                                          hintText: value,
                                          hintStyle: TextStyle(
                                            color: COLOR.color_999999,
                                            fontSize: 14.w,
                                          ),
                                          enabledBorder:
                                              const UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Color.fromRGBO(
                                                          0, 0, 0, 0))),
                                          focusedBorder:
                                              const UnderlineInputBorder(
                                                  borderSide: BorderSide(
                                                      color: Color.fromRGBO(
                                                          0, 0, 0, 0)))),
                                    );
                                  }),
                            ),
                            Image.asset(
                              AppImagePath.comment_send,
                              width: 24.w,
                              height: 24.w,
                              fit: BoxFit.fill,
                            ).onOpaqueTap(() {
                              controller.handleComment();
                            }).marginOnly(left: 15.w),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            )
          : const SizedBox.shrink();
    });
  }

  Widget _buildPlayer() {
    final context = Get.context!;
    final videoH = 236.w;
    final controls = MaterialVideoControlsTheme(
      normal: const MaterialVideoControlsThemeData(
          seekBarAlignment: Alignment.center),
      fullscreen: const MaterialVideoControlsThemeData(
        seekBarAlignment: Alignment.center,
      ),
      child: custom.MediaKitCustomControls(
        buildContext: context,
        viewSize: Size(Get.width, videoH),
        hideBack: true,
        hideFullScreen: true,
        texturePos: Rect.fromLTWH(0, 0, Get.width, videoH),
      ),
    );
    return Video(
      key: const Key('audio-player'),
      fill: Colors.transparent,
      controller: controller.playerVC!,
      controls: (__) => Stack(children: [controls]),
      fit: BoxFit.fitWidth,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.white,
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Column(
            children: <Widget>[
              Expanded(
                child: NestedScrollView(
                  headerSliverBuilder:
                      (BuildContext context, bool innerBoxIsScrolled) {
                    return <Widget>[
                      Obx(() {
                        if (controller.hasMp3.value) {
                          final cover = controller.audio?.coverImg ?? "";
                          return SizedBox(
                              height: 236.w,
                              child: Stack(
                                children: [
                                  Positioned.fill(
                                    child: ImageView(
                                      src: cover,
                                      fit: BoxFit.fill,
                                    ),
                                  ),
                                  Positioned.fill(
                                      child: controller.playerInitialized.value
                                          ? _buildPlayer()
                                          : const AvPlayerLoading()),
                                ],
                              )).sliver;
                        } else {
                          return const SizedBox.shrink().sliver;
                        }
                      }),
                    ];
                  },
                  body: Column(
                    children: <Widget>[
                      SizedBox(height: 10.w),
                      _buildTabBar(),
                      Expanded(
                        child: _buildTabBarView(),
                      ),
                    ],
                  ),
                ),
              ),
              _buildBottom(),
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: COLOR.white,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
        ],
      ),
    );
  }
}
