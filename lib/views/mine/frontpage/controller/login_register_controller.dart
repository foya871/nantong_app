/*
 * @Author: wdz
 * @Date: 2025-06-10 15:43:14
 * @LastEditTime: 2025-06-11 20:08:31
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/mine/frontpage/controller/login_register_controller.dart
 */
import 'package:nantong_app/model/user/user_info_model.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/save_account_dialog.dart';

import '../../../../components/diolog/dialog.dart';
import '../../../../components/easy_toast.dart';
import '../../../../http/api/api.dart';
import '../../../../http/service/api_service.dart';
import '../../../../model/mine/share_link_model.dart';
import '../../../../zservices/storage_service.dart';
import '../../../../zservices/user_service.dart';
import '../../../../utils/loading_dialog.dart';

class LoginRegisterController extends GetxController {
  final storageService = Get.find<StorageService>();
  final us = Get.find<UserService>();
  var url = ''.obs;

  @override
  void onInit() {
    _getSharedLink();
    super.onInit();
  }

  Future postLogin(String account, String password) async {
    showCustomDialog(Get.context!, "登录中,请稍候..");
    try {
      final u = await httpInstance.post(
          url: 'user/account/login',
          body: {
            'account': account.trim(),
            'password': password.trim(),
          },
          complete: UserInfo.fromJson);
      if (u is UserInfo) {
        showToast("登录成功");
        storageService.setToken(u.token!);
        Api.fetchOnLineService();
      }
      Get.back();
    } catch (_) {}
    closeDialog(Get.context!);
  }

  Future postRegister(String account, String pwd) async {
    showCustomDialog(Get.context!, "注册中,请稍候..");
    try {
      final resp = await httpInstance.post(
          url: 'user/register',
          body: {
            "account": account.trim(),
            "password": pwd.trim(),
          },
          complete: UserInfo.fromJson);
      if (resp is UserInfo) {
        storageService.setToken(resp.token!);
        storageService.saveRegisterPassword(pwd.trim());
        showToast("注册成功");
      }
      saveAccountDialog(Get.context!, account, pwd, true, url.value);
    } catch (_) {
    } finally {
      closeDialog(Get.context!);
    }
  }

  Future _getSharedLink() async {
    try {
      final result = await Api.getShareLink();
      if (result is ShareRespModel) {
        url.value = result.url ?? '';
      }
    } catch (e) {
      return null;
    }
  }

  String getMainDomainFromUrl() {
    Uri uri = Uri.parse(url.value);
    if (url.value.isEmpty) return '';
    return uri.host.split('.').length > 2
        ? '${uri.scheme}://${uri.authority}'
        : '${uri.scheme}://${uri.host}';
  }
}
