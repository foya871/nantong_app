import 'package:get/get.dart';
import 'package:nantong_app/views/community/controllers/community_detail_page_controller.dart';

class CommunityDetailPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityDetailPageController());
  }
}
