import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/original_publish_model.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/logger.dart';

class MyPublishPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final userService = Get.find<UserService>();
  EasyRefreshController refreshController = EasyRefreshController();

  late TabController tabController;
  int tabIndex = 0;
  List<Tab> tabs = const [
    Tab(text: '挂单中'),
    Tab(text: '售卖成功'),
  ];
  final PagingController<int, OriginalPublishModel> pendingPagingControllers =
      PagingController(firstPageKey: 1);
  final PagingController<int, OriginalPublishModel> successPagingControllers =
      PagingController(firstPageKey: 1);

  int pageIndexPedding = 1;
  int pageIndexSuccess = 1;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  onRefresh() {
    tabIndex = tabController.index;
    if (tabIndex == 0) {
      pageIndexPedding = 1;
    } else {
      pageIndexSuccess = 1;
    }
    getPurchaseList(isRefresh: true);
  }

  onLoad() {
    tabIndex = tabController.index;
    if (tabIndex == 0) {
      pageIndexPedding++;
    } else {
      pageIndexSuccess++;
    }
    getPurchaseList(isRefresh: false);
  }

  getPurchaseList({required bool isRefresh}) async {
    final searchType = tabIndex == 0 ? 1 : 2;
    final page = tabIndex == 0 ? pageIndexPedding : pageIndexSuccess;
    if (isRefresh) {
      tabIndex == 0
          ? pendingPagingControllers.refresh()
          : successPagingControllers.refresh();
    }
    final response =
        await Api.getMyReleaseOriginal(searchType: searchType, page: page);

    if (response.isNotEmpty) {
      tabIndex == 0
          ? pendingPagingControllers.appendPage(response, page)
          : successPagingControllers.appendPage(response, page);
    } else {
      tabIndex == 0
          ? pendingPagingControllers.appendLastPage([])
          : successPagingControllers.appendLastPage([]);
    }
  }

  ///下架原味
  offShelfOriginal({
    required int productId,
  }) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          try {
            await Api.offShelfOriginal(productId: productId);
            getPurchaseList(isRefresh: true);
          } catch (e) {
            logger.e(e);
          }
        });
  }
}
