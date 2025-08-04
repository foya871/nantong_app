import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class AddVideoRule extends StatelessWidget {
  AppBar _buildAppBar() => AppBar(title: const Text('上传须知'));

  const AddVideoRule({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "上传规则：",
            style: kTextStyle(COLOR.color_333333,
                fontsize: 14.w, weight: FontWeight.w500),
          ),
          SizedBox(height: 5.w),
          Text(
            '''1.原创作品更容易通过审核，通过网上下载其他视频容易重复且不容易通过审核\n2.禁止在视频中添加个人联系方式和插入广告\n3.上传AV视频片段将不会通过审核\n4.视频中当事人均需满18岁以上，且当事人均同意视频被上传分享\n5.画面模糊、视频中带有其他网站字样网址将不会通过审核\n6.为增强用户隐私性，允许可对视频中人物面部等重要部位遮挡或马赛克
7.用户上传收费视频比例为3:1，即上传3个免费视频才可上传1个收费视频''',
            style: kTextStyle(
              COLOR.hexColor("#9B9B9B"),
              fontsize: 12.w,
            ),
          ),
          SizedBox(height: 66.w),
          Container(
            height: 40.w,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: BoxDecoration(
                color: COLOR.hexColor("#F52443"),
                borderRadius: BorderRadius.circular(20.w)),
            child: Text(
              "我已知晓同意",
              style: kTextStyle(Colors.white, fontsize: 16.w),
            ),
          ).onTap(() {
            Get.back();
          }).marginHorizontal(16.w)
        ],
      ).marginHorizontal(16.w).marginVertical(16.w),
    );
  }
}
