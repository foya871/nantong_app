import 'package:json2dart_safe/json2dart.dart';

class CommunityClassifyModel {
  int? classifyId;
  String? name;
  int? type; //类型 1-日签，2-阅读，3-插画，4-休闲，5-关注 6-电台
  String? checkFilesNum; //查档配置的数量
  String? gameNum; //游戏真实的数量

  CommunityClassifyModel.add(
    String this.name,
    int this.type,
  );

  CommunityClassifyModel.addTab(String this.name, int this.type);

  CommunityClassifyModel({
    this.classifyId,
    this.name,
    this.type,
    this.checkFilesNum,
    this.gameNum,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('classifyId', classifyId)
      ..put('name', name)
      ..put('type', type)
      ..put('checkFilesNum', checkFilesNum)
      ..put('gameNum', gameNum);
  }

  CommunityClassifyModel.fromJson(Map<String, dynamic> json) {
    classifyId = json.asInt('classifyId');
    name = json.asString('name');
    type = json.asInt('type');
    checkFilesNum = json.asString('checkFilesNum');
    gameNum = json.asString('gameNum');
  }

  static CommunityClassifyModel toBean(dynamic json) =>
      CommunityClassifyModel.fromJson(json);
}
