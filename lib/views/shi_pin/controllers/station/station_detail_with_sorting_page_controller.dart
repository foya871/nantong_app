import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:tuple/tuple.dart';

import '../../../../http/api/api.dart';
import '../../../../model/station_model.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/utils.dart';
import '../../common/base/shi_pin_sort_layout_controller.dart';
import '../../common/base/shi_pin_sort_tab_bar.dart';


const _pageSize = 20;

class StationDetailWithSortingPageController
    extends GetxController with ShiPinSortLayoutController, GetSingleTickerProviderStateMixin {
  late final StationModel station;
  @override
  String get title => station.stationName;

  @override
  String get info => station.info;

  @override
  String get coverImg => station.coverImg;

  List<Tuple2<String, int>> get sortTabs => ShiPinSortTabBar.tabs;

  @override
  bool get isVerticalLayout =>
      station.detailStyle == StationDetailStyle.vertical;

  RxInt tabIndex = 0.obs;
  final scrollController = ScrollController();
  late TabController tabController;
  final pagingController =
      PagingController<int, VideoBaseModel>(firstPageKey: 1);

  void initData(int pageKey) async {
    final sortType = ShiPinSortTabBar.getSortType(tabIndex.value);
    List<VideoBaseModel>? result = await Api.fetchVideosByStationId(
      stationId: station.stationId,
      page: pageKey,
      pageSize: _pageSize,
      sortType: sortType,
    );
    if (result != null) {
      final isLastPage = result.length < _pageSize;
      if (pageKey==1) {
        pagingController.itemList?.clear();
      }
      if (isLastPage == true) {
        pagingController.appendLastPage(result);
      } else {
        pagingController.appendPage(result, pageKey + 1);
      }
    }
  }
  @override
  void onInit() {
    station = Utils.asType<StationModel>(Get.arguments?['station'])!;
    super.onInit();
    tabController = TabController(length: sortTabs.length, vsync: this);
    tabController.addListener((){
      if (tabIndex.value != tabController.index) {
        tabIndex.value = tabController.index;
        pagingController.refresh();
      }
    });

    pagingController.addPageRequestListener((pageKey) {
      initData(pageKey);
    });
  }
}
