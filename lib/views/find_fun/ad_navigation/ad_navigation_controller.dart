/*
 * @Author: wdz
 * @Date: 2025-06-24 18:44:38
 * @LastEditTime: 2025-06-24 20:12:08
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/find_fun/ad_navigation/ad_navigation_controller.dart
 */
import 'package:get/get.dart';

import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/mine/official_community_model.dart';
import '../../../model/partner_model/partner_model.dart';

class AdNavigationController extends GetxController {
  ///推荐
  RxList<PartnerModel> recommends = <PartnerModel>[].obs;
  RxList<OfficialCommunityModel> businessItems = <OfficialCommunityModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    _fetchBusiness();
    queryAdList();
  }

  _fetchBusiness() async {
    final result = await Api.getOfficialGroup();
    if (result.isNotEmpty) {
      businessItems.assignAll(result);
    }
  }

  queryAdList() async {
    fetchPartnerList(0).then((result) {
      recommends.value = result;
    });
  }

  Future<List<PartnerModel>> fetchPartnerList(int labelType) async {
    try {
      List<PartnerModel> result = await httpInstance.get(
          url: "sys/partner/list",
          complete: PartnerModel.fromJson,
          queryMap: {
            "labelType": labelType, //1推荐 0热门
          });
      return result;
    } catch (e) {
      return [];
    }
  }

  @override
  void onReady() {
    super.onReady();
  }
}
