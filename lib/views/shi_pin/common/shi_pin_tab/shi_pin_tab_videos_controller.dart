/*
 * @Author: chentuan guotengda7204@gmail.com
 * @Date: 2025-06-10 17:45:15
 * @LastEditors: chentuan guotengda7204@gmail.com
 * @LastEditTime: 2025-06-10 18:18:33
 * @FilePath: /nantong_app/lib/views/shi_pin/common/shi_pin_tab/shi_pin_tab_videos_controller.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/views/shi_pin/common/base/shi_pin_sort_layout_controller.dart';
import 'package:tuple/tuple.dart';

import '../../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../../http/api/api.dart';
import '../../../../model/choice/choice_models.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/consts.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/extension.dart';
import 'shi_pin_tab_base_controller.dart';

const _pageSize = 60;
const _useObs = true;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<VideoBaseModel> {
  final int classifyId;
  final int sortType;

  _DataKeeper({required this.classifyId, required this.sortType});

  @override
  bool get useObs => _useObs;

  @override
  Future<List<VideoBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchVideosByClassifyId(
      classifyId: classifyId,
      page: page,
      pageSize: _pageSize,
      sortType: sortType,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ShiPinTabVideosController extends ShiPinTabBaseShareTabContorller
    with ShiPinSortLayoutController, GetSingleTickerProviderStateMixin {
  ShiPinTabVideosController(super.classify) : super(enableJump: false);

  static const sortTabs = <Tuple2>[
    Tuple2<String, int>('ai精选', VideoSortTypeEnum.aiSelected),
    Tuple2<String, int>('最多观看', VideoSortTypeEnum.mostViewed),
    Tuple2<String, int>('最多购买', VideoSortTypeEnum.mostSale),
    Tuple2<String, int>('最多收藏', VideoSortTypeEnum.mostFavorites),
  ];

  static int getSortTypeByIndex(int index) => sortTabs[index].item2;

  final choices = <VideoChoiceModel>[].obs;
  late final TabController tabContorller;

  final scrollC = ScrollController();

  @override
  bool get useObs => _useObs;

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndexKey;
    return _DataKeeper(
      classifyId: classify.classifyId,
      sortType: getSortTypeByIndex(key.index),
    );
  }

  @override
  Future<IndicatorResult> onRefresh([bool checkNoMore = false]) async {
    final choiceFuture = Api.fetchChoicesByClassify(
      classifyId: classify.classifyId,
      page: Consts.pageFirst,
      pageSize: Consts.pageSizeMax,
    );
    final result = await super.onRefresh(checkNoMore);
    final choicesResult = ((await choiceFuture) ?? [])
      ..add(VideoChoiceModel.ai());
    choices.assignAll(choicesResult);
    return result;
  }

  @override
  void onInit() {
    tabContorller = TabController(length: sortTabs.length, vsync: this)
      ..addFastListener((index) {
        onTabChange(BaseRefreshTabIndexKey(index));
      });
    currentTabKey = BaseRefreshTabIndexKey(tabContorller.index);
    super.onInit();
  }

  @override
  void onClose() {
    tabContorller.dispose();
    scrollC.dispose();
    super.onClose();
  }
}
