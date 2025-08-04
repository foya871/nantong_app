import 'package:get/get.dart';
import 'package:nantong_app/model/community/filter_model.dart';

class CommunityTabPageController extends GetxController {
  var filters01 = <FilterModel>[].obs;
  var filters02 = <FilterModel>[].obs;
  var filterType01 = 0.obs;
  var filterType02 = 1.obs;

  @override
  void onInit() {
    getFilters01();
    getFilters02();
    super.onInit();
  }

  Future getFilters01() async {
    filters01.add(FilterModel.add('全部', 0));
    filters01.add(FilterModel.add('未观看', 1));
    filters01.add(FilterModel.add('已观看', 2));
  }

  Future getFilters02() async {
    filters02.add(FilterModel.add('时间_新至旧', 1));
    filters02.add(FilterModel.add('时间_旧至新', 2));
    filters02.add(FilterModel.add('观看_多至少', 3));
    filters02.add(FilterModel.add('评论_多至少', 4));
  }

  Future notifyDataSetChanged01(int position) async {
    filterType01.value = filters01[position].type ?? 0;
  }

  Future notifyDataSetChanged02(int position) async {
    filterType02.value = filters02[position].type ?? 1;
  }
}
