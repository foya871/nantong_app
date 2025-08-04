import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/activity_cell/activity_cell.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/app_bar/app_bar_view.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_widget.dart';
import 'package:nantong_app/components/no_more/no_data_scroll_view.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/mine/fans_follower_model.dart';
import 'package:nantong_app/model/mine/official_community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/mine/blogger_person/views/mine_favorite_page.dart';
import '../controllers/blogger_person_page_controller.dart';
import 'dart:ui';

class BloggerPersonPage extends GetView<BloggerPersonPageController> {
  const BloggerPersonPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _bodyView(),
    );
  }

  _bodyView() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        ///头部信息
        Container(
          height: 355.w,
          child: _buildbuildHeadView(),
        ),
        12.verticalSpace,
        _buildSeacherView(),
        12.verticalSpace,
        buildListView()
      ],
    );
  }

  ///头部信息
  _buildbuildHeadView() {
    return Center(
      child: Container(
        height: 355.w,
        width: 1.sw,
        child: Stack(
          children: [
            //头部背景
            Positioned.fill(child: _buildHeadBgView()),
            // //用户信息
            _buildUserInfoView(),
          ],
        ),
      ),
    );
  }

  Widget _buildSeacherView() {
    return Container(
      height: 30.w,
      margin: EdgeInsets.only(top: 0.42.sh),
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Row(
        children: [
          Expanded(
              child: Container(
            width: 0.82.sw,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            height: 30.w,
            decoration: BoxDecoration(
                color: Color(0xFF1d1d1d),
                borderRadius: BorderRadius.all(Radius.circular(12.w))),
            child: Row(
              children: [
                Icon(
                  Icons.search,
                  color: Color(0xFF898a8e),
                ),
                Text(
                  "请输入搜索内容",
                  style: TextStyle(color: Color(0xFF898a8e), fontSize: 12.sp),
                )
              ],
            ),
          )).onOpaqueTap(() {
            Get.toNamed(Routes.search);
          }),
          12.horizontalSpace,
          Text(
            "搜索",
            style: TextStyle(color: Color(0xFF898a8e), fontSize: 12.sp),
          )
        ],
      ),
    );
  }

  ///头部背景
  _buildHeadBgView() {
    return SizedBox(
      child: Column(
        children: [
          Expanded(
              child: Stack(
            children: [
              Obx(() => ImageView(
                    src: "${controller.userService.user.logo}",
                    width: double.infinity,
                    height: double.infinity,
                    fit: BoxFit.cover,
                    defaultPlace: AppImagePath.avatar,
                  )),
              ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                  child: Container(
                    height: double.infinity,
                    color: COLOR.white.withOpacity(0.2),
                  ),
                ),
              ),
            ],
          )),
        ],
      ),
    );
  }

  ///用户信息
  _buildUserInfoView() {
    return Container(
      padding: EdgeInsets.only(left: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ///加这个只是为了加载一个高度
          AppBar(
            backgroundColor: Colors.transparent,
            shadowColor: Colors.transparent,
            automaticallyImplyLeading: false,
          ),
          Row(
            children: [
              Stack(
                alignment: Alignment.bottomCenter,
                children: [
                  Obx(
                    () => ImageView(
                      src: "${controller.userService.user.logo}",
                      width: 85.w,
                      height: 85.w,
                      fit: BoxFit.cover,
                      borderRadius: BorderRadius.circular(43.w),
                      defaultPlace: AppImagePath.avatar,
                    ).onTap(() {
                      Get.toBloggerDetail(
                          userId: controller.userService.user.userId ?? 0);
                    }),
                  ),
                  Obx(() => controller.userService.isVIP &&
                          controller.getVipTypeToImagePath().isNotEmpty
                      ? ImageView(
                          src: controller.getVipTypeToImagePath(),
                          height: 17.w,
                          fit: BoxFit.fitHeight,
                        )
                      : const SizedBox.shrink()),
                ],
              ),
              8.horizontalSpace,
              Expanded(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Obx(() => TextView(
                        text: controller.userService.user.nickName ?? '游客0000',
                        fontSize: 16.w,
                        color: COLOR.white,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      )),
                  6.verticalSpace,
                  Obx(() => TextView(
                        text: '用户ID：${controller.userService.user.userId}',
                        fontSize: 11.w,
                        color: COLOR.white,
                      )),

                  ///畅聊会员标识
                  6.verticalSpace,
                  Obx(() => controller.userService.isChatVIP
                      ? Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            ImageView(
                              src: AppImagePath.mine_chat_vip,
                              height: 17.w,
                            ),
                            3.horizontalSpace,
                            TextView(
                                text: "畅聊会员时间：${Utils.dateFmt(
                                  controller.userService.user.chatExpiredVip ??
                                      "",
                                  ["yyyy", "/", "mm", "/", "dd"],
                                )}",
                                fontSize: 11.w,
                                color: COLOR.white),
                          ],
                        )
                      : const SizedBox.shrink()),
                ],
              )),
              GestureDetector(
                onTap: () => controller.onClick("签到"),
                child: Image.asset(
                  AppImagePath.mine_sign_in,
                  width: 61.w,
                  height: 23.w,
                ),
              )
            ],
          ),
          5.verticalSpace,
          Obx(() => TextView(
                text: (controller.userService.user.personSign ?? "").isNotEmpty
                    ? controller.userService.user.personSign ?? ""
                    : "才不是懒得写签名呢，只是这个人很神秘！",
                fontSize: 14.w,
                color: COLOR.color_F3F4F5,
                textAlign: TextAlign.start,
              )),
          11.verticalSpace,
          Row(
            children: [
              Obx(() => _buildUserInfoItemView(
                  Utils.numFmt(controller.userService.user.bu ?? 0), "粉丝")),
              40.horizontalSpace,
              Obx(() => _buildUserInfoItemView(
                  Utils.numFmt(controller.userService.user.ua ?? 0), "关注")),
              const Spacer(),
              Obx(() => AppBgView(
                    width: 85.w,
                    height: 29.w,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15.w),
                      border: Border.all(color: COLOR.white, width: 1),
                    ),
                    text: (controller.userService.user.account ?? "").isEmpty
                        ? "关注"
                        : "编辑资料",
                    textColor: COLOR.white,
                    onTap: () =>
                        (controller.userService.user.account ?? "").isEmpty
                            ? controller.onClick("登录")
                            : controller.onClick("编辑资料"),
                  )),
              12.horizontalSpace,
              Obx(() => AppBgView(
                    width: 85.w,
                    height: 29.w,
                    imagePath: AppImagePath.img_exchange_vip_bg,
                    borderRadius: BorderRadius.all(Radius.circular(44.w)),
                    fit: BoxFit.fill,
                    text: (controller.userService.user.account ?? "").isEmpty
                        ? "聊天"
                        : "聊天",
                    textColor: COLOR.white,
                    onTap: () =>
                        (controller.userService.user.account ?? "").isEmpty
                            ? controller.onClick("登录")
                            : controller.onClick("编辑资料"),
                  )),
              20.horizontalSpace,
            ],
          ),
        ],
      ),
    );
  }

  ///粉丝 关注 获赞
  _buildUserInfoItemView(String count, String title) {
    return GestureDetector(
      onTap: () => controller.onClick(title),
      child: Column(
        children: [
          TextView(
            text: count,
            fontSize: 16.w,
            color: COLOR.white,
          ),
          TextView(
            text: title,
            fontSize: 12.w,
            color: COLOR.white,
          ),
        ],
      ),
    );
  }

  buildListView() {
    return Container(
      width: 1.sw,
      height: 1.sh,
      margin: EdgeInsets.only(top: 0.46.sh),
      child: DefaultTabController(
          length: controller.tabs.length,
          child: Column(
            children: [
              TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  labelColor: COLOR.hexColor('#B93FFF'),
                  unselectedLabelColor: COLOR.hexColor('#808080'),
                  indicatorColor: COLOR.hexColor('B93FFF'),
                  labelStyle:
                      TextStyle(fontSize: 14.w, fontWeight: FontWeight.w600),
                  unselectedLabelStyle:
                      TextStyle(fontSize: 14.w, fontWeight: FontWeight.w500),
                  dividerColor: Colors.transparent,
                  indicatorPadding: EdgeInsets.only(bottom: 6.w),
                  indicator: EasyFixedIndicator(
                    color: COLOR.hexColor('B93FFF'),
                    width: 10.w,
                    height: 3.w,
                  ),
                  tabs: controller.tabs.map((v) => Tab(text: v)).toList()),
              TabBarView(
                children: controller.tabs.map((v) {
                  return initList(v);
                }).toList(),
              ),
            ],
          )),
    );
  }

  Widget initList(String v) {
    return MineTabBloggerPersonPage(title: v);
  }
}
