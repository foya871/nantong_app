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
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/community/controllers/community_detail_new_page_controller.dart';
import 'package:nantong_app/views/community/views/comment_list.dart';
import 'package:nantong_app/views/community/views/community_info_cell.dart';

class CommunityDetailNewPage extends GetView<CommunityDetailNewPageController> {
  const CommunityDetailNewPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.black),
      foregroundColor: COLOR.black,
      backgroundColor: COLOR.white,
      title: Text(
        '详情',
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 16.w,
        ),
      ),
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(1.w),
        child: Container(
          height: 1.w,
          color: COLOR.hexColor("#F0F0F0"),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            controller.community.value.title ?? '',
            style: TextStyle(
              color: COLOR.black,
              fontSize: 16.w,
              fontWeight: FontWeight.w600,
            ),
          ),
          Row(
            children: <Widget>[
              Text(
                Utils.dateFmt(controller.community.value.checkAt ?? '',
                    ['yyyy', '年', 'mm', '月', 'dd', '日']),
                style: TextStyle(
                  color: COLOR.color_8D9198,
                  fontSize: 10.w,
                ),
              ),
              Text(
                '${controller.community.value.fakeWatchTimes ?? 0}次浏览',
                style: TextStyle(
                  color: COLOR.color_8D9198,
                  fontSize: 10.w,
                ),
              ).marginOnly(left: 10.w),
            ],
          ),
        ],
      ).marginOnly(left: 14.w, top: 18.w);
    });
  }

  Widget _buildContent() {
    return Obx(
      () {
        return controller.canWatch.value
            ? SliverPadding(
                padding: EdgeInsets.only(top: 20.w),
                sliver: SliverList.builder(
                    itemCount: controller.communityInfoList.length,
                    itemBuilder: (context, index) {
                      return CommunityInfoCell(
                        data: controller.communityInfoList[index],
                        pictures: controller.pictures,
                        community: controller.community.value,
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
                              ? controller.community.value.classifyType == 1
                                  ? Stack(
                                      children: <Widget>[
                                        ImageView(
                                          src: controller.communityInfoList01[0]
                                                  .image ??
                                              '',
                                          fit: BoxFit.contain,
                                          borderRadius:
                                              BorderRadius.circular((6.w)),
                                          clipWidth: 480,
                                        ).marginOnly(bottom: 20.w),
                                        Positioned(
                                          top: 10,
                                          right: 10,
                                          child: Container(
                                            width: 27.w,
                                            height: 19.w,
                                            decoration: BoxDecoration(
                                              color: COLOR.translucent_50,
                                              borderRadius:
                                                  BorderRadius.circular(15.w),
                                            ),
                                            child: Center(
                                              child: Text(
                                                '${controller.pictures.length}',
                                                style: TextStyle(
                                                  color: COLOR.white,
                                                  fontSize: 12.w,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ).marginOnly(bottom: 20.w)
                                  : ImageView(
                                      src: controller
                                              .communityInfoList01[0].image ??
                                          '',
                                      fit: BoxFit.contain,
                                      borderRadius:
                                          BorderRadius.circular((6.w)),
                                      clipWidth: 480,
                                    ).marginOnly(bottom: 20.w)
                              : Stack(
                                  children: <Widget>[
                                    ImageView(
                                      src: controller.coverImg.value.isNotEmpty
                                          ? controller.coverImg.value
                                          : controller.image.value ?? '',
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
                                      top: 0,
                                      left: 0,
                                      right: 0,
                                      bottom: 15,
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: COLOR.translucent_50,
                                          borderRadius:
                                              BorderRadius.circular((6.w)),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 0,
                                      right: 0,
                                      bottom: 50,
                                      child: Center(
                                        child: controller.community.value
                                                    .reasonType ==
                                                1
                                            ? Column(
                                                children: <Widget>[
                                                  Text(
                                                    '试看已结束',
                                                    style: TextStyle(
                                                      color: COLOR.white,
                                                      fontSize: 16.w,
                                                    ),
                                                  ),
                                                  Text(
                                                    '开通会员观看完整版，邀请好友得会员',
                                                    style: TextStyle(
                                                      color: COLOR.white,
                                                      fontSize: 16.w,
                                                    ),
                                                  ).marginOnly(
                                                      top: 8.w, bottom: 20.w),
                                                  Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .center,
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
                                                        AppImagePath
                                                            .community_vip,
                                                        width: 112.w,
                                                        height: 36.w,
                                                      )
                                                          .marginOnly(
                                                              left: 20.w)
                                                          .onOpaqueTap(
                                                              () async {
                                                        await Get.toNamed(
                                                            Routes.vip);
                                                        if (controller
                                                                .us.vipType! >
                                                            0) {
                                                          controller
                                                              .notifyDataSetChanged();
                                                        }
                                                      }),
                                                    ],
                                                  ),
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
                            color: COLOR.color_333333,
                            fontSize: 14.w,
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

  Widget _buildComment() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Divider(
            color: COLOR.color_F0F0F0,
            thickness: 1.w,
          ),
          Text(
            '共${controller.community.value.commentNum}条评论',
            style: TextStyle(
              color: COLOR.color_333333,
              fontSize: 14.w,
            ),
          ).marginOnly(left: 14.w, top: 10.w),
        ],
      );
    });
  }

  Widget _buildBottom() {
    return ValueListenableBuilder(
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
                      _buildTitle().sliver,
                      _buildContent(),
                      _buildComment().sliver,
                    ];
                  },
                  body: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 12.w),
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
