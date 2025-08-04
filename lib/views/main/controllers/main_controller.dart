/*
 * @Author: wangdazhuang
 * @Date: 2024-09-12 10:13:12
 * @LastEditTime: 2025-06-12 17:32:07
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/main/controllers/main_controller.dart
 */
import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/advertisements/ad_resp_model.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/enum.dart';

import '../../../components/announcement/announcement.dart';
import '../../../utils/initAdvertisementInfo.dart';

class MainController extends GetxController {
  final userService = Get.find<UserService>();
  static const comics = 0;
  static const homeIndex = 1;
  static const video = 2;
  static const gcircle = 3;
  static const message = 4;
  static const mine = 5;

  final currentIndex = 0.obs;

  var fixedAd = AdvertisementInfos.fromJson({}).obs;
  var displayFixedAd = false.obs;

  void changeMainTabIndex(int i) {
    if (i != currentIndex.value) {
      currentIndex.value = i;
      if (i == mine) {
        userService.updateAll();
      }
    }
  }

  void hideFixedAd() => displayFixedAd.value = false;

  @override
  void onInit() {
    showAllEntranceAds();
    final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
    if (ad != null) {
      fixedAd.value = ad;
      displayFixedAd.value = true;
    }

    Api.fetchOnLineService();
    final tab = Get.parameters['tab'] ?? '';
    var subTabIndex = 1;
    var tagId = 0;
    if (Get.arguments != null) {
      subTabIndex = Get.arguments['subTabIndex'] ?? 1;
      tagId = Get.arguments['tagId'] ?? 0;
    }
    final index = switch (tab) {
      MainTabNameEnum.comics => comics,
      MainTabNameEnum.home => homeIndex,
      MainTabNameEnum.video => video,
      MainTabNameEnum.gcircle => gcircle,
      MainTabNameEnum.message => message,
      MainTabNameEnum.mine => mine,
      _ => comics,
    };
    changeMainTabIndex(index);
    super.onInit();
  }
}
