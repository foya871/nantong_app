import 'package:get/get.dart';

import '../../../../http/api/api.dart';
import '../../../../utils/consts.dart';
import '../../../../zservices/user_service.dart';
import 'shi_pin_tab_base_controller.dart';

enum ShiPinTabDarkWebShowMode { stations, videos }

class ShiPinTabDarkWebController extends ShiPinTabBaseCustomController
    with StateMixin<void> {
  ShiPinTabDarkWebController(super.classify);

  // 如果服务器在中途修改了模式，那么需要在重启之后生效
  late ShiPinTabDarkWebShowMode showMode;

  bool get isAvaiable => Get.find<UserService>().user.restricted == true;

  Future<void> initShowMode() async {
    change(null, status: RxStatus.loading());
    final stations = await Api.fetchStationsByClassifyId(
      classifyId: classify.classifyId,
      page: Consts.pageFirst,
      pageSize: 1,
    );
    if (stations == null) {
      change(null, status: RxStatus.error());
    } else {
      showMode = stations.isNotEmpty
          ? ShiPinTabDarkWebShowMode.stations
          : ShiPinTabDarkWebShowMode.videos;
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    super.onInit();
    initShowMode();
  }
}
