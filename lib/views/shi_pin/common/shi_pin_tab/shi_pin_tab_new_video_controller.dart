import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/video_base_model.dart';
import '../base/shi_pin_sort_layout_controller.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final int classifyId;

  _DataKeeper({required this.classifyId});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByClassifyId(
      page: page,
      pageSize: _pageSize,
      sortType: 0,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ShiPinTabNewVideoController extends ShiPinTabBaseShareTabContorller
    with ShiPinSortLayoutController {
  ShiPinTabNewVideoController(super.classify) : super(enableJump: false);

  final scrollC = ScrollController();

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    return _DataKeeper(
      classifyId: classify.classifyId,
    );
  }

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    return await super.onRefresh(checkNoMore);
  }

  @override
  void onInit() {
    super.onInit();
    currentTabKey = BaseRefreshTabIndexKey(0);
  }

  @override
  void onClose() {
    scrollC.dispose();
    super.onClose();
  }
}
