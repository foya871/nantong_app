import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/comics/comics_station.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../../components/common_permission_alert.dart';
import '../../../components/diolog/dialog.dart';
import '../../../components/diolog/loading/loading_view.dart';
import '../../../components/text_view.dart';
import '../../../http/api/api.dart';
import '../../../model/game/game_detail_model.dart';
import '../../../utils/color.dart';
import '../../../zservices/user_service.dart';

class GameDetailController extends GetxController {
  int gameId = 0;
  var detail = GameDetailModel.fromJson({}).obs;
  RxBool loading = true.obs;
  final userService = Get.find<UserService>();

  get bottomText =>
      detail.value.isLock == true ? "已解锁" : '${detail.value.priceGold}金币解锁游戏';

  String get buttonText => (userService.user.adultGameFreeNum ?? 0) > 0
      ? "${detail.value.priceGold}金币解锁(会员权益${userService.user.adultGameFreeNum!}次解锁)"
      : "${detail.value.priceGold}金币解锁";

  String get extractionText => (detail.value.extractionCode ?? "").isEmpty
      ? ""
      : "提取码${detail.value.extractionCode}";

  Future<void> initDetail() async {

    final result = await Api.fetchGameDetailById(gameId);
    if (result != null) {
      detail.value = result;
      loading.value = false;
      detail.refresh();
    }
  }

  @override
  void onReady() {
    super.onReady();
    gameId = int.tryParse(Get.parameters['id'] ?? '') ?? 0;
    LoadingView.singleton.wrap(
        context: Get.context!,
        color: COLOR.white,
        // background: COLOR.color_111,
        asyncFunction: () async {
          return await initDetail();
        });
  }

  void toBuy() async {
    var success = await LoadingView.singleton.wrap(
        context: Get.context!,
        color: COLOR.white,
        asyncFunction: () async {
          return await Api.toBuyGame(gameId);
        });

    if (success) {
      initDetail();
      // buySuccess();
      showToast("购买成功点击下方链接下载");
      //更新一下金币余额 用户信息
      userService.updateAll();
    } else {
      buyFailed();
    }
  }

  void submitLike() async {
    var isLike = detail.value.isLike ?? false;
    var success = await LoadingView.singleton.wrap(
        context: Get.context!,
        color: COLOR.white,
        asyncFunction: () async {
          return await Api.submitLike(gameId, isLike);
        });

    if (success) {
      detail.value.isLike = !isLike;
      // buySuccess();
      detail.refresh();
      showToast("收藏成功");
    } else {
      buyFailed();
    }
  }

  void unlockGame() {
    if ((userService.assets.gold ?? 0) >= (detail.value.priceGold ?? 0) ||
        (userService.user.adultGameFreeNum ?? 0) > 0) {
      toBuy();
    } else {
      buyFailed();
    }
    // if (detail.value.isLock == false) {
    //   buySuccess();
    // } else {
    //
    //   // showToPayDialog(
    //   //     discount: 0,
    //   //     discountPrice: detail.value.priceGold ?? 0,
    //   //     originPrice: detail.value.priceGold ?? 0,
    //   //     Get.context!,
    //   //     onRechargeButton: () => Get.toNamed(Routes.recharge),
    //   //     onMask: () => SmartDialog.dismiss(),
    //   //     onPay: () => toBuy(),
    //   //     hideVipAndOrigin: true);
    // }
  }

  void buyFailed() {
    permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
        okAction: () {
          Get.toNamed(Routes.recharge);
        });
  }

  void buySuccess() {
    _showLinkDialog();
  }

  void _showLinkDialog() {
    SmartDialog.show(
      alignment: Alignment.center,
      builder: (context) {
        return BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 286.w,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: COLOR.color_111,
                  borderRadius: BorderRadius.circular(12.w),
                ),
                padding: EdgeInsets.only(bottom: 29.w, top: 21.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Center(
                      child: TextView(
                        text: "游戏下载链接",
                        color: COLOR.white,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    26.verticalSpace,
                    TextView(
                      text: detail.value.downUrl ?? "",
                      color: COLOR.white,
                      fontSize: 13.w,
                      textAlign: TextAlign.center,
                    ),
                    12.verticalSpace,
                    if (extractionText.isNotEmpty)
                      TextView(
                        text: extractionText,
                        color: COLOR.white,
                        fontSize: 13.w,
                        textAlign: TextAlign.center,
                      ),
                    45.verticalSpace,
                    Container(
                        alignment: Alignment.center,
                        width: 160.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                            color: COLOR.color_B940FF,
                            borderRadius: BorderRadius.circular(20.w)),
                        child: TextView(
                          text: '复制链接',
                          fontSize: 14.w,
                          color: COLOR.white,
                        ).onOpaqueTap(() async {
                          await Clipboard.setData(
                              ClipboardData(text: detail.value.downUrl ?? ""));
                          // showToast("复制成功");
                        }))
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
