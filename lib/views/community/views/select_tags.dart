/*
 * @Author: wangdazhuang
 * @Date: 2024-10-14 21:28:57
 * @LastEditTime: 2024-10-14 21:53:39
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/community/views/select_tags.dart
 */
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/add_lite_video_controller.dart';

import '../../../assets/styles.dart';
import '../../../utils/color.dart';

class SelectTags extends StatelessWidget {
  const SelectTags({super.key});

  AppBar _buildAppBar() => AppBar(title: const Text('选择标签'));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<AddLiteVideoController>(
        builder: (_) {
          return SizedBox(
            width: double.infinity,
            height: double.infinity,
            child: Stack(
              children: [
                Wrap(
                  spacing: 10.w,
                  runSpacing: 12.w,
                  alignment: WrapAlignment.start,
                  runAlignment: WrapAlignment.start,
                  children: _.tags.map((value) {
                    final contains = _.selectedTags.contains(value);
                    return Container(
                      height: 31.w,
                      width: 84.5.w,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                          color: contains
                              ? COLOR.hexColor("FF0400")
                              : COLOR.hexColor("#FFE5E5"),
                          borderRadius: BorderRadius.circular(15.5.w)),
                      child: Text(
                        "#${value.tagsTitle}",
                        style: kTextStyle(
                          contains ? Colors.white : COLOR.hexColor("#FF4340"),
                          fontsize: 12.w,
                        ),
                      ).paddingHorizontal(13.w).onTap(() {
                        if (contains) {
                          _.selectedTags.remove(value);
                        } else {
                          if (_.selectedTags.length == 5) {
                            SmartDialog.showToast("最多只能选择5个标签哦!");
                            return;
                          }
                          _.selectedTags.add(value);
                        }
                        _.update();
                      }),
                    );
                  }).toList(),
                ).marginSymmetric(horizontal: 16.w, vertical: 16.w),
                Positioned(
                  left: 16.w,
                  bottom: 30.w,
                  right: 16.w,
                  child: Container(
                    height: 40.w,
                    width: double.infinity,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: COLOR.hexColor("#F52443"),
                        borderRadius: BorderRadius.circular(20.w)),
                    child: Text(
                      "确定",
                      style: kTextStyle(Colors.white, fontsize: 16.w),
                    ),
                  ).onTap(() {
                    Get.back();
                  }),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
