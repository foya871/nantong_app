import 'package:json2dart_safe/json2dart.dart';

class SameUserModel {
  String? createdAt;
  num? guessRate;
  String? id;
  String? logo;
  String? nickName;
  List<TopTags>? topTags;
  int? totalGuessNum;
  int? totalScore;
  String? updatedAt;
  int? userId;

  SameUserModel({
    this.createdAt,
    this.guessRate,
    this.id,
    this.logo,
    this.nickName,
    this.topTags,
    this.totalGuessNum,
    this.totalScore,
    this.updatedAt,
    this.userId,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('createdAt', this.createdAt)
      ..put('guessRate', this.guessRate)
      ..put('id', this.id)
      ..put('logo', this.logo)
      ..put('nickName', this.nickName)
      ..put('topTags', this.topTags?.map((v) => v.toJson()).toList())
      ..put('totalGuessNum', this.totalGuessNum)
      ..put('totalScore', this.totalScore)
      ..put('updatedAt', this.updatedAt)
      ..put('userId', this.userId);
  }

  SameUserModel.fromJson(Map<String, dynamic> json) {
    this.createdAt = json.asString('createdAt');
    this.guessRate = json.asNum('guessRate');
    this.id = json.asString('id');
    this.logo = json.asString('logo');
    this.nickName = json.asString('nickName');
    this.topTags = json.asList<TopTags>('topTags', (v) => TopTags.fromJson(v));
    this.totalGuessNum = json.asInt('totalGuessNum');
    this.totalScore = json.asInt('totalScore');
    this.updatedAt = json.asString('updatedAt');
    this.userId = json.asInt('userId');
  }

  static SameUserModel toBean(Map<String, dynamic> json) =>
      SameUserModel.fromJson(json);
}

class TopTags {
  num? rate;
  num? score;
  int? tagsId;
  String? tagsTitle;

  TopTags({
    this.rate,
    this.score,
    this.tagsId,
    this.tagsTitle,
  });

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('rate', this.rate)
      ..put('score', this.score)
      ..put('tagsId', this.tagsId)
      ..put('tagsTitle', this.tagsTitle);
  }

  TopTags.fromJson(Map<dynamic, dynamic> json) {
    this.rate = json.asNum('rate');
    this.score = json.asNum('score');
    this.tagsId = json.asInt('tagsId');
    this.tagsTitle = json.asString('tagsTitle');
  }
}
