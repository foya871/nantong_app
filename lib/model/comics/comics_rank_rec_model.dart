import 'package:json2dart_safe/json2dart.dart';

class ComicsRankRecModel {
  String? id;
  String? img;
  int? targetId;
  int? type;
  int? sortNum;
  String? createdAt;
  String? updatedAt;

  ComicsRankRecModel({
    this.id,
    this.img,
    this.targetId,
    this.type,
    this.sortNum,
    this.createdAt,
    this.updatedAt,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('img', img)
      ..put('targetId', targetId)
      ..put('type', type)
      ..put('sortNum', sortNum)
      ..put('createdAt', createdAt)
      ..put('updatedAt', updatedAt);
  }

  ComicsRankRecModel.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    img = json.asString('img');
    targetId = json.asInt('targetId');
    type = json.asInt('type');
    sortNum = json.asInt('sortNum');
    createdAt = json.asString('createdAt');
    updatedAt = json.asString('updatedAt');
  }

  static ComicsRankRecModel toBean(Map<String, dynamic> json) =>
      ComicsRankRecModel.fromJson(json);
}
