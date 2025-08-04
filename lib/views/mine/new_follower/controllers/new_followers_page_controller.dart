/*
 * @Author: wdz
 * @Date: 2024-10-17 22:13:33
 * @LastEditTime: 2025-06-09 14:36:25
 * @LastEditors: wdz
 * @Description: 

import '../../../../http/service/api_service.dart';
 * @FilePath: /nantong_app/lib/views/mine/new_follower/controllers/new_followers_page_controller.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/mine/message_conter_model.dart';

import '../../../../http/service/api_service.dart';

class NewFollowersPageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  RxList<MessageConterModel> newFanlist = <MessageConterModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initDatas();
  }

  void initDatas() {
    getNewFollowers();
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    newFanlist.clear();
    return await fetchDataByTitle();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await fetchDataByTitle();
  }

  Future<IndicatorResult> fetchDataByTitle() async {
    try {
      return await getNewFollowers();
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> getNewFollowers() async {
    try {
      final response = await httpInstance.get(
          url: 'information/user/notice',
          queryMap: {
            'informationType': 5,
            'page': page,
            'pageSize': 20,
          },
          complete: MessageConterModel.fromJson);
      if (response != null) {
        newFanlist.addAll(response);
        return IndicatorResult.success;
      }
      return IndicatorResult.noMore;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> follwers({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention',
        body: {
          'toUserId': toUserId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }

  Future<IndicatorResult> follwersCancel({required int toUserId}) async {
    try {
      final response = await httpInstance.post(
        url: 'user/attention/cancel',
        body: {
          'toUserId': toUserId,
        },
      );
      if (response != null) {}
      return IndicatorResult.success;
    } catch (e) {
      return IndicatorResult.fail;
    }
  }
}
