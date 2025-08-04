import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/logger.dart';

import '../../../http/api/api.dart';

class GameTypeController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxList menuList = [].obs;
  late TabController tabController;
  RxInt currentIndex = 0.obs;
  RxBool isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    queryGameCollectionList();
  }

  Future<void> queryGameCollectionList() async {
    final res = await Api.queryGameCollectionList();
    if (res == null) {
      logger.d('获取游戏合集列表失败xxxx');
      return;
    }
    if (res.isEmpty) {
      return;
    }

    // 更新数据
    menuList.value = res;
    tabController = TabController(
      length: menuList.length,
      vsync: this,
    );
    tabController.addListener(_handleTabChange);
    update();
  }

  void _handleTabChange() {
    if (tabController.indexIsChanging) {
      return;
    }
    currentIndex.value = tabController.index;
    update();
  }

  @override
  void onClose() {
    tabController.removeListener(_handleTabChange);
    tabController.dispose();
    super.onClose();
  }
}
