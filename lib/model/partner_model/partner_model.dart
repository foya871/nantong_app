import 'package:freezed_annotation/freezed_annotation.dart';

part 'partner_model.freezed.dart';
part 'partner_model.g.dart';

@freezed
class PartnerModel with _$PartnerModel {
  factory PartnerModel({
    String? apkLink,
    int? clickNum,
    DateTime? createdAt,
    String? icon,
    String? id,
    String? innerLink,
    bool? isOpen,
    int? labelType,
    String? link,
    String? name,
    int? sortNum,
    DateTime? startTime,
    DateTime? stopTime,
    DateTime? updatedAt,
  }) = _PartnerModel;

  factory PartnerModel.fromJson(Map<String, dynamic> json) =>
      _$PartnerModelFromJson(json);
}
