import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/arround/query_model.dart';
import 'package:nantong_app/model/message/same_user_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

class SamePageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final int loadType;
  final String city;
  final String province;
  SamePageController(this.loadType, this.province, this.city);

  late QueryModel queryModel;

  int totalCount = 0;

  final userService = Get.find<UserService>();

  bool isLoadedData = false;
  RxInt greetCount = 0.obs;
  @override
  void onInit() {
    queryModel =
        QueryModel(enableQuery: false, cityName: city, loadType: loadType);
    getGreetCount();
    super.onInit();
  }

  final _pageSize = 20;
  List<SameUserModel> sameUserItems = List<SameUserModel>.of([]);

  @override
  Future<IndicatorResult> onRefresh() async {
    resetPage();
    getGreetCount();
    List<SameUserModel>? resp = !queryModel.enableQuery
        ? await Api.getSameUserList(
            topNum: _pageSize,
            page: page,
            pageSize: _pageSize,
          )
        : await Api.getSameUserList(
            topNum: _pageSize,
            page: page,
            pageSize: _pageSize,
          );

    isLoadedData = true;
    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _setList(resp);
    return IndicatorResult.success;
  }

  @override
  Future<IndicatorResult> onLoad() async {
    List<SameUserModel>? resp = !queryModel.enableQuery
        ? await Api.getSameUserList(
            topNum: 10,
            page: page,
            pageSize: _pageSize,
          )
        : await Api.getSameUserList(
            topNum: 10,
            page: page,
            pageSize: _pageSize,
          );

    isLoadedData = true;
    if (resp == null) {
      return IndicatorResult.fail;
    }
    incPage();
    _addList(resp);
    if (resp.length < _pageSize) {
      return IndicatorResult.noMore;
    }
    return IndicatorResult.success;
  }

  void _setList(List<SameUserModel>? list) {
    sameUserItems.clear();
    _addList(list);
  }

  void _addList(List<SameUserModel>? list) {
    if (null != list && list.isNotEmpty) {
      sameUserItems.addAll(list);
    }

    update();
  }

  initQuery(QueryModel q) async {
    queryModel = q;
    await onRefresh();
    update();
  }

  sayHi(SameUserModel sameUser) async {
    await Api.addGreetRecord(sameUser.userId ?? 0);
  }

  getGreetCount() async {
    greetCount.value = await Api.getGreetCount();
    update();
  }
}
