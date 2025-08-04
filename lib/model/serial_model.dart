/*
 * @Author: wdz
 * @Date: 2025-06-10 11:22:16
 * @LastEditTime: 2025-06-11 09:06:07
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/model/serial_model.dart
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:nantong_app/model/video_base_model.dart';

class SerialModel {
  List<VideoBaseModel> videos;
  String name;
  int videoNum;
  int fakeWatchTimes;
  bool isEnd;
  String desc;
  List<String>? tagTitles;

  String get updateString => isEnd? "完结": "更新至 $videoNum 集";

  SerialModel.fromJson(Map<String, dynamic> json)
      : videos =
            json.asList<VideoBaseModel>('videos', VideoBaseModel.toBean) ?? [],
        name = json.asString('name'),
        fakeWatchTimes = json.asInt("fakeWatchTimes"),
        desc = json.asString("desc"),
        isEnd = json.asBool("isEnd", false),
        tagTitles = json.asList<String>("tagTitles") ?? [],
        videoNum = json.asInt('videoNum');
}
