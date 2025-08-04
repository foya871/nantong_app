import 'package:nantong_app/views/mine/attention/controllers/attention_page_controller.dart';
import 'package:get/get.dart';

class AttentionPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(
      () => AttentionPageController(),
    );
  }
}
