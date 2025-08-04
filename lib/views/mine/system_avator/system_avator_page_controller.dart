import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/views/mine/frontpage/controller/edit_userinfo_controller.dart';

import '../../../components/diolog/dialog.dart';

class SystemAvatorPageController extends GetxController {
  final List<String> avatorList = [
    AppImagePath.img_avator1,
    AppImagePath.img_avator2,
    AppImagePath.img_avator3,
    AppImagePath.img_avator4,
    AppImagePath.img_avator5,
    AppImagePath.img_avator6,
    AppImagePath.img_avator7,
    AppImagePath.img_avator8,
    AppImagePath.img_avator9,
    AppImagePath.img_avator10,
    AppImagePath.img_avator11,
    AppImagePath.img_avator12,
    AppImagePath.img_avator13,
    AppImagePath.img_avator14,
    AppImagePath.img_avator15,
    AppImagePath.img_avator16,
    AppImagePath.img_avator17,
    AppImagePath.img_avator18,
    AppImagePath.img_avator19,
    AppImagePath.img_avator20,
    AppImagePath.img_avator21,
    AppImagePath.img_avator22,
    AppImagePath.img_avator23,
    AppImagePath.img_avator24,
    AppImagePath.img_avator25,
    AppImagePath.img_avator26,
    AppImagePath.img_avator27,
    AppImagePath.img_avator28,
    AppImagePath.img_avator29,
    AppImagePath.img_avator30,
    AppImagePath.img_avator31,
    AppImagePath.img_avator32
  ];

  final us = Get.find<UserService>();
  var systemAvator = "".obs;
  final controllerEditUser = Get.find<EditUserInfoController>();

  checkAvator(int index) {
    systemAvator.value = avatorList[index];
  }

  uploadAvator() async {
    if (systemAvator.value.isEmpty) {
      showToast("请选择头像");
      return;
    }
    ByteData byteData = await rootBundle.load(systemAvator.value);
    Uint8List bytes = byteData.buffer.asUint8List();
    controllerEditUser.postUploadImg(bytes);
  }
}
