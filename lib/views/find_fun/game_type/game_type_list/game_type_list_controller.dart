import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../../http/api/api.dart';
import '../../../../model/adult_game_model/game_list_info_model.dart';
import '../../../../utils/logger.dart';

class GameTypeListController extends GetxController {
  final PagingController<int, GameListInfoModel> pagingController =
      PagingController(firstPageKey: 1);

  final int gameCollectionId;

  GameTypeListController({required this.gameCollectionId});

  var bigGame = GameListInfoModel().obs;
  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    _queryGameList(1);
  }

  @override
  void onReady() {
    super.onReady();
    pagingController.addPageRequestListener((pageKey) {
      _queryGameList(pageKey);
    });
  }

  _queryGameList(int page) async {
    Api.queryGameList(
            page: page, pageSize: 20, gameCollectionId: gameCollectionId)
        .then((res) {
      if (page == 1) {
        if (res.isNotEmpty && res.first.sortNum == 1) {
          bigGame.value = res.first;
          res.removeAt(0);
        }
      }
      final isLastPage = res.length < 20;
      if (isLastPage) {
        pagingController.appendLastPage(res);
      } else {
        pagingController.appendPage(res, page + 1);
      }
    });
  }

  @override
  void dispose() {
    pagingController.dispose();
    super.dispose();
  }
}
