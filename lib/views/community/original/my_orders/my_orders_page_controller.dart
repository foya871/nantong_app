import 'package:flutter/material.dart';
import 'package:get/get.dart';

class MyOrdersPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  List<Tab> tabs = const [
    Tab(text: '我的购买'),
    Tab(text: '我的发布'),
  ];

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }
}
