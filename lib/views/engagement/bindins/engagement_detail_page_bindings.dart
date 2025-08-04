import 'package:get/get.dart';
import 'package:nantong_app/views/engagement/controllers/engagement_detail_page_controller.dart';

class EngagementDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => EngagementDetailPageController());
  }
}
