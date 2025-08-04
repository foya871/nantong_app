import 'package:get/get.dart';

import 'controller.dart';

class OriginalFlavorListBindings extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => OriginalFlavorListController());
  }
}
