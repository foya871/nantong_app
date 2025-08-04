/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 11:32:38
 * @LastEditTime: 2024-10-29 11:59:51
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/player/views/related_video_cell.dart
 */
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../utils/utils.dart';

class RelatecVideoCell extends StatelessWidget {
  final double height;
  final double width;
  final VideoBaseModel model;
  const RelatecVideoCell(
      {super.key,
      required this.height,
      required this.width,
      required this.model});

  _buildCover() {
    return Positioned.fill(child: ImageView(src: model.hCover));
  }

  _buildInfo() {
    return model.mark != null && model.mark == 2
        ? const SizedBox.shrink()
        : Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: 25.w,
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(colors: [
                  Color.fromRGBO(0, 0, 0, 1),
                  Color.fromRGBO(0, 0, 0, 0),
                ], begin: Alignment.bottomCenter, end: Alignment.topCenter),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${Utils.numFmt(model.fakeWatchNum!)}次',
                    style: kTextStyle(Colors.white, fontsize: 10.w),
                  ).marginOnly(left: 5.w),
                  Text(
                    Utils.secondsToTime(model.playTime!),
                    style: kTextStyle(Colors.white, fontsize: 10.w),
                  ).marginOnly(right: 5.w)
                ],
              ),
            ));
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: width,
          height: 104.w,
          clipBehavior: Clip.hardEdge,
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(5.w)),
          child: Stack(
            children: [
              _buildCover(),
              _buildInfo(),
            ],
          ),
        ),
        SizedBox(height: 3.w),
        SizedBox(
          width: width,
          height: 38.w,
          child: Text(
            model.title!,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.left,
            style: kTextStyle(COLOR.hexColor("#333"), fontsize: 12.w),
          ),
        )
      ],
    );
  }
}
