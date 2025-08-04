import 'dart:convert';

class VideoTag {
  final String? createdAt;
  final int? favoritesNum;
  final int? hotValue;
  final String? id;
  final int? likeNum;
  final int? parentId;
  final int? sortNum;
  final bool? status;
  final int? tagsId;
  final String? tagsTitle;
  final String? updatedAt;
  final int? videoNum;
  VideoTag({
    this.createdAt,
    this.favoritesNum,
    this.hotValue,
    this.id,
    this.likeNum,
    this.parentId,
    this.sortNum,
    this.status,
    this.tagsId,
    this.tagsTitle,
    this.updatedAt,
    this.videoNum,
  });

  VideoTag copyWith({
    String? createdAt,
    int? favoritesNum,
    int? hotValue,
    String? id,
    int? likeNum,
    int? parentId,
    int? sortNum,
    bool? status,
    int? tagsId,
    String? tagsTitle,
    String? updatedAt,
    int? videoNum,
  }) {
    return VideoTag(
      createdAt: createdAt ?? this.createdAt,
      favoritesNum: favoritesNum ?? this.favoritesNum,
      hotValue: hotValue ?? this.hotValue,
      id: id ?? this.id,
      likeNum: likeNum ?? this.likeNum,
      parentId: parentId ?? this.parentId,
      sortNum: sortNum ?? this.sortNum,
      status: status ?? this.status,
      tagsId: tagsId ?? this.tagsId,
      tagsTitle: tagsTitle ?? this.tagsTitle,
      updatedAt: updatedAt ?? this.updatedAt,
      videoNum: videoNum ?? this.videoNum,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'createdAt': createdAt,
      'favoritesNum': favoritesNum,
      'hotValue': hotValue,
      'id': id,
      'likeNum': likeNum,
      'parentId': parentId,
      'sortNum': sortNum,
      'status': status,
      'tagsId': tagsId,
      'tagsTitle': tagsTitle,
      'updatedAt': updatedAt,
      'videoNum': videoNum,
    };
  }

  factory VideoTag.fromMap(Map<String, dynamic> map) {
    return VideoTag(
      createdAt: map['createdAt'] as String?,
      favoritesNum: map['favoritesNum']?.toInt(),
      hotValue: map['hotValue']?.toInt(),
      id: map['id'] as String?,
      likeNum: map['likeNum']?.toInt(),
      parentId: map['parentId']?.toInt(),
      sortNum: map['sortNum']?.toInt(),
      status: map['status'] as bool?,
      tagsId: map['tagsId']?.toInt(),
      tagsTitle: map['tagsTitle'] as String?,
      updatedAt: map['updatedAt'] as String?,
      videoNum: map['videoNum']?.toInt(),
    );
  }

  String toJson() => json.encode(toMap());

  factory VideoTag.fromJson(String source) =>
      VideoTag.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'VideoTag(createdAt: $createdAt, favoritesNum: $favoritesNum, hotValue: $hotValue, id: $id, likeNum: $likeNum, parentId: $parentId, sortNum: $sortNum, status: $status, tagsId: $tagsId, tagsTitle: $tagsTitle, updatedAt: $updatedAt, videoNum: $videoNum)';
  }

  @override
  bool operator ==(covariant VideoTag other) {
    if (identical(this, other)) return true;

    return other.createdAt == createdAt &&
        other.favoritesNum == favoritesNum &&
        other.hotValue == hotValue &&
        other.id == id &&
        other.likeNum == likeNum &&
        other.parentId == parentId &&
        other.sortNum == sortNum &&
        other.status == status &&
        other.tagsId == tagsId &&
        other.tagsTitle == tagsTitle &&
        other.updatedAt == updatedAt &&
        other.videoNum == videoNum;
  }

  @override
  int get hashCode {
    return createdAt.hashCode ^
        favoritesNum.hashCode ^
        hotValue.hashCode ^
        id.hashCode ^
        likeNum.hashCode ^
        parentId.hashCode ^
        sortNum.hashCode ^
        status.hashCode ^
        tagsId.hashCode ^
        tagsTitle.hashCode ^
        updatedAt.hashCode ^
        videoNum.hashCode;
  }
}
