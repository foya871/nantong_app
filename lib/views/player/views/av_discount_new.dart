/*
 * @Author: wangdazhuang
 * @Date: 2024-12-02 21:17:20
 * @LastEditTime: 2025-01-15 11:42:39
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/player/views/av_discount_new.dart
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/countdown/one_row_countdown.dart';
import 'package:nantong_app/components/easy_button.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/player/controllers/video_play_controller.dart';

import '../../../generate/app_image_path.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';

///新人限时折扣
class AvDiscountNew extends StatelessWidget {
  final VideoPlayController vc;
  const AvDiscountNew({super.key, required this.vc});

  Widget _buildTip() {
    return Positioned(
      left: 0,
      top: 0,
      child: Image.asset(
        AppImagePath.discount_icon,
        width: 83.w,
        height: 22.w,
      ),
    );
  }

  Widget openVip() {
    return Positioned(
      right: 18.w,
      top: 10.w,
      width: 80.w,
      height: 24.w,
      child: EasyButton.child(
        Container(
          width: 80.w,
          height: 24.w,
          decoration: const BoxDecoration(
              image: DecorationImage(
                  image: AssetImage(
                    AppImagePath.discount_vip_open,
                  ),
                  repeat: ImageRepeat.noRepeat)),
          alignment: Alignment.center,
          child: Text(
            '开通会员',
            style: kTextStyle(Colors.black, fontsize: 12.w),
          ),
        ),
        onTap: () => Get.toNamed(Routes.vip),
      ),
    );
  }

  Widget dicountTimer() {
    final discount = vc.discountModel!;
    return Positioned(
      left: 88.w,
      top: 7.w,
      child: OneRowCountdown(
        textStyle: kTextStyle(COLOR.hexColor("#DE2000"),
            fontsize: 12.w, weight: FontWeight.bold),
        digitBgHeight: 30.w,
        digitBgWidth: 30.w,
        digitStyle:
            kTextStyle(COLOR.white, fontsize: 14.w, weight: FontWeight.bold),
        digitBgColor: COLOR.hexColor("#171717"),
        duration: Duration(milliseconds: discount.countDown ?? 0),
        key: UniqueKey(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (vc.discountModel == null) return const SizedBox.shrink();
    return SizedBox(
      height: 44.w,
      width: double.infinity,
      child: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(AppImagePath.discount_bg),
          ),
        ),
        child: Stack(
          children: [
            _buildTip(),
            openVip(),
            dicountTimer(),
          ],
        ),
      ).onTap(
        () => kAdjump(vc.discountModel!.actUrl ?? '', null),
      ),
    );
  }
}
