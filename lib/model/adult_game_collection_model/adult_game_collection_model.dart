import 'package:freezed_annotation/freezed_annotation.dart';

part 'adult_game_collection_model.freezed.dart';
part 'adult_game_collection_model.g.dart';

@freezed
class AdultGameCollectionModel with _$AdultGameCollectionModel {
  factory AdultGameCollectionModel({
    int? gameCollectionId,
    String? gameCollectionName,
  }) = _AdultGameCollectionModel;

  factory AdultGameCollectionModel.fromJson(Map<String, dynamic> json) =>
      _$AdultGameCollectionModelFromJson(json);
}
