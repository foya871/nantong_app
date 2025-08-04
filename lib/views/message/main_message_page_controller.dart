import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/arround/query_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

class MainMessagePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  List<Tab> tabItems = const [
    Tab(text: "消息"),
    Tab(text: "在线"),
    Tab(text: "同好"),
  ];

  late TabController tabController;
  final currentIndex = 0.obs;

  final currentProvince = "".obs;
  final currentCity = "".obs;
  final enableQuery = false.obs;

  final pageController = PageController();

  Rx<QueryModel> query = QueryModel(enableQuery: false, loadType: 1).obs;

  List<String> intentionItems = ["聊天", "约会", "朋友", "伴侣", "立即见面", "其他"];
  List<String> emotionItems = ["有固定伴侣", "约会中", "单身", "已婚", "开放关系", "保密"];
  List<String> bodyShapeItems = ["猴", "匀称", "壮熊", "肌肉", "狒狒", "胖熊", "保密"];
  List<String> preferItems = ["0", "偏0", "0.5", "偏1", "1", "不10", "其他", "保密"];
  final userService = Get.find<UserService>();

  var currentItems = [].obs;

  @override
  void onInit() {
    tabController = TabController(length: tabItems.length, vsync: this);
    tabController.addListener(() {
      final newIndex = tabController.index;
      if (currentIndex.value != newIndex) {
        currentIndex.value = newIndex;
        update();
      }
    });
    // tabController.addListener(() {
    //   final newIndex = tabController.index;
    //   if (currentIndex.value != newIndex) {
    //     currentIndex.value = newIndex;
    //     update();
    //   }
    // });

    currentItems.value = ["", "", ""];
    currentCity.value = userService.user.cityName ?? "";
    super.onInit();
  }
}
