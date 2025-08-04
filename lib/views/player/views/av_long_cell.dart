/*
 * @Author: wangdazhuang
 * @Date: 2024-10-18 09:22:28
 * @LastEditTime: 2024-10-31 10:43:16
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/player/views/av_long_cell.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/export.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/utils/color.dart';

import '../../../utils/utils.dart';

class AvLongCell extends StatelessWidget {
  final VideoBaseModel item;
  final double? height;
  const AvLongCell({super.key, required this.item, this.height});

  _buildCover() {
    return Positioned.fill(
        child: ImageView(
      src: item.hCover,
      fit: BoxFit.cover,
    ));
  }

  _buildInfo() {
    return item.mark != null && item.mark == 2
        ? const SizedBox.shrink()
        : Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 25.w,
            child: Container(
              decoration: BoxDecoration(image: Styles.gradient.gradientImage),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${Utils.numFmt(item.fakeWatchNum!)}次',
                    style: kTextStyle(Colors.white, fontsize: 10.w),
                  ).marginOnly(left: 5.w),
                  Text(
                    Utils.secondsToTime(item.playTime!),
                    style: kTextStyle(Colors.white, fontsize: 10.w),
                  ).marginOnly(right: 5.w)
                ],
              ),
            ));
  }

  _buildRight() {
    return Flexible(
        child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          item.title!,
          maxLines: 3,
          style: kTextStyle(COLOR.hexColor("#333"), fontsize: 13.w),
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          "${Utils.numFmtCh(item.fakeWatchNum!)}次播放",
          style: kTextStyle(COLOR.hexColor("#A4A4B2"), fontsize: 10.w),
        ).marginOnly(top: 10.w),
      ],
    ).marginOnly(left: 12.w));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height ?? 104.w,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: double.infinity,
            width: 182.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
            child: Stack(
              children: [
                _buildCover(),
                _buildInfo(),
              ],
            ),
          ),
          _buildRight(),
        ],
      ),
    );
  }
}
