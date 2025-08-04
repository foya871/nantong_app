import 'package:freezed_annotation/freezed_annotation.dart';

part 'adult_game_detail_model.freezed.dart';
part 'adult_game_detail_model.g.dart';

@freezed
class AdultGameDetailModel with _$AdultGameDetailModel {
  factory AdultGameDetailModel({
    int? buyNum,
    String? cheatNum,
    int? cheatNumPrice,
    String? coverPicture,
    String? downUrl,
    List<int>? gameCollectionIds,
    int? gameId,
    String? gameIntroduction,
    String? gameVersion,
    String? gameName,
    List<int>? hostType,
    bool? isFavorite,
    bool? isLock,
    bool? isLockCheatNum,
    String? pcDownUrl,
    int? priceGold,
    List<String>? publicityList,
    String? tag,
    bool? hasCheatNum,
  }) = _AdultGameDetailModel;

  factory AdultGameDetailModel.fromJson(Map<String, dynamic> json) =>
      _$AdultGameDetailModelFromJson(json);
}
