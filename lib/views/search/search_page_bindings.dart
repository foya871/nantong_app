/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 16:34:54
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-08-20 16:35:30
 * @FilePath: /nantong_app/lib/src/modules/search/search_page_bindings.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:nantong_app/views/search/search_controller.dart';

import 'package:get/get.dart';

class SearchPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<SearchPageController>(() => SearchPageController());
  }
}
