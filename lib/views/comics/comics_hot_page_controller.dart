import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../http/service/api_service.dart';
import '../../model/comics/comics_station.dart';
import '../../utils/enum.dart';
import '../../utils/initAdvertisementInfo.dart';

class ComicsHotPageController extends GetxController
    with StateMixin, GetTickerProviderStateMixin {
  ComicsHotPageController();

  RxList<ComicsStationModel> stations = <ComicsStationModel>[].obs; //漫画
  EasyRefreshController refreshController = EasyRefreshController();

  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.STATION_INSERT);
  int page = 1;
  final pageSize = 60;

  final scrollController = ScrollController();
  final pagingController =
  PagingController<int, ComicsStationModel>(firstPageKey: 1);

  @override
  void onInit() {
    super.onInit();
    pagingController.addPageRequestListener((pageKey) {
      initData(pageKey);
    });
  }

  @override
  void onClose() {
    scrollController.dispose();
    super.onClose();
  }

  void initData(int pageKey) async {
    List<ComicsStationModel> result =
        await httpInstance.get<ComicsStationModel>(
            url: '/comics/station/getComicsStations',
            complete: ComicsStationModel.fromJson);
    if (result != null) {
      final isLastPage = result.length < pageSize;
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
}
