import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_prize_model.freezed.dart';
part 'sign_in_prize_model.g.dart';

@freezed
class SignInPrizeModel with _$SignInPrizeModel {
  factory SignInPrizeModel({
    String? desc,
    String? image,
    int? needIntegral,
    int? prizeId,
    String? prizeName,
    int? prizeType,
    int? sendNum,
  }) = _SignInPrizeModel;

  factory SignInPrizeModel.fromJson(Map<String, dynamic> json) =>
      _$SignInPrizeModelFromJson(json);
}
