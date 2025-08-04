/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:37:13
 * @LastEditTime: 2024-10-22 20:24:27
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /mitao_app/lib/src/views/main/views/tabs/race_tab.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/comics/comics_classify_page.dart';

import '../../../../assets/styles.dart';
import '../../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../../routes/routes.dart';
import '../../../../utils/color.dart';
import '../../../comics/comics_hot_page.dart';
import '../../../comics/comics_rank_page.dart';
import '../../controllers/comics_page_controller.dart';

class ComicsTab extends StatelessWidget {
  ComicsTab({super.key});

  final ComicsPageController logic = Get.put(ComicsPageController());

  Widget buildTabBar() {
    const indicatorColor = Color(0xfff0d94c);
    final fontSize = Styles.fontSize.m;
    final unselectedColor = Styles.color.whiteText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return SizedBox(
        height: 36.w,
        child: TabBar(
            controller: logic.tabController,
            tabAlignment: TabAlignment.start,
            labelStyle: selectedStyle,
            unselectedLabelStyle: unselectedStyle,
            isScrollable: true,
            dividerHeight: 0,
            indicator: EasyFixedIndicator(
              color: indicatorColor,
              width: 0.w,
              height: 3.w,
            ),
            indicatorPadding: EdgeInsets.only(bottom: 6.w),
            labelColor: indicatorColor,
            indicatorWeight: 1,
            labelPadding: EdgeInsets.only(right: 20.w),
            tabs: logic.tabs.map((v) => Tab(text: v)).toList()));
  }

  Widget initTemplate(String tabName) {
    if (tabName == '热漫') return const ComicsHotPage();
    if (tabName == '分类') {
      return ComicsClassifyPage();
    }
    return ComicsRankPage();
  }

  Widget _buildSearch() {
    return Container(
      width: 60.w,
      height: 30.w,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(30.r)),
      child: Center(
        child: Image.asset(
          'assets/images/icons/search.png',
          width: 16.w,
          height: 16.w,
          color: const Color(0xff898a8e),
        ),
        ),
    ).onTap(() => Get.toNamed(Routes.search));
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: logic.tabController,
      children: logic.tabs.map((v) {
        return initTemplate(v);
      }).toList(),
    );
  }

  Widget _buildTitleView() {
    return Row(
      children: [
        Expanded(child: buildTabBar()),
        10.horizontalSpace,
        _buildSearch()
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: GetBuilder(
          init: ComicsPageController(),
          builder: (logic) {
            return Container(
              color: COLOR.color_111,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 14.w),
                  _buildTitleView().baseMarginHorizontal,
                  // logic.tabs.isNotEmpty
                  //     ? buildTabBar().baseMarginLt
                  //     : const SizedBox.shrink(),
                  Expanded(
                      child: logic.tabs.isNotEmpty
                          ? _buildTabBarView()
                          : const SizedBox.shrink())
                ],
              ),
            );
          }),
    );
  }
}
