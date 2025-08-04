import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/popup/dialog/base_confirm_dialog.dart';
import 'package:nantong_app/routes/routes.dart';

class BuyLLDVipDialog extends BaseConfirmDialog {
  BuyLLDVipDialog({required VoidCallback onCancel})
      : super(
          titleText: '温馨提示',
          descText: '您还不是萝莉岛专区会员，无法观看',
          desc2Text: '升级萝莉岛VIP畅看呦呦私密视频',
          cancelText: '暂不开通',
          confirmText: '立即开通',
          onConfirm: () => Get.toNamed(Routes.vip),
          onCancel: onCancel,
          autoBackOnCancel: true,
          autoBackOnConfirm: false,
          barrierDismissible: false,
        );
}
