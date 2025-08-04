import 'package:get/get.dart';
import 'package:nantong_app/views/community/controllers/topic_detail_page_controller.dart';

class TopicDetailPageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => TopicDetailPageController());
  }
}
