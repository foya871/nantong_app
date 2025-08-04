import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/http/service/api_service.dart';
import 'package:nantong_app/model/community/activity_list_page_model.dart';
import 'package:nantong_app/model/community/game_collection_model.dart';
import 'package:nantong_app/model/mine/fans_follower_model.dart';
import 'package:nantong_app/model/mine/official_community_model.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';

import '../../../model/comics/comics_station.dart';

class GameListPageController extends BaseRefreshController
    with BaseRefreshPageCounter, GetSingleTickerProviderStateMixin {
  var title = '色色游戏'.obs;
  final String getParameters = Get.parameters['title'] ?? "我的解锁";

  RxList<GameCollectionModelData> tabs = <GameCollectionModelData>[].obs;
  RxList<GameResList> list = <GameResList>[].obs;
  RxBool isLoaded = false.obs;
  late TabController tabController;

  int selectTab = 0;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  void initDatas() {
    fetchData();
  }

  void fetchData() {
    getFans();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    list.clear();
    return await fetchDataByTitle();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    incPage();
    return await getFans();
  }

  Future<IndicatorResult> fetchDataByTitle() async {
    return await getFans();
  }

  Future<IndicatorResult> getFans() async {
    Get.log("==========>getFans");
    try {
      List<GameCollectionModelData>? response =
          await Api.getGameCollectionModel();
      Get.log("========>response   ${response?.length}");
      tabs.value = response ?? [];
      tabController = TabController(length: tabs.length, vsync: this);
      tabs.refresh();

      isLoaded.value = true;
      fetchGameListByTab();
      return IndicatorResult.success;

    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future fetchGameListByTab() async {
    if (tabs.length > 0) {
      List<GameResList>? result =
          await Api.getGameList(tabs[selectTab].gameCollectionId ?? 0, page: 1);

      if (result != null) {
        list.addAll(result);
        return IndicatorResult.success;
      }

      return IndicatorResult.success;
    }
  }
}
