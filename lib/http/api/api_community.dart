part of 'api.dart';

extension ApiCommunity on _Api {
  Future<List<CommunityModel>?> getRankDynamicList() async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/hotRankList',
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<VideoBaseModel>?> queryPersonVideoByType({
    required int userId,
    required int videoMark,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'userId': userId,
          'videoMark': videoMark,
          'page': page,
          'pageSize': pageSize,
        },
        complete: VideoBaseModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<PlayListModel>?> getPlaylist({
    required int type,
    required int userId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<PlayListModel>(
        url: 'playlist/list',
        queryMap: {
          'type': type,
          'userId': userId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: PlayListModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool?> addVideo({
    required String checkSum,
    required String id,
    int? price,
    int? size,
    required int playTime,
    required List<String> tagTitles,
    required String title,
    required String videoUrl,
    List<String>? coverImg,
    /**视频类型：0-普通视频 1-VIP视频 2-付费视频 */
    int? videoType,
    /**竖版封面 */
    List<String>? verticalImg,
  }) async {
    try {
      await httpInstance.post(url: "video/addVideo", body: {
        "checkSum": checkSum,
        "coverImg": coverImg,
        "id": id,
        "playTime": playTime,
        "price": price,
        "size": size,
        "tagTitles": tagTitles,
        "title": title,
        "videoUrl": videoUrl,
        "verticalImg": verticalImg,
        "videoType": videoType,
      });
      return true;
    } catch (_) {
      return false;
    }
  }

  // 短视频-发现
  Future<List<TagsModel>?> fetchShortVideoDiscoverTags() =>
      fetchAllVideoTags(1, true);

  // 片库
  Future<List<TagsModel>?> fetchVideoBoxTags() => fetchAllVideoTags(1);

  ///获取所有标签
  Future<List<TagsModel>?> fetchAllVideoTags(
      [int? mark, bool? isRecommend]) async {
    try {
      final res = await httpInstance.get<TagsModel>(
        url: "video/getVideoTags",
        queryMap: {'mark': mark, 'isRecommend': isRecommend},
        complete: TagsModel.fromJson,
      );
      return res;
    } catch (_) {
      return null;
    }
  }

  Future<bool> communityPraise({
    required int dynamicId,
    required bool isLike,
  }) async {
    try {
      String apiUrl = '';
      if (isLike == true) {
        apiUrl = "community/dynamic/unLike";
      } else {
        apiUrl = "community/dynamic/like";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityFavorite({
    required int dynamicId,
    required bool isFavorite,
  }) async {
    try {
      String apiUrl = '';
      if (isFavorite == true) {
        apiUrl = 'community/dynamic/unFavorite';
      } else {
        apiUrl = 'community/dynamic/favorite';
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> buyInfoPromotion({
    required int infoId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "infoPromotion/pur",
        body: {
          'infoId': infoId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

// 评论点赞
  Future<bool?> dynamicCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'community/dynamic/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  // 取消评论点赞
  Future<bool?> dynamicCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'community/dynamic/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  // toogle 点赞
  Future<bool?> toogleDynamicCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return dynamicCommentUnLike(commentId);
    } else {
      return dynamicCommentLike(commentId);
    }
  }

// 成人资讯评论点赞
  Future<bool?> infoCommentLike(int commentId) async {
    try {
      await httpInstance.post(url: 'infoPromotion/comment/saveLike', body: {
        'commentId': commentId,
      });
      return true;
    } catch (e) {
      return null;
    }
  }

  // 取消评论点赞
  Future<bool?> infoCommentUnLike(int commentId) async {
    try {
      await httpInstance.post(
        url: 'infoPromotion/comment/unLike',
        body: {'commentId': commentId},
      );
      return true;
    } catch (e) {
      return null;
    }
  }

  // toogle 点赞
  Future<bool?> toogleInfocCommentLike(int commentId, {required bool? like}) {
    if (like == true) {
      return infoCommentUnLike(commentId);
    } else {
      return infoCommentLike(commentId);
    }
  }

  ////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  Future<List<CommunityClassifyModel>?> getCommunityClassify() async {
    try {
      final resp = await httpInstance.get<CommunityClassifyModel>(
        url: 'community/dynamic/classify/list',
        complete: CommunityClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityDateModel>?> getDateDynamicList({
    required String queryDate,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityDateModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'queryDate': queryDate,
        },
        complete: CommunityDateModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityDateModel>?> getDateDynamicList2({
    required String queryDate,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityDateModel>(
        url: 'community/dynamic/indexDaily',
        queryMap: {
          'queryDate': queryDate,
        },
        complete: CommunityDateModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityDateModel>?> getDayDynamicList({
    required int classifyId,
    required int viewed,
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      Map<String, dynamic>? queryMap;
      if (viewed == 0) {
        queryMap = {
          'classifyId': classifyId,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        };
      } else if (viewed == 1) {
        queryMap = {
          'classifyId': classifyId,
          'viewed': false,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        };
      } else if (viewed == 2) {
        queryMap = {
          'classifyId': classifyId,
          'viewed': true,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        };
      }
      final resp = await httpInstance.get<CommunityDateModel>(
        url: 'community/dynamic/list',
        queryMap: queryMap,
        complete: CommunityDateModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getDynamicList({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getTypeDynamicList({
    required int classifyId,
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'classifyId': classifyId,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getTopicDynamicList({
    required String topicId,
    required int sortType,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'topicId': topicId,
          'sortType': sortType,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getHotTopicDynamicList({
    required String topicId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/list',
        queryMap: {
          'topicId': topicId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerModel>?> getHotBloggerList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerModel>(
        url: 'community/dynamic/hotUserList',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityTopicModel?> getTopicInfo({
    required String id,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/info',
        queryMap: {
          "id": id,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> topicSubscribe({
    required String id,
    required bool isSubscribe,
  }) async {
    try {
      String apiUrl = '';
      if (isSubscribe == true) {
        apiUrl = "topic/cancel/subscribe";
      } else {
        apiUrl = "topic/subscribe";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'id': id,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<CommunityTopicModel>?> getTopicSubscribeList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/subscribe/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopicHotList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'hot': true,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<TopicClassifyModel>?> getTopicClassify() async {
    try {
      final resp = await httpInstance.get<TopicClassifyModel>(
        url: 'topic/allClassifyList',
        complete: TopicClassifyModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopicClassifyList({
    required int classifyId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'classifyId': classifyId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getPersonDynamicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/person/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityModel>?> getActionDynamicList({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/userAction',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: CommunityModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<CommunityTopicModel>?> getTopicList({
    required int page,
    required int pageSize,
    bool noPage = false,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityTopicModel>(
        url: 'topic/list',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
          'noPage': noPage,
        },
        complete: CommunityTopicModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<bool> communityRelease({
    required CommunityReleaseModel bean,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/release",
        body: bean.toJson(),
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<VideoLabelModel>?> getVideoLabelList() async {
    try {
      final resp = await httpInstance.get<VideoLabelModel>(
        url: 'video/tagsList',
        queryMap: {
          // 'parentId': 0,
        },
        complete: VideoLabelModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<List<BloggerModel>?> getBloggerList({
    required int dynamicId,
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<BloggerModel>(
        url: 'community/dynamic/dynamicLikerList',
        queryMap: {
          'dynamicId': dynamicId,
          'page': page,
          'pageSize': pageSize,
        },
        complete: BloggerModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }

  Future<CommunityModel?> getDynamicInfo({
    required int dynamicId,
  }) async {
    try {
      final resp = await httpInstance.get<CommunityModel>(
        url: 'community/dynamic/dynamicInfo',
        queryMap: {
          'dynamicId': dynamicId,
        },
        complete: CommunityModel.fromJson,
      );
      return resp;
    } catch (e) {
      return null;
    }
  }

  Future<bool> buyCommunity({
    required int dynamicId,
  }) async {
    try {
      final _ = await httpInstance.post(
        url: "community/dynamic/pur",
        body: {
          'dynamicId': dynamicId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<bool> communityAttention({
    required int toUserId,
    required bool isAttention,
  }) async {
    try {
      String apiUrl = '';
      if (isAttention == true) {
        apiUrl = "user/attention/cancel";
      } else {
        apiUrl = "user/attention";
      }
      final _ = await httpInstance.post(
        url: apiUrl,
        body: {
          'toUserId': toUserId,
        },
      );
      return true;
    } catch (e) {
      return false;
    }
  }

  Future<List<ArchiveModel>?> getArchiveRecord({
    required int page,
    required int pageSize,
  }) async {
    try {
      final resp = await httpInstance.get<ArchiveModel>(
        url: 'user/archive/queryUserRecords',
        queryMap: {
          'page': page,
          'pageSize': pageSize,
        },
        complete: ArchiveModel.fromJson,
      );
      return resp ?? [];
    } catch (e) {
      return null;
    }
  }
}
