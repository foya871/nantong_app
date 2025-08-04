import 'package:flutter/material.dart';
import 'package:get/get.dart';


class FindFunController extends GetxController
    with GetSingleTickerProviderStateMixin {
  List<Tab> tabs = const [Tab(text: "导航"), Tab(text: "游戏"), Tab(text: "AI科技")];
  late TabController tabController;

  final currentIndex = 0.obs;
  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();

  }
}
