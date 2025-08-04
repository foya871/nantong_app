import 'package:json2dart_safe/json2dart.dart';
import 'package:nantong_app/model/classify/tag_list_model.dart';

class ClassTabModel{
  int? classId;
  String? createdAt;
  String? id;
  String? logo;
  int? sortNum;
  int? status;
  List<TagListModel>? tagList;
  String? title;
  int? type;
  String? updatedAt;

  ClassTabModel({this.classId,this.createdAt,this.id,this.logo,this.sortNum,this.status,this.tagList,this.title,this.type,this.updatedAt,});

  Map<String, dynamic> toJson() {
    return Map<String, dynamic>()
      ..put('classId',this.classId)
      ..put('createdAt',this.createdAt)
      ..put('id',this.id)
      ..put('logo',this.logo)
      ..put('sortNum',this.sortNum)
      ..put('status',this.status)
      ..put('tagList', this.tagList?.map((v)=>v.toJson()).toList())
      ..put('title',this.title)
      ..put('type',this.type)
      ..put('updatedAt',this.updatedAt);
  }

  ClassTabModel.fromJson(Map<String, dynamic> json) {
    this.classId=json.asInt('classId');
    this.createdAt=json.asString('createdAt');
    this.id=json.asString('id');
    this.logo=json.asString('logo');
    this.sortNum=json.asInt('sortNum');
    this.status=json.asInt('status');
    this.tagList=json.asList<TagListModel>('tagList',(v)=>TagListModel.fromJson(Map<String, dynamic>.from(v)));
    this.title=json.asString('title');
    this.type=json.asInt('type');
    this.updatedAt=json.asString('updatedAt');
  }

  static ClassTabModel toBean(Map<String, dynamic> json) => ClassTabModel.fromJson(json);
}