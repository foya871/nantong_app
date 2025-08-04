import 'package:get/get.dart';
import 'package:nantong_app/model/comics/comics_station.dart';

import '../../../components/base_refresh/base_refresh_simple_controller.dart';
import '../../../http/api/api.dart';

class GameListController extends BaseRefreshSimpleController<GameResList> {
  final _pageSize = 20;
  late final int index;
  late final int id;
  // List<GameRuleType> tabs = GameRuleType.values;
  // late Rx<GameRuleType> currentTab;

  @override
  bool get useObs => true;

  GameListController(this.index, this.id);

  @override
  Future<List<GameResList>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return getRequestResult(page: page);
  }

  @override
  void onInit() {
    super.onInit();
    // currentTab = tabs[0].obs;
  }

  @override
  bool noMoreChecker(List<GameResList> resp) {
    return resp.length < _pageSize;
  }

  Future<List<GameResList>?> getRequestResult({
    required int page,
  }) async {
    return Api.getGameList(
        id,
        page: page,
        pageSize: _pageSize);
  }

  // updateType(int index) {
  //   currentTab.value = tabs[index];
  //   refreshController.callRefresh();
  // }
}
