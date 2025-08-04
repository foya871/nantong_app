/*
 * @Author: wdz
 * @Date: 2025-01-16 11:30:35
 * @LastEditTime: 2025-07-08 11:24:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/shi_pin/controllers/choice/choice_detail_page_controller.dart
 */
import 'package:get/get.dart';

import '../../../../http/api/api.dart';
import '../../../../model/choice/choice_models.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/enum.dart';
import '../../../../utils/utils.dart';
import '../station_choice_detail_base_page_controller.dart';

class ChoiceDetailPageController extends StationChoiceDetailBasePageController {
  late final VideoChoiceModel choice;

  late int classifyId;
  @override
  String get title => choice.choiceName;
  @override
  String get info => choice.info;
  @override
  String get coverImg => choice.coverImg;
  @override
  Future<List<VideoBaseModel>?> Function(int page, int pageSize) dataFetcherApi(
      VideoSortType sortType) {
    return (int page, int pageSize) => Api.fetchVideosByChoiceId(
          choiceId: choice.choiceId,
          page: page,
          pageSize: pageSize,
          sortType: sortType,
        );
  }

  @override
  bool get isVerticalLayout => false;

  @override
  void onInit() {
    choice = Utils.asType<VideoChoiceModel>(Get.arguments?['choice'])!;
    classifyId = Utils.asType<int>(Get.arguments?['classifyId'])!;
    super.onInit();
  }
}
