import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/comics/comics_rank_rec_model.dart';
import 'package:tuple/tuple.dart';

import '../../http/api/api.dart';
import '../../model/comics/comics_base.dart';

class ComicsRankPageController extends GetxController
    with StateMixin, GetTickerProviderStateMixin {
  ComicsRankPageController();

  RxList<ComicsRankRecModel> comicsRecList = <ComicsRankRecModel>[].obs; //推荐
  RxList<ComicsBaseModel> comics = <ComicsBaseModel>[].obs; //漫画

  // late TabController tabController;
  EasyRefreshController refreshController = EasyRefreshController();
  static const rankTabs = <Tuple2<String, int>>[
    Tuple2('人气周榜', 1),
    Tuple2('人气月榜', 2),
    Tuple2('收藏榜', 3),
    Tuple2('喜欢榜', 4),
  ];

  static int getComicsRankByIndex(int index) => rankTabs[index].item2;

  static String? getComicsTabNameByIndex(int index) => rankTabs[index].item1;

  RxInt selectIndex = 0.obs;
  RxInt carouselCurrentIndex = 0.obs; // 轮播图当前索引
  int page = 1;
  final pageSize = 20;

  @override
  void onInit() {
    super.onInit();
    // tabController = TabController(length: rankTabs.length, vsync: this);
    fetchComicsRankRecData();
    initData(true);
  }

  void changeTab(int index) {
    selectIndex.value = index;
    initData(true);
  }

  @override
  void onClose() {
    // tabController?.dispose();
  }

  Future<void> initData(bool isRefresh) async {
    //comics/base/getComicsRank
    if (comics.isEmpty) {
      change(null, status: RxStatus.loading());
    }
    if (isRefresh) {
      page = 1;
    }
    // change(null, status: RxStatus.loading());
    final r = await Api.fetchComicsRankList(
        page: page,
        pageSize: pageSize,
        type: getComicsRankByIndex(selectIndex.value));
    if (r == null) {
      if (isRefresh && comics.isEmpty) {
        change(null, status: RxStatus.error());
      }
    } else {
      if (isRefresh) {
        comics.clear();
      }
      if (r.isNotEmpty) {
        // 切换或刷新时， 第一个数据显示到顶部。
        comics.addAll(r);
        page++;
      }
      change(null, status: RxStatus.success());
    }
  }

  fetchComicsRankRecData() async {
    final result = await Api.fetchComicsRankRecData();
    if (result != null) {
      comicsRecList.assignAll(result);
    }
  }
}
