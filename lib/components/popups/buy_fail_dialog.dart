import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/routes/routes.dart';

import '../../assets/styles.dart';
import '../../generate/app_image_path.dart';
import '../../utils/color.dart';
import '../easy_button.dart';
import '../popup/dialog/abstract_dialog.dart';

class BuyFailDialog extends AbstractDialog {
  BuyFailDialog() : super(backgroundColor: COLOR.transparent);

  Widget _buildCancel() => EasyButton(
        '取消',
        width: 112.w,
        height: 36.w,
        textStyle: TextStyle(color: COLOR.white, fontSize: 16.w),
        borderRadius: Styles.borderRadius.all(18.w),
        backgroundColor: COLOR.color_B5B5B5,
        onTap: Get.back,
      );

  Widget _buildConfirm() => EasyButton(
        '立即充值',
        width: 112.w,
        height: 36.w,
        textStyle: TextStyle(color: COLOR.white, fontSize: 16.w),
        borderRadius: Styles.borderRadius.all(18.w),
        backgroundColor: COLOR.color_B940FF,
        onTap: () {
          Get.back();
          Get.toNamed(Routes.recharge);
        },
      );

  @override
  Widget build() {
    return Container(
      width: 310.w,
      height: 254.w,
      padding: EdgeInsets.only(
        left: 33.w,
        right: 33.w,
        top: 30.w,
        bottom: 20.w,
      ),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.ai_buy_fail_bg),
        ),
      ),
      child: Column(
        children: [
          Text(
            '余额不足，请充值',
            style: TextStyle(fontSize: 14.w),
          ),
          27.verticalSpaceFromWidth,
          Image.asset(
            AppImagePath.ai_buy_fail_bg,
            width: 120.w,
            height: 77.w,
          ),
          42.verticalSpaceFromWidth,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildCancel(),
              _buildConfirm(),
            ],
          )
        ],
      ),
    );
  }
}
