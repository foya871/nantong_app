import 'dart:async';
import 'package:get/get.dart';
import '../http/api/api.dart';
import '../model/ai/ai_models.dart';
import '../model/classify/classify_models.dart';
import '../model/deduct/deduct_models.dart';

class AppService extends GetxService {
  // 暂时没有提供obs, 手动update, 有需要再改
  List<ClassifyModel> shiPinTabs = <ClassifyModel>[];

  // 暂时没有提供obs, 手动update, 有需要再改
  AiEntranceConfigModel aiEntrance = AiEntranceConfigModel.empty();
  DeductTypeModel? deducts;

  String landUrl = '';

  // <error>
  Completer<Object?> networkInitCompleter = Completer();

  Future<Object?> sendNetworkInitReq() {
    Future.wait([
      _updateClassifyTabs(),
      updateDeducts(),
      Api.fetchAILink(),
      // getSharedLink(),
    ]).then((_) {
      // if (shiPinTabs.isEmpty) {
      //   networkInitCompleter.complete('首页初始化失败');
      // } else {
      //   networkInitCompleter.complete(null);
      // }
    }).onError((err, stack) {
      networkInitCompleter.complete(err ?? '初始化失败');
    });
    return networkInitCompleter.future;
  }

  Future<bool> fetchLandURL() async {
    try {
      final result = await Api.getShareLink();
      final url = result?.url ?? '';
      landUrl = url;
      return url.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  Future<bool> _updateClassifyTabs() async {
    final shiPinClassify = await Api.fetchShiPinClasifyList();
    if (shiPinClassify != null) {
      // 前端加上关注
      shiPinTabs.assignAll([ClassifyModel.attention(), ...shiPinClassify]);
    }
    return true;
  }

  Future updateDeducts() async {
    final resp = await Api.fetchDeductType();
    if (resp?.status == true) {
      deducts = resp;
    }
  }
}
