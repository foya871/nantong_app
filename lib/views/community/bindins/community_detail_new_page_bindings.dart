import 'package:get/get.dart';
import 'package:nantong_app/views/community/controllers/community_detail_new_page_controller.dart';

class CommunityDetailNewPageBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => CommunityDetailNewPageController());
  }
}
