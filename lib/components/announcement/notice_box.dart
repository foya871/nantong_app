/*
 * @Author: wdz
 * @Date: 2025-06-04 19:38:22
 * @LastEditTime: 2025-06-04 20:16:10
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/components/announcement/notice_box.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/assets/styles.dart';

import '../../generate/app_image_path.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/color.dart';
import '../../utils/context_link.dart';
import '../easy_button.dart';

class NoticeBox extends StatelessWidget {
  final AnnouncementModel model;
  final VoidCallback? dismiss;
  const NoticeBox({
    super.key,
    required this.model,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      height: 350.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(
            AppImagePath.notice_bg,
          ),
        ),
      ),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          55.verticalSpaceFromWidth,
          Expanded(
            child: SingleChildScrollView(
              child: Text.rich(
                  TextSpan(
                    children: contextLink(
                      " ${model.content ?? ''}",
                      TextStyle(color: COLOR.loading, fontSize: 14.w),
                    ),
                  ),
                  style: TextStyle(color: Colors.black, fontSize: 14.w)),
            ),
          ),
          Center(
            child: EasyButton(
              '我知道了',
              width: 200.w,
              height: 40.w,
              backgroundColor: COLOR.loading,
              textStyle: kTextStyle(Colors.white,
                  fontsize: 15.w, weight: FontWeight.bold),
              borderRadius: BorderRadius.circular(20.w),
              onTap: () => dismiss?.call(),
            ),
          ),
        ],
      ),
    );
  }
}
