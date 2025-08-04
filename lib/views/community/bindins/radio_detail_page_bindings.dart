import 'package:get/get.dart';
import 'package:nantong_app/views/community/controllers/radio_detail_page_controller.dart';

class RadioDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => RadioDetailPageController());
  }
}
