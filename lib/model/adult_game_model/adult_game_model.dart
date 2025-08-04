import 'package:freezed_annotation/freezed_annotation.dart';

part 'adult_game_model.freezed.dart';
part 'adult_game_model.g.dart';

@freezed
class AdultGameModel with _$AdultGameModel {
  factory AdultGameModel({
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
  }) = _AdultGameModel;

  factory AdultGameModel.fromJson(Map<String, dynamic> json) =>
      _$AdultGameModelFromJson(json);
}
