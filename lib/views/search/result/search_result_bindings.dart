/*
 * @Author: wangdazhuang
 * @Date: 2024-08-20 16:11:39
 * @LastEditTime: 2024-08-22 09:42:49
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /nantong_app/lib/src/modules/search/search_result_bindings.dart
 */

import 'package:nantong_app/views/search/search_controller.dart';
import 'package:get/get.dart';

class SearchResultBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchPageController>(() => SearchPageController());
  }
}
