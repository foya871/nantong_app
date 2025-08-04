import 'package:json2dart_safe/json2dart.dart';

class GameListInfoModel {
  int? gameId;
  String? gameName;
  String? coverPicture;
  String? gameIntroduction;
  String? publicityList;
  int? priceGold;
  String? tag;
  List<int>? gameCollectionIds;
  String? downUrl;
  String? pcDownUrl;
  int? hostType;
  String? gameOldVersion;
  int? sortNum;
  double? gameLastVersion;
  String? newDownUrl;
  String? newPcDownUrl;
  int? newPriceGold;
  bool? ifBuyLastVersion;
  String? updateVersion;
  int? buyNum;
  bool? isLike;

  GameListInfoModel({
    this.gameId,
    this.gameName,
    this.coverPicture,
    this.gameIntroduction,
    this.publicityList,
    this.priceGold,
    this.tag,
    this.gameCollectionIds,
    this.downUrl,
    this.pcDownUrl,
    this.hostType,
    this.gameOldVersion,
    this.sortNum,
    this.gameLastVersion,
    this.newDownUrl,
    this.newPcDownUrl,
    this.newPriceGold,
    this.ifBuyLastVersion,
    this.updateVersion,
    this.buyNum,
    this.isLike,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('gameId', this.gameId)
      ..put('gameName', this.gameName)
      ..put('coverPicture', this.coverPicture)
      ..put('gameIntroduction', this.gameIntroduction)
      ..put('publicityList', this.publicityList)
      ..put('priceGold', this.priceGold)
      ..put('tag', this.tag)
      ..put('gameCollectionIds', this.gameCollectionIds)
      ..put('downUrl', this.downUrl)
      ..put('pcDownUrl', this.pcDownUrl)
      ..put('hostType', this.hostType)
      ..put('gameOldVersion', this.gameOldVersion)
      ..put('sortNum', this.sortNum)
      ..put('gameLastVersion', this.gameLastVersion)
      ..put('newDownUrl', this.newDownUrl)
      ..put('newPcDownUrl', this.newPcDownUrl)
      ..put('newPriceGold', this.newPriceGold)
      ..put('ifBuyLastVersion', this.ifBuyLastVersion)
      ..put('updateVersion', this.updateVersion)
      ..put('buyNum', this.buyNum)
      ..put('isLike', this.isLike);
  }

  GameListInfoModel.fromJson(Map<String, dynamic> json) {
    this.gameId = json.asInt('gameId');
    this.gameName = json.asString('gameName');
    this.coverPicture = json.asString('coverPicture');
    this.gameIntroduction = json.asString('gameIntroduction');
    this.publicityList = json.asString('publicityList');
    this.priceGold = json.asInt('priceGold');
    this.tag = json.asString('tag');
    this.gameCollectionIds = json.asList<int>('gameCollectionIds', null);
    this.downUrl = json.asString('downUrl');
    this.pcDownUrl = json.asString('pcDownUrl');
    this.hostType = json.asInt('hostType');
    this.gameOldVersion = json.asString('gameOldVersion');
    this.sortNum = json.asInt('sortNum');
    this.gameLastVersion = json.asDouble('gameLastVersion');
    this.newDownUrl = json.asString('newDownUrl');
    this.newPcDownUrl = json.asString('newPcDownUrl');
    this.newPriceGold = json.asInt('newPriceGold');
    this.ifBuyLastVersion = json.asBool('ifBuyLastVersion');
    this.updateVersion = json.asString('updateVersion');
    this.buyNum = json.asInt('buyNum');
    this.isLike = json.asBool('isLike');
  }

  static GameListInfoModel toBean(Map<String, dynamic> json) =>
      GameListInfoModel.fromJson(json);
}
