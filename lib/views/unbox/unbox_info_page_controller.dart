import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/http/service/api_service.dart';
import 'package:nantong_app/model/community/archive_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

class UnboxInfoPageController extends GetxController
    with GetTickerProviderStateMixin {
  late TabController tabController;

  final user = Get.find<UserService>().user;
  final assets = Get.find<UserService>().assets;
  final List<String> tabs = ['查询结果', '历史记录'];

  var hintTxt = ''.obs;
  var content = ''.obs;
  var success = false.obs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  var defaultText = ''.obs;

  var archive = ArchiveModel.fromJson({}).obs;

  @override
  void onInit() {
    super.onInit();
    tabController = TabController(length: tabs.length, vsync: this);
  }

  @override
  void onClose() {
    tabController.dispose();
    commTextController.dispose();
    focusNode.dispose();
    super.onClose();
  }

  Future<int> userArchive(String type) async {
    try {
      final result = await httpInstance.post<ArchiveModel>(
        url: "user/archive/buy",
        body: {
          'accountNo': commTextController.text,
          'type': type,
        },
        complete: ArchiveModel.fromJson,
      );

      if (result != null) {
        archive.value = result;
      }
      success.value = true;
      return 200;
    } catch (e) {
      var code = 0;
      if (e is Map) {
        code = e['code'];
      }
      return code;
    }
  }
}
