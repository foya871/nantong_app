import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/zservices/user_service.dart';

class PublishOriginalPageController extends GetxController {
  final userService = Get.find<UserService>();

  TextEditingController descriptionController = TextEditingController();
  TextEditingController goldPriceController = TextEditingController();

  ///是否原创
  RxBool isOriginal = false.obs;
  List<String> images = [];
  Map<String, dynamic> certVideo = {};

  startRelease() async {
    if (!userService.isVIP) {
      showToast('请先开通会员');
      Get.toNamed(Routes.vip);
      return;
    }
    final title = descriptionController.text.trim();
    final price = goldPriceController.text.trim();
    if (title.isEmpty) {
      showToast('请输入标题');
      return;
    }
    if (price.isEmpty) {
      showToast('请输入金额');
      return;
    }
    if (int.parse(price) <= 0) {
      showToast('请输入正确金额');
      return;
    }
    if (images.isEmpty) {
      showToast('请至少上传一张图片');
      return;
    }

    final result = await Api.publishOriginal(
      title: title,
      price: int.parse(price),
      isOrigin: isOriginal.value,
      images: images,
      certVideo: certVideo,
    );
    if (result) {
      Get.back();
    }
  }
}
