import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/save_screen/save_screen.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/app_utils.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screenshot/screenshot.dart';

import '../../../../utils/color.dart';
import 'agent_page_controller.dart';

///代理赚钱
class AgentPage extends GetView<AgentPageController> {
  const AgentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBodyView(),
    );
  }

  _buildBodyView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SingleChildScrollView(
        child: Column(
          children: [
            ///用户信息
            20.verticalSpace, _buildUserInfoView(),

            ///提现金额
            20.verticalSpace, _buildWithdrawAmountView(),

            ///二维码推广
            20.verticalSpace, _buildAgentShareView(),

            ///保存和分享
            30.verticalSpace, _buildSaveAndShareView(),

            ///常见问题图片
            40.verticalSpace,
            Image.asset(
              AppImagePath.agent_faq_desc,
              fit: BoxFit.fitWidth,
            ),
            40.verticalSpace,
          ],
        ),
      ),
    );
  }

  ///用户信息
  _buildUserInfoView() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        36.horizontalSpace,
        Obx(() => ImageView(
              src: "${controller.userService.user.logo}",
              width: 45.w,
              height: 45.w,
              fit: BoxFit.cover,
              borderRadius: BorderRadius.circular(23.w),
              defaultPlace: AppImagePath.avatar,
            )),
        10.horizontalSpace,
        Expanded(
            child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Obx(() => TextView(
                  text: controller.userService.user.nickName ?? '游客0000',
                  fontSize: 14.w,
                  color: COLOR.white,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  fontWeight: FontWeight.w700,
                )),
            TextView(
              text: '邀请好友快速提现',
              fontSize: 12.w,
              color: COLOR.white,
            ),
          ],
        )),
        10.horizontalSpace,
        Row(
          children: [
            TextView(
              text: '推广数据',
              fontSize: 12.w,
              color: COLOR.white,
            ),
            Icon(
              Icons.chevron_right_outlined,
              color: COLOR.color_999999,
              size: 20.w,
            ),
          ],
        ).onTap(() {
          controller.onClick("推广数据");
        }),
      ],
    );
  }

  ///提现金额
  _buildWithdrawAmountView() {
    return AppBgView(
      height: 90.w,
      imagePath: AppImagePath.recharge_balance_bg,
      fit: BoxFit.fill,
      child: Container(
        padding: EdgeInsets.only(left: 20.w, right: 5.w),
        width: double.infinity,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextView(
                  text: "可提现金额：",
                  color: COLOR.color_333333,
                  fontSize: 14.w,
                  fontWeight: FontWeight.w600,
                ),
                // const Spacer(),
                // TextView(
                //   text: "联系客服",
                //   color: COLOR.color_F52443,
                //   fontSize: 14.w,
                //   fontWeight: FontWeight.w600,
                // ),
              ],
            ),
            Obx(() => TextView(
                  text: '${(controller.userService.assets.bala ?? 0).toInt()}',
                  color: COLOR.color_333333,
                  fontSize: 25.w,
                  fontWeight: FontWeight.w700,
                )),
          ],
        ),
      ),
    );
  }

  ///二维码推广
  _buildAgentShareView() {
    return Container(
      width: double.infinity,
      alignment: Alignment.topCenter,
      child: CarouselSlider.builder(
        options: CarouselOptions(
            autoPlay: false,
            height: 390.w,
            enlargeCenterPage: true,
            enlargeStrategy: CenterPageEnlargeStrategy.zoom,
            // 显示比例
            viewportFraction: 0.8,
            pageSnapping: true,
            // 启用无限循环
            enableInfiniteScroll: true,
            initialPage: 0,
            onPageChanged: (index, reason) {
              controller.index = index;
            }),
        itemCount: controller.cardTestList.length,
        itemBuilder: (context, index, pageViewIndex) {
          return Screenshot(
            controller: controller.screenshotControllers[index],
            child: AppBgView(
              width: 270.w,
              height: 390.w,
              imagePath: controller.cardTestList[index],
              alignment: Alignment.bottomCenter,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 13.w),
              radius: 6.w,
              child: index == 2
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Obx(() => QrImageView(
                              padding: EdgeInsets.all(1.w),
                              data: controller.url.value,
                              size: 183.w,
                              backgroundColor: Colors.white,
                            )),
                        40.verticalSpace,
                      ],
                    )
                  : Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Expanded(
                            child: Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                TextView(
                                  text: "邀请码：",
                                  color: COLOR.white,
                                  fontSize: 16.w,
                                ),
                                Obx(() => TextView(
                                      text: controller.inviteCode.value,
                                      color: index == 0
                                          ? COLOR.color_7FFCCD
                                          : index == 3
                                              ? COLOR.color_F2BF62
                                              : COLOR.color_B940FF,
                                      fontSize: 16.w,
                                    )),
                              ],
                            ),
                            2.verticalSpace,
                            TextView(
                              text: "若扫码无法打开，请在浏览器手动输入下方地址，即可访问产品",
                              color: COLOR.white,
                              fontSize: 10.w,
                            ),
                            2.verticalSpace,
                            Obx(() => TextView(
                                  text: controller.domainFromUrl.value,
                                  color: COLOR.white,
                                  fontSize: 10.w,
                                )),
                          ],
                        )),
                        10.horizontalSpace,
                        Column(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Obx(() => QrImageView(
                                  padding: EdgeInsets.all(1.w),
                                  data: controller.url.value,
                                  size: 86.w,
                                  backgroundColor: Colors.white,
                                )),
                            3.verticalSpace,
                            TextView(
                              text: "请用浏览器扫码打开",
                              color: COLOR.white,
                              fontSize: 10.w,
                            ),
                          ],
                        ),
                      ],
                    ),
            ),
          );
        },
      ),
    );
  }

  ///保存和分享
  _buildSaveAndShareView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Image.asset(
          AppImagePath.agent_save_picture,
          height: 36.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          SaveScreen.onCaptureClick(
              Get.context!, controller.screenshotControllers[controller.index],
              isBack: false);
        }),
        Image.asset(
          AppImagePath.agent_copy_link,
          height: 36.w,
          fit: BoxFit.fitHeight,
        ).onTap(() {
          AppUtils.copyToClipboard(controller.url.value);
        }),
      ],
    );
  }
}
