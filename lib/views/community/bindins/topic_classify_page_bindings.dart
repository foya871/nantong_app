import 'package:get/get.dart';
import 'package:nantong_app/views/community/controllers/topic_classify_page_controller.dart';

class TopicClassifyPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TopicClassifyPageController());
  }
}
