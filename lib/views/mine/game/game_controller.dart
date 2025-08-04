import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/community/game_collection_model.dart';

import '../../../components/diolog/loading/loading_view.dart';
import '../../../http/api/api.dart';
import '../../../utils/color.dart';

class GameController extends GetxController
    with GetTickerProviderStateMixin {
  TabController? tabController;
  List<GameCollectionModelData> tabs = RxList<GameCollectionModelData>.empty(growable: true);

  @override
  void onReady() {
    super.onReady();
    getType();
  }

  void getType() async {
    var list = await LoadingView.singleton.wrap(
        color: COLOR.white,
        context: Get.context!,
        asyncFunction: () async {
          return await Api.getGameCollectionModel();
        });

    tabs.addAll(list??[]);

    tabController = TabController(length: tabs.length, vsync: this);
    update();
  }
}
