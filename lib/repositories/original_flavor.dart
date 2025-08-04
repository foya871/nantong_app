import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/original_flavor_cell_model/original_flavor_cell_model.dart';

import '../http/service/api_service.dart';

abstract class OriginalFlavorRepository {
  Future<List<OriginalFlavorCellModel>> fetchOriginalFlavorList(
      {String? title, int? page = 1});
}

class OriginalFlavorRepositoryImpl extends OriginalFlavorRepository {
  @override
  Future<List<OriginalFlavorCellModel>> fetchOriginalFlavorList(
      {String? title, int? page = 1}) async {
    List<OriginalFlavorCellModel> result = await httpInstance.get(
        url: 'product/list',
        queryMap: {
          'page': page,
          'pageSize': 10,
          'title': title,
        },
        complete: OriginalFlavorCellModel.fromJson);
    return result;
  }
}
