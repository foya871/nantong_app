import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/http/api/api.dart';

import '../../../../model/message/same_user_model.dart';
import '../../../../zservices/user_service.dart';

class SearchTopGuessUesrController extends GetxController {
  final PagingController<int, SameUserModel> pagingController =
      PagingController<int, SameUserModel>(firstPageKey: 1);

  RxBool isLoading = false.obs;
  var topTags = '';

  @override
  void onInit() {
    super.onInit();

    pagingController.addPageRequestListener((pagekey) {
      _getGuessUser(pagekey);
    });
    _queryUserPortrait();
    _getGuessUser(1);
  }

  _queryUserPortrait() {
    var user = Get.find<UserService>();
    Api.getUserPortrait(
      userId: user.user.userId ?? 0,
    ).then((value) {
      if (value?.isNotEmpty == true) {
        if (value![0].topTags?.isNotEmpty == true) {
          topTags = value[0].topTags![0].tagsTitle ?? "";
        }
      }
      // topTags = '猜你喜欢';
      update();
    });
  }

  _getGuessUser(int page) {
    Api.getSameUserListTwo(
      page: page,
      pageSize: 15,
    ).then((value) {
      if (value.length < 15) {
        pagingController.appendLastPage(value);
      } else {
        pagingController.appendPage(value, page + 1);
      }
      if (page == 1 && value.isNotEmpty) {
        update();
      }
    });
  }

  @override
  void onClose() {
    pagingController.dispose();
    super.onClose();
  }
}
