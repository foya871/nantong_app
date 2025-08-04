import 'package:json2dart_safe/json2dart.dart';

class TimeDiscountModel {
  String? actUrl;
  int? countDown;
  String? coverPicture;
  int? jumpType;

  TimeDiscountModel({
    actUrl,
    countDown,
    coverPicture,
    jumpType,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('actUrl', actUrl)
      ..put('countDown', countDown)
      ..put('coverPicture', coverPicture)
      ..put('jumpType', jumpType);
  }

  TimeDiscountModel.fromJson(Map<String, dynamic> json) {
    actUrl = json.asString('actUrl');
    countDown = json.asInt('countDown');
    coverPicture = json.asString('coverPicture');
    jumpType = json.asInt('jumpType');
  }

  static TimeDiscountModel toBean(Map<String, dynamic> json) =>
      TimeDiscountModel.fromJson(json);
}
