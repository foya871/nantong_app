import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import '../controllers/blogger_fans_controller.dart';

class ArroundFansRulePage extends GetView<BloggerFansController> {
  const ArroundFansRulePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TextView(text: "粉丝团规则")),
      body: _builBodyView(),
    );
  }

  _builBodyView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
            text: "什么是粉丝团", style: kTextStyle(COLOR.white, fontsize: 16.w)),
        TextView(
                text: "粉丝团是创作者的粉丝聚集地，加入粉丝团后，创作者发布的精彩专属视频可免费观看",
                style: kTextStyle(COLOR.white, fontsize: 13.w))
            .marginTop(12.w),
        TextView(
                text: "如何加入TA的粉丝团",
                style: kTextStyle(COLOR.white, fontsize: 16.w))
            .marginTop(30.w),
        TextView(
                text: "点击创作者头像进入个人主页，点击「加入粉丝团」按钮。选择粉丝团票支付成功即可加入Ta的粉丝团",
                style: kTextStyle(COLOR.white, fontsize: 13.w))
            .marginTop(12.w),
        TextView(
                text: "粉丝团亲密度如何提升",
                style: kTextStyle(COLOR.white, fontsize: 16.w))
            .marginTop(30.w),
        TextView(
                text: "1.基础亲密度: 购买月票30点、购买季票120点、购买年票365点",
                style: kTextStyle(COLOR.white, fontsize: 13.w))
            .marginTop(8.w),
        TextView(
                text: "2.基于购买后按照加入粉丝团的天数时长累计，每1天涨1点",
                style: kTextStyle(COLOR.white, fontsize: 13.w))
            .marginTop(2.w),
        TextView(
                text: "3.加入粉丝团后观看一次该创作者视频，加1点",
                style: kTextStyle(COLOR.white, fontsize: 13.w))
            .marginTop(2.w),
      ],
    ).marginOnly(left: 14.w, right: 14.w, top: 16.w);
  }
}
