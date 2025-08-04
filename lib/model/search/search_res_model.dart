/*
 * @Author: ziqi jhzq12345678
 * @Date: 2025-01-16 16:58:34
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-17 15:33:58
 * @FilePath: /nantong_app/lib/model/search/search_res_model.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:json2dart_safe/json2dart.dart';
import 'package:nantong_app/model/choice/choice_models.dart';
import 'package:nantong_app/model/comics/comics_base.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/model/search/search_user_model.dart';
import 'package:nantong_app/model/video_base_model.dart';

import '../adult_game_model/game_list_info_model.dart';

class SearchResModel {
  List<SearchUserModel>? userList;
  List<CommunityTopicModel>? topicList;
  String? domain;
  List<CommunityModel>? dynamicList;
  List<VideoBaseModel>? videoList;
  List<ComicsBaseModel>? comicsListResList;
  List<VideoBaseModel>? serialList;
  List<GameListInfoModel>? gameList;

  SearchResModel({
    this.userList,
    this.topicList,
    this.domain,
    this.dynamicList,
    this.videoList,
    this.comicsListResList,
    this.serialList,
    this.gameList,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('userList', userList?.map((v) => v.toJson()).toList())
      ..put('topicList', topicList?.map((v) => v.toJson()).toList())
      ..put('domain', domain)
      ..put('dynamicList', dynamicList?.map((v) => v.toJson()).toList())
      ..put('comicsListResList', comicsListResList?.map((v) => v.toJson()).toList())
      ..put('serialList', serialList?.map((v) => v.toJson()).toList())
      ..put('gameList', gameList?.map((v) => v.toJson()).toList())
      ..put('videoList', videoList?.map((v) => v.toJson()).toList());
  }

  SearchResModel.fromJson(Map<String, dynamic> json) {
    userList = json.asList<SearchUserModel>('userList',
        (v) => SearchUserModel.fromJson(Map<String, dynamic>.from(v)));
    topicList = json.asList<CommunityTopicModel>('topicList',
        (v) => CommunityTopicModel.fromJson(Map<String, dynamic>.from(v)));
    domain = json.asString('domain');
    dynamicList = json.asList<CommunityModel>('dynamicList',
        (v) => CommunityModel.fromJson(Map<String, dynamic>.from(v)));
    videoList = json.asList<VideoBaseModel>('videoList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
    comicsListResList = json.asList<ComicsBaseModel>('comicsListResList',
        (v) => ComicsBaseModel.fromJson(Map<String, dynamic>.from(v)));
    serialList = json.asList<VideoBaseModel>('serialList',
        (v) => VideoBaseModel.fromJson(Map<String, dynamic>.from(v)));
    gameList = json.asList<GameListInfoModel>('gameList',
        (v) => GameListInfoModel.fromJson(Map<String, dynamic>.from(v)));
  }

  static SearchResModel toBean(Map<String, dynamic> json) =>
      SearchResModel.fromJson(json);
}

class CdnRes {
  String? id;
  String? line;
  int? mark;

  CdnRes({
    this.id,
    this.line,
    this.mark,
  });

  Map<String, dynamic> toJson() {
    return <String, dynamic>{}
      ..put('id', id)
      ..put('line', line)
      ..put('mark', mark);
  }

  CdnRes.fromJson(Map<String, dynamic> json) {
    id = json.asString('id');
    line = json.asString('line');
    mark = json.asInt('mark');
  }

  static dynamic toBean(dynamic json) => CdnRes.fromJson(json);
}
