/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-27 14:36:38
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-25 16:29:09
 * @FilePath: /nantong_app/lib/src/components/no_more/no_data.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class NoData extends StatelessWidget {
  final String tips;

  const NoData({super.key, this.tips = '受不了了，快掏出来填满我…'});

  const NoData.empty({super.key}) : tips = '受不了了，快掏出来填满我…';

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      width: double.infinity,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Image.asset(
            AppImagePath.community_no_data,
            width: 35.w,
          ),
          Text(
            tips,
            style: TextStyle(color: COLOR.hexColor('#666666'), fontSize: 14.w),
          ).paddingTop(12.w)
        ],
      ),
    );
  }
}
