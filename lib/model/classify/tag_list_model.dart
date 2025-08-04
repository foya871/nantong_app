import 'package:json2dart_safe/json2dart.dart';

const _allTagsTitle= '全部';
const _allTagsTitleId = -98765431;

class TagListModel{
  int? tagId;
  int? status;
  int? sortNum;
  int rankNum = 0; // 本地排序用 全部设置相对较大值，保证排第一位
  String? title;
  String? id;
  bool isSelect = false;

  TagListModel({this.tagId,this.title,});

  bool get isAll => tagId == _allTagsTitleId;

  TagListModel.all({String? title})
      : tagId = _allTagsTitleId,
        title = title ?? _allTagsTitle,
        rankNum = 99999,
        sortNum = 0;

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('tagId',this.tagId)
      ..put('status',this.status)
      ..put('sortNum',this.sortNum)
      ..put('title',this.title)
      ..put('id',this.id);
  }

  TagListModel.fromJson(Map<String, dynamic> json) {
    this.tagId=json.asInt('tagId');
    this.status=json.asInt('status');
    this.sortNum=json.asInt('sortNum');
    this.title=json.asString('title');
    this.id=json.asString('id');
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
          other is TagListModel && runtimeType == other.runtimeType && tagId == other.tagId;

  @override
  int get hashCode => id.hashCode;
}