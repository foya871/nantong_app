import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/original_publish_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/zservices/user_service.dart';

import '../../../components/diolog/loading/loading_view.dart';

class OriginalPageController extends GetxController {
  final userService = Get.find<UserService>();

  EasyRefreshController refreshController = EasyRefreshController();
  final PagingController<int, OriginalPublishModel> pagingControllers =
      PagingController(firstPageKey: 1);
  int pageIndex = 1;

  onRefresh() {
    pageIndex = 1;
    getOriginalList(isRefresh: true);
  }

  onLoad() {
    pageIndex++;
    getOriginalList(isRefresh: false);
  }

  getOriginalList({required bool isRefresh}) async {
    if (isRefresh) {
      pagingControllers.refresh();
    }
    final response = await Api.getOriginalList(page: pageIndex);
    if (response.isNotEmpty) {
      pagingControllers.appendPage(response, pageIndex);
    } else {
      pagingControllers.appendLastPage([]);
    }
  }

  buyOriginal(
      {required int productId,
      required int price,
      required String name,
      required String contactDetails,
      required String address,
      required String detailAddress,
      required String smartDialogTag}) async {
    if ((userService.assets.gold ?? 0) < price) {
      showAlertDialog(
        Get.context!,
        title: "余额不足，请充值",
        backgroundImage: AppImagePath.balance_insufficient_dialog_bg,
        content: ImageView(
          src: AppImagePath.balance_insufficient_dialog,
          width: 80.w,
          height: 80.w,
        ),
        leftText: "取消",
        rightText: "立即充值",
        onRightButton: () {
          SmartDialog.dismiss(tag: smartDialogTag);
          Get.toNamed(Routes.recharge);
        },
      );
      return;
    }
    try {
      LoadingView.singleton.wrap(
          context: Get.context!,
          asyncFunction: () async {
            await Api.buyOriginal(
                productId: productId,
                name: name,
                contactDetails: contactDetails,
                address: address,
                detailAddress: detailAddress);
          });
      showToast("购买成功");
    } catch (e) {
      showToast(e.toString());
    } finally {
      LoadingView.singleton.dismiss();
      onRefresh();
    }
  }
}
