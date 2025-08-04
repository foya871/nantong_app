/*
 * @Author: wdz
 * @Date: 2025-01-17 11:22:30
 * @LastEditTime: 2025-06-25 12:00:33
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/shi_pin/common/base/shi_pin_choice_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/choice/choice_models.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class ShiPinChoiceCell extends StatelessWidget {
  final VideoChoiceModel model;

  final int classifyId;

  const ShiPinChoiceCell(
    this.model, {
    super.key,
    required this.classifyId,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 87.w,
      height: 32.w,
      decoration: BoxDecoration(
        borderRadius: Styles.borderRadius.all(4.w),
        color: COLOR.color_393939,
      ),
      alignment: Alignment.center,
      child: model.isAi
          ? Image.asset(
              AppImagePath.shi_pin_ai_entry,
              width: 47.w,
              height: 17.w,
            )
          : Text(
              model.choiceName,
              style: TextStyle(color: COLOR.white, fontSize: 14.w),
            ),
    ).onTap(() {
      if (model.isAi) {
        jump2Ai();
      } else {
        Get.toChoiceDetail(
          model,
          classifyId: classifyId,
        );
      }
    });
  }
}
