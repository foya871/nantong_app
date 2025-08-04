/*
 * @Author: wdz
 * @Date: 2024-10-14 16:07:58
 * @LastEditTime: 2025-06-09 14:37:53
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/repositories/sys_partner.dart
 */
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/partner_model/partner_model.dart';

import '../http/service/api_service.dart';

abstract class SignInRepository {
  Future<List<PartnerModel>> fetchPartnerList(int labelType);

  Future<void> fetchClickReport(String id);
}

class SignInRepositoryImpl implements SignInRepository {
  @override
  Future<List<PartnerModel>> fetchPartnerList(int labelType) async {
    return await httpInstance.get(
        url: "sys/partner/list",
        complete: PartnerModel.fromJson,
        queryMap: {
          "labelType": labelType,
        });
  }

  @override
  Future<void> fetchClickReport(String id) async {
    return await httpInstance.post(url: "sys/partner/click/report", body: {
      "id": id,
    });
  }
}
