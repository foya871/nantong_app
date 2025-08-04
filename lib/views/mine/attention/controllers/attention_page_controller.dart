import 'package:get/get.dart';

class AttentionPageController extends GetxController {
  var activeIdx = 0.obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  @override
  void onReady() {
    // TODO: implement onReady
    super.onReady();
  }

  @override
  void onClose() {
    // TODO: implement onClose
    super.onClose();
  }

  void changeActiveIdx(int v) {
    activeIdx.value = v;
  }
}
