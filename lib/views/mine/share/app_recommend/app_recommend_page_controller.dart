import 'package:get/get.dart';
import 'package:nantong_app/model/partner_model/partner_model.dart';

import '../../../../http/service/api_service.dart';
import '../../../../http/service/http_service.dart';

class AppRecommendPageController extends GetxController {
  ///推荐
  RxList<PartnerModel> recommends = <PartnerModel>[].obs;

  ///热门
  RxList<PartnerModel> populars = <PartnerModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    initHttpData();
  }

  initHttpData() async {
    fetchPartnerList(1).then((result) {
      recommends.value = result;
    });
    fetchPartnerList(0).then((result) {
      populars.value = result;
    });
  }

  Future<List<PartnerModel>> fetchPartnerList(int labelType) async {
    try {
      List<PartnerModel> result = await httpInstance.get(
          url: "sys/partner/list",
          complete: PartnerModel.fromJson,
          queryMap: {
            "labelType": labelType,
          });
      return result;
    } catch (e) {
      return [];
    }
  }
}
