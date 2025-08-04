import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_page/base_loading_widget.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/comment/comment_send_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/community_detail_page_controller.dart';
import 'package:nantong_app/views/community/views/comment_list.dart';
import 'package:nantong_app/views/community/views/community_info_cell.dart';
import 'package:nantong_app/views/community/views/community_like_list_page.dart';
import 'package:nantong_app/views/community/views/community_release_view.dart';
import 'package:nantong_app/views/community/views/community_tag_cell.dart';
import 'package:nantong_app/views/community/views/community_top_cell.dart';

class CommunityDetailPage extends GetView<CommunityDetailPageController> {
  const CommunityDetailPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      foregroundColor: COLOR.white,
      title: Text(
        '动态详情',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
    );
  }

  Widget _buildContent() {
    return Obx(
      () {
        return controller.community.value.canWatch == true
            ? SliverPadding(
                padding: EdgeInsets.only(top: 20.w),
                sliver: SliverList.builder(
                    itemCount: controller.communityInfoList.length,
                    itemBuilder: (context, index) {
                      return CommunityInfoCell(
                        data: controller.communityInfoList[index],
                        pictures: controller.pictures,
                        community: controller.community.value,
                        isBlack: true,
                      );
                    }),
              )
            : Stack(
                children: <Widget>[
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      controller.communityInfoList01.isNotEmpty
                          ? controller.community.value.dynamicType == 1
                              ? ImageView(
                                  src:
                                      controller.communityInfoList01[0].image ??
                                          '',
                                  fit: BoxFit.contain,
                                  borderRadius: BorderRadius.circular((6.w)),
                                  clipWidth: 480,
                                ).marginOnly(bottom: 20.w)
                              : Stack(
                                  children: <Widget>[
                                    ImageView(
                                      src: controller.communityInfoList01[0]
                                              .video!.coverImg ??
                                          '',
                                      width: double.infinity,
                                      height: 218.w,
                                      fit: BoxFit.cover,
                                      borderRadius:
                                          BorderRadius.circular((6.w)),
                                      clipWidth: 480,
                                    ).marginOnly(bottom: 20.w),
                                    Positioned(
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                      bottom: 0,
                                      child: Center(
                                        child: Image.asset(
                                          width: 50.w,
                                          height: 50.w,
                                          AppImagePath.community_video_play,
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                        left: 0,
                                        right: 0,
                                        bottom: 0,
                                        child: Image.asset(
                                          width: double.infinity,
                                          height: 71.w,
                                          AppImagePath.community_shadow_black,
                                          fit: BoxFit.fill,
                                        )),
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      bottom: 20,
                                      child: Center(
                                        child: controller.community.value
                                                    .reasonType ==
                                                1
                                            ? Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: <Widget>[
                                                  Image.asset(
                                                    AppImagePath
                                                        .community_invite,
                                                    width: 112.w,
                                                    height: 36.w,
                                                  ).onOpaqueTap(() {
                                                    Get.toShare();
                                                  }),
                                                  Image.asset(
                                                    AppImagePath.community_vip,
                                                    width: 112.w,
                                                    height: 36.w,
                                                  )
                                                      .marginOnly(left: 20.w)
                                                      .onOpaqueTap(() async {
                                                    await Get.toNamed(
                                                        Routes.vip);
                                                    if (controller.us.vipType! >
                                                        0) {
                                                      controller
                                                          .notifyDataSetChanged();
                                                    }
                                                  }),
                                                ],
                                              )
                                            : Container(
                                                width: 190.w,
                                                height: 36.w,
                                                decoration: BoxDecoration(
                                                  color: COLOR.color_B93FFF,
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          18.w),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    '支付${controller.community.value.price}金币观看完整版',
                                                    style: TextStyle(
                                                      color: COLOR.white,
                                                      fontSize: 16.w,
                                                    ),
                                                  ),
                                                ),
                                              ).onOpaqueTap(() async {
                                                final result = await controller
                                                    .buyCommunity(controller
                                                            .community
                                                            .value
                                                            .dynamicId ??
                                                        0);
                                                if (result) {
                                                  controller
                                                      .notifyDataSetChanged();
                                                }
                                              }),
                                      ),
                                    ),
                                  ],
                                )
                          : const SizedBox.shrink(),
                      if (controller.communityInfoList01.length == 2)
                        Text(
                          controller.communityInfoList01[1].text ?? '',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 12.w,
                            height: 1.5,
                          ),
                        ).marginOnly(bottom: 20.w),
                    ],
                  ).marginOnly(left: 14.w, right: 14.w),
                  if (controller.community.value.dynamicType == 1)
                    Positioned(
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: Image.asset(
                          width: double.infinity,
                          fit: BoxFit.fill,
                          height: 71.w,
                          AppImagePath.community_shadow,
                        )),
                  if (controller.community.value.dynamicType == 1)
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 20,
                      child: Center(
                        child: controller.community.value.reasonType == 1
                            ? Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: <Widget>[
                                  Image.asset(
                                    AppImagePath.community_invite,
                                    width: 112.w,
                                    height: 36.w,
                                  ).onOpaqueTap(() {
                                    Get.toShare();
                                  }),
                                  Image.asset(
                                    AppImagePath.community_vip,
                                    width: 112.w,
                                    height: 36.w,
                                  )
                                      .marginOnly(left: 20.w)
                                      .onOpaqueTap(() async {
                                    await Get.toNamed(Routes.vip);
                                    if (controller.us.vipType! > 0) {
                                      controller.notifyDataSetChanged();
                                    }
                                  }),
                                ],
                              )
                            : Container(
                                width: 190.w,
                                height: 36.w,
                                decoration: BoxDecoration(
                                  color: COLOR.color_B93FFF,
                                  borderRadius: BorderRadius.circular(18.w),
                                ),
                                child: Center(
                                  child: Text(
                                    '支付${controller.community.value.price}金币观看完整版',
                                    style: TextStyle(
                                      color: COLOR.white,
                                      fontSize: 16.w,
                                    ),
                                  ),
                                ),
                              ).onOpaqueTap(() async {
                                final result = await controller.buyCommunity(
                                    controller.community.value.dynamicId ?? 0);
                                if (result) {
                                  controller.notifyDataSetChanged();
                                }
                              }),
                      ),
                    ),
                ],
              ).marginOnly(top: 20.w).sliver;
      },
    );
  }

  Widget _buildTabBar() {
    const selectedColor = COLOR.white;
    var unselectedColor = COLOR.white;
    return Obx(() {
      return Container(
        width: 288.w,
        height: 30.w,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.community_tab_bg),
            fit: BoxFit.fill,
          ),
        ),
        child: Row(
          children: <Widget>[
            Container(
              width: 144.w,
              height: 30.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(controller.selectedIndex.value == 0
                      ? AppImagePath.community_tab_selected
                      : AppImagePath.community_transparent),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.center,
              child: Center(
                child: Text(
                  '评论 ${controller.community.value.commentNum}',
                  style: TextStyle(
                    color: controller.selectedIndex.value == 0
                        ? selectedColor
                        : unselectedColor,
                    fontSize: 12.w,
                  ),
                ),
              ),
            ).onOpaqueTap(() {
              controller.setSelectedIndex(0);
            }),
            Container(
              width: 144.w,
              height: 30.w,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(controller.selectedIndex.value == 1
                      ? AppImagePath.community_tab_selected
                      : AppImagePath.community_transparent),
                  fit: BoxFit.fill,
                ),
              ),
              alignment: Alignment.center,
              child: Center(
                child: Text(
                  '赞 ${controller.community.value.fakeLikes}',
                  style: TextStyle(
                    color: controller.selectedIndex.value == 1
                        ? selectedColor
                        : unselectedColor,
                    fontSize: 12.w,
                  ),
                ),
              ),
            ).onOpaqueTap(() {
              controller.setSelectedIndex(1);
            }),
          ],
        ),
      ).marginOnly(left: 14.w, right: 96.w);
    });
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        ///评论列表
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 20.w),
          child: CommentList(
            reply: (CommentSendModel v, String nick) {
              controller.defaultText.value = '回复@$nick';
              controller.params.value = v;
              controller.focusNode.requestFocus();
            },
            gossipId: controller.dynamicId.value,
            type: CommentTypeEnumValue.topic,
          ),
        ),

        ///点赞列表
        Obx(() {
          return CommunityLikeListPage(
            dynamicId: controller.community.value.dynamicId ?? 0,
          ).marginOnly(left: 14.w, right: 14.w);
        }),
      ],
    );
  }

  Widget _buildBottom() {
    return ValueListenableBuilder(
      valueListenable: controller.showComm,
      builder: (context, value, child) {
        return Container(
          padding: EdgeInsets.all(14.w),
          color: COLOR.themColor,
          child: Row(
            children: <Widget>[
              Visibility(
                visible: !value,
                maintainState: true,
                child: Row(
                  children: <Widget>[
                    Container(
                      width: 274.w,
                      height: 40.w,
                      alignment: Alignment.centerLeft,
                      decoration: BoxDecoration(
                        color: COLOR.color_222222,
                        borderRadius: BorderRadius.circular(20.w),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '爱情就在一瞬间，来爱我',
                            style: TextStyle(
                              color: COLOR.color_9C9AA9,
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
                    Obx(() {
                      return Image.asset(
                        controller.community.value.isLike == true
                            ? AppImagePath.community_praise_selected
                            : AppImagePath.community_praise_unselected,
                        width: 25.w,
                        height: 21.w,
                      ).marginOnly(left: 16.w).onOpaqueTap(() {
                        controller.communityPraise(
                            controller.community.value.dynamicId ?? 0,
                            controller.community.value.isLike!);
                      });
                    }),
                    Image.asset(
                      AppImagePath.community_share,
                      width: 20.w,
                      height: 20.w,
                    ).marginOnly(left: 19.w).onTap(() {
                      Get.toShare();
                    }),
                  ],
                ),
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
                        color: COLOR.color_222222,
                        borderRadius: BorderRadius.circular(20.w),
                      ),
                      child: ValueListenableBuilder(
                          valueListenable: controller.defaultText,
                          builder: (context, value, child) {
                            return TextField(
                              focusNode: controller.focusNode,
                              maxLines: 1,
                              style: TextStyle(
                                color: COLOR.color_9C9AA9,
                                fontSize: 14.w,
                              ),
                              controller: controller.commTextController,
                              onSubmitted: (value) {
                                controller.params.value.content = value;
                              },
                              decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.only(bottom: 10.w, left: 15.w),
                                  hintText: value,
                                  hintStyle: TextStyle(
                                    color: COLOR.color_999999,
                                    fontSize: 14.w,
                                  ),
                                  enabledBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0))),
                                  focusedBorder: const UnderlineInputBorder(
                                      borderSide: BorderSide(
                                          color: Color.fromRGBO(0, 0, 0, 0)))),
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                          return CommunityTopCell(
                            data: controller.community.value,
                            isAttention: true,
                          ).marginOnly(left: 14.w, right: 14.w).sliver;
                        }),
                        Obx(() {
                          return (controller.community.value.topic != null &&
                                  controller.community.value.topic!.isNotEmpty)
                              ? CommunityTagCell(
                                  data: controller.community.value,
                                )
                                  .marginOnly(
                                      left: 14.w, top: 12.w, right: 14.w)
                                  .sliver
                              : const SizedBox.shrink().sliver;
                        }),
                        _buildContent(),
                      ];
                    },
                    body: Scaffold(
                      appBar: AppBar(
                        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
                        backgroundColor: COLOR.transparent,
                        automaticallyImplyLeading: false,
                        titleSpacing: 0,
                        title: _buildTabBar(),
                      ),
                      body: _buildTabBarView(),
                    )),
              ),
              _buildBottom(),
            ],
          ).onOpaqueTap(() {
            controller.focusNode.unfocus();
          }),
          Obx(() {
            return controller.community.value.dynamicId == 0
                ? Container(
                    color: COLOR.themColor,
                    child: const BaseLoadingWidget(),
                  )
                : const SizedBox.shrink();
          }),
          const CommunityReleaseView(
            type: 2,
          ),
        ],
      ),
    );
  }
}
