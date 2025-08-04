import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/views/mine/share/agent/agent_page.dart';
import 'package:nantong_app/views/mine/share/app_recommend/app_recommend_page.dart';
import 'package:nantong_app/views/mine/share/welfare/welfare_page.dart';

import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'share_page_controller.dart';

class SharePage extends GetView<SharePageController> {
  const SharePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: controller.tabController,
        children: const [
          AgentPage(),
          WelfarePage(),
          AppRecommendPage(),
        ],
      ),
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      title: TabBar(
        tabs: controller.tabs,
        controller: controller.tabController,
        labelStyle: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
        isScrollable: false,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          color: COLOR.color_B93FFF,
          width: 10.w,
          height: 3.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 5.w),
        labelPadding: EdgeInsets.only(right: 30.w),
      ),
    );
  }
}
