import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/original_purchase_model.dart';

class MyPurchasePageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  EasyRefreshController refreshController = EasyRefreshController();

  late TabController tabController;
  int tabIndex = 0;
  final PagingController<int, OriginalPurchaseModel> awaitingPagingControllers =
      PagingController(firstPageKey: 1);
  final PagingController<int, OriginalPurchaseModel> goodsPagingControllers =
      PagingController(firstPageKey: 1);

  List<Tab> tabs = const [
    Tab(text: '待收货'),
    Tab(text: '已收货'),
  ];

  int pageIndexAwaitingReceipt = 1;
  int pageIndexGoodsReceived = 1;

  @override
  void onInit() {
    tabController = TabController(length: tabs.length, vsync: this);
    super.onInit();
  }

  onRefresh() {
    tabIndex = tabController.index;
    if (tabIndex == 0) {
      pageIndexAwaitingReceipt = 1;
    } else {
      pageIndexGoodsReceived = 1;
    }
    getPurchaseList(isRefresh: true);
  }

  onLoad() {
    tabIndex = tabController.index;
    if (tabIndex == 0) {
      pageIndexAwaitingReceipt++;
    } else {
      pageIndexGoodsReceived++;
    }
    getPurchaseList(isRefresh: false);
  }

  getPurchaseList({required bool isRefresh}) async {
    final orderType = tabIndex == 0 ? 1 : 2;
    final page =
        tabIndex == 0 ? pageIndexAwaitingReceipt : pageIndexGoodsReceived;
    if (isRefresh) {
      tabIndex == 0
          ? awaitingPagingControllers.refresh()
          : goodsPagingControllers.refresh();
    }
    final response =
        await Api.getMyPurchaseOriginal(orderType: orderType, page: page);
    if (response.isNotEmpty) {
      tabIndex == 0
          ? awaitingPagingControllers.appendPage(response, page)
          : goodsPagingControllers.appendPage(response, page);
    } else {
      tabIndex == 0
          ? awaitingPagingControllers.appendLastPage([])
          : goodsPagingControllers.appendLastPage([]);
    }
  }

  ///确认收货
  confirmOriginal({
    required String tradeNo,
  }) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await Api.confirmOriginal(tradeNo: tradeNo);
        });
  }
}
