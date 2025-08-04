import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/events.dart';

class ComicsPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<String> tabs = ["热漫", "分类", "排行"];
  late TabController tabController;
  StreamSubscription? subscription;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
    subscription = eventBus.on<JumpComicsClassifyTagEvent>().listen((event) {
      tabController.animateTo(event.subTabIndex);
    });
  }

  @override
  void onClose() {
    super.onClose();
    tabController.dispose();
    subscription?.cancel();
  }
}
