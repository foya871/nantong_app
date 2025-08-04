/*
 * @Author: wangdazhuang
 * @Date: 2025-01-15 18:39:28
 * @LastEditTime: 2025-01-16 13:39:47
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/views/main/bindings/main_bindings.dart
 */
import 'package:get/get.dart';

import '../../../zservices/app_service.dart';
import '../../blogger/controllers/blogger_page_controller.dart';
import '../../douyin/dou_yin_page_controller.dart';
import '../../message/message_page_controller.dart';
import '../../mine/mine_page_controller.dart';
import '../../shi_pin/common/shi_pin_tab/shi_pin_tab_factory.dart';
import '../controllers/comics_page_controller.dart';
import '../controllers/main_controller.dart';
import '../controllers/shi_pin_tab_controller.dart';

class MainBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<ComicsPageController>(() => ComicsPageController());
    // Get.lazyPut<DouYinPageController>(() => DouYinPageController());
    Get.lazyPut<ShiPinTabController>(() => ShiPinTabController());
    Get.lazyPut<MessagePageController>(() => MessagePageController());
    Get.lazyPut<MinePageController>(() => MinePageController());
    Get.lazyPut<BloggerPageController>(() => BloggerPageController());

    final appService = Get.find<AppService>();
    for (final classify in appService.shiPinTabs) {
      ShiPinTabFactory.bind(classify);
    }
  }
}
