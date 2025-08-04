import 'package:get/get.dart';
import 'package:nantong_app/views/engagement/controllers/engagement_station_more_page_controller.dart';

class EngagementStationMorePageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EngagementStationMorePageController());
  }
}
