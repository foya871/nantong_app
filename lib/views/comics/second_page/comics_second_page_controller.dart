/*
 * @Author: wdz
 * @Date: 2025-06-07 10:38:37
 * @LastEditTime: 2025-06-09 14:41:18
 * @LastEditors: wdz
import '../../../http/service/api_service.dart';
 * @Description: 
 * @FilePath: /nantong_app/lib/views/comics/second_page/comics_second_page_controller.dart
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/model/comics/comics_base.dart';

import '../../../http/service/api_service.dart';
import '../../../http/service/http_service.dart';

class ComicsSecondPageController extends GetxController
    with StateMixin, GetTickerProviderStateMixin {
  ComicsSecondPageController();

  RxList<ComicsBaseModel> comics = <ComicsBaseModel>[].obs; //漫画

  EasyRefreshController refreshController = EasyRefreshController();
  final pagingController =
      PagingController<int, ComicsBaseModel>(firstPageKey: 1);
  late int stationId;
  late String stationName;
  final _pageSize = 20;

  @override
  void onInit() {
    super.onInit();
    stationId = Get.arguments['stationId'] as int;
    stationName = Get.arguments['stationName'] as String;
    pagingController.addPageRequestListener((pageKey) {
      initData(pageKey);
    });
  }

  @override
  void onClose() {}

  void initData(int pageKey) async {
    if (pageKey == 1) {
      comics.clear();
    }
    final result = await httpInstance.get<ComicsBaseModel>(
        url: '/comics/station/getStationComicsMore',
        queryMap: {
          'page': pageKey,
          'pageSize': _pageSize,
          'stationId': stationId,
        },
        complete: ComicsBaseModel.fromJson);
    if (result != null) {}
    final isLastPage = result.length < 10;

    if (isLastPage == true) {
      pagingController.appendLastPage(result);
    } else {
      pagingController.appendPage(result, pageKey + 1);
    }
  }
}
