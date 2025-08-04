/*
 * @Author: wangdazhuang
 * @Date: 2024-10-16 21:26:27
 * @LastEditTime: 2024-10-18 09:32:11
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/mine/profit/dynamic/profit_dynamic_list_controller.dart
 */

import 'package:easy_refresh/easy_refresh.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';
import 'package:nantong_app/model/mine/profit_dynamic_item_model.dart';

import '../../../../components/base_refresh/base_refresh_page_counter.dart';
import '../../../../http/api/api.dart';

class ProfitDynamicListController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final _pageSize = 50;
  List<ProfitDynamicItemModel> list = List<ProfitDynamicItemModel>.of([]);

  @override
  void onInit() {
    onRefresh();
    super.onInit();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    final resp = await Api.fecthSpreadDynamiProfitList(
        page: page, pageSize: _pageSize, incomeType: 2);
    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    final resp = await Api.fecthSpreadDynamiProfitList(
        page: page, pageSize: _pageSize, incomeType: 2);
    if (resp == null) {
      return IndicatorResult.fail;
    }

    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }

    incPage();
    return IndicatorResult.success;
  }

  void _setList(List<ProfitDynamicItemModel>? items) {
    list.clear();
    _addList(items);
  }

  void _addList(List<ProfitDynamicItemModel>? items) {
    if (null != items && items.isNotEmpty) {
      list.addAll(items);
      update();
    }
  }
}
