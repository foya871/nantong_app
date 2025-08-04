import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/views/community/original/my_orders/my_purchase/my_purchase_page.dart';

import 'my_orders_page_controller.dart';
import 'my_publish/my_publish_page.dart';

/// 我的订单
class MyOrdersPage extends GetView<MyOrdersPageController> {
  const MyOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: TabBar(
          controller: controller.tabController,
          tabs: controller.tabs,
          isScrollable: true,
          dividerHeight: 0,
          tabAlignment: TabAlignment.center,
          labelStyle: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
          unselectedLabelStyle: TextStyle(
            color: COLOR.color_666666,
            fontSize: 16.w,
          ),
          indicator: const EasyFixedIndicator(width: 0, height: 0),
        ),
      ),
      body: TabBarView(
        controller: controller.tabController,
        children: const [
          MyPurchasePage(),
          MyPublishPage(),
        ],
      ),
    );
  }
}
