/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-24 10:51:11
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-25 11:58:29
 * @FilePath: /nantong_app/lib/routes/routes.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:get/get.dart';
import 'package:nantong_app/model/choice/choice_models.dart';
import 'package:nantong_app/model/station_model.dart';
import 'package:nantong_app/utils/enum.dart';

import '../model/video_base_model.dart';
import '../views/player/controllers/video_play_controller.dart';

abstract class Routes {
  Routes._();

  static const no_net_work = '/no_net_work';
  static const noSignal = '/no_signal';
  static const _mainPrefix = '/home';
  static const main = '$_mainPrefix/:tab';

  // arround_tab

  static const arround = '/arround';
  static const arroundDetail = '/arround/detail';
  static const arroundFans = '/arround/fans';
  static const arroundFansRule = '/arround/fans/rule';

  static const stationDetailSorting = '/station/detail/sorting';
  static const stationDetailRanking = '/station/detail/ranking';
  static const contentWh = '/content/wh';
  static const choiceDetail = '/choice/detail';
  static const bloggerCollectionDetail = '/bloggerCollectionDetail';

  static const videoBox = '/videobox';

  static const launch = '/launch';
  static const videoplay = '/videoplay';
  static const portrayPlay = '/portray/play';
  static const search = '/search';
  static const searchresult = '/searchresult';
  static const searchuserresult = '/searchuserresult';
  static const videotag = '/videotag';
  static const tagvideos = '/tagvideos';
  static const producer = '/producer';
  static const creatorlist = '/creatorlist';
  static const starlist = '/starlist';
  static const vip = '/vip';
  static const recharge = '/recharge';
  static const vipRecord = '/vipRecord';
  static const rechargeRecord = '/rechargeRecord';
  static const share = '/share'; //我的分享
  static const shareRecord = '/shareRecord';
  static const annews = '/annews';
  static const commonplayer = '/commonplayer';
  static const webview = '/webview';

  static const loginregist = '/loginregist';

  ///媒体查看器
  static const mediaviewer = '/mediaviewer';

  static const minebuy = '/mine/minebuy';
  static const download = '/download';
  static const addlitevideos = '/addlitevideos';
  static const choosetags = "/choosetags";
  static const addliteVideoRule = "/addliteVideoRule";

  ///mine
  static const accountcredentials = '/mine/accountcredentials';
  static const profitmain = "/profitmain";
  static const editusername = '/mine/editusername';
  static const edituserintroduction = '/mine/edituserintroduction';
  static const settingaccountpwd = '/mine/settingaccountpwd';
  static const edituserinfo = '/mine/edituserinfo';
  static const imageviewer = '/imageviewer';
  static const rechargehint = '/rechargehint';
  static const retrieveaccount = '/mine/retrieveaccount';
  static const scannercode = '/mine/scannercode';
  static const exchangevippage = '/mine/exchangevippage';
  static const invitecodepage = '/mine/invitecodepage';
  static const settingpage = '/mine/settingpage';
  static const my_publications = '/mine/my_publications';
  static const my_publications_local_drafts =
      '/mine/my_publications/local_drafts';
  static const favorite = '/mine/favorite';
  static const watch = '/mine/watch';
  static const buy = '/mine/buy';
  static const attention = '/mine/attention';
  static const service = '/mine/service';
  static const setpassword = '/mine/setpassword';
  static const openpasswordpage = '/mine/openpasswordpage';
  static const changedesktoppage = '/mine/changedesktoppage';
  static const groupbuymemberspage = '/mine/groupbuymemberspage';
  static const groupbuymemberssuccesspage = '/mine/groupbuymemberssuccesspage';

  static const bloggerPersonPage = '/mine/bloggerPersonPage';
  static const socialWorkerPage = '/mine/socialWorkerPage';
  static const gamePage = '/mine/gamePage';
  static const gameUnLockedPage = '/mine/gameUnLockedPage';

  static const mine_fans_followers = '/mine/fans_followers';
  static const mine_new_followers = '/mine/new_followers';
  static const minesystemavator = '/mine/systemavator';
  static const minesincomedynmaic = '/mine/minesincomedynmaic';
  static const minesincomevideo = '/mine/minesincomevideo';
  static const minesrelease = '/mine/minesrelease';
  static const mine_my_activity_detial_page =
      '/mine/mine_my_activity_detail_page';

  ///community
  static const topicClassifyPage = '/community/topicClassifyPage';
  static const topicDetail = '/community/topicDetail';
  static const bloggerDetail = '/blogger/bloggerDetail';
  static const postCommunity = '/community/post';
  static const communityDetail = '/community/communityDetail';
  static const communityDetailNew = '/community/communityDetailNew';
  static const radioDetail = '/community/radioDetail';
  static const infoPromotionDetail = '/community/infoPromotionDetail';
  static const unboxPage = '/community/unboxPage';

  ///原味
  static const original = '/community/original';
  static const originalMyOrders = '/community/original/myOrders';
  static const originalpublish = '/community/original/publish';

  ///engagement
  static const engagementDetail = '/engagement/engagementDetail';
  static const engagementStationMorePage =
      '/engagement/engagementStationMorePage';
  static const engagement_search = '/engagement/search';
  static const engagement_search_result = '/engagement/search/result';

  static const shortvideoplayer = '/shortvideoplayer';

  static const welfare = '/welfare';

  static const adultGameStrategy = '/adult/game/strategy';

  static const adultGameListByCollection = '/adult/game/list/by/collection';

  static const adultGameDetail = '/adult/game/detail';

  static const adultGameSearchResult = '/adult/game/search/result';

  static const audltGameSearchHot = '/audlt/game/search/hot';

  //comics
  static const bookshelf = '/bookshelf';
  static const comicsSecondPage = '/comicsSecondPage';

  ///message
  static const message_service = '/message_service';
  static const message_chat = '/message_chat';
  static const message_search = '/message_search';

  ///novel(小说)
  static const novel = '/novel';
  static const novel_search = '/novel/search';
  static const novel_search_result = '/novel/search/result';
  static const novel_tag = '/novel/tag';
  static const novel_details = '/novel/details';

  // 抖音
  static const douYin = '/douyin';
  static const rainbowHot = '/rainbowHot';

  // 播单详情
  static const playlistDetail = '/playlistDetail';

  ///活动
  static const activity = '/activity';
  static const activityMy = '/activity/my';
  static const activityDetail = '/activity/details';
  static const activityPlayer = '/activity/player';

  // 视频排行榜
  static const rankings = '/rankings';

  /// product
// static const productDetail = '/product/detail';

  /// resource
// static const resourceDetail = '/resource/detail';
}

// 带参页面，统一写到这里
extension ToNamedWithParamsGet on GetInterface {
  offHome([MainTabName tab = MainTabNameEnum.comics]) =>
      offNamed('${Routes._mainPrefix}/$tab');

  offComics([MainTabName tab = MainTabNameEnum.comics]) =>
      offNamedUntil('${Routes._mainPrefix}/$tab', (router) => false);

  toPlayVideo({required int videoId}) {
    if (Get.isRegistered<VideoPlayController>()) {
      final vc = Get.find<VideoPlayController>();
      vc.fetchVideoDetailByVideoId(videoId);
      until(
          (route) => (route.settings.name ?? '').startsWith(Routes.videoplay));
      return;
    }
    toNamed(
      Routes.videoplay,
      parameters: {
        'id': videoId.toString(),
      },
    );
  }

  toPortrayPlay({required int portrayPicId}) => toNamed(
        Routes.portrayPlay,
        parameters: {
          'portrayPicId': portrayPicId.toString(),
        },
      );

  toComonVideoPlay({required String url, double? asp}) =>
      toNamed(Routes.commonplayer,
          arguments: url,
          parameters: asp != null ? {'asp': asp.toString()} : null);

  toStationDetail(StationModel station) {
    if (station.detailStyle == StationDetailStyle.rank) {
      toNamed(
        Routes.stationDetailRanking,
        arguments: {'station': station},
      );
    } else if (station.detailStyle == StationDetailStyle.typeRank) {
      Get.toNamed(Routes.rankings);
    } else {
      toNamed(
        Routes.stationDetailSorting,
        arguments: {'station': station},
      );
    }
  }

  toChoiceDetail(
    VideoChoiceModel choice, {
    required int classifyId,
  }) =>
      toNamed(
        Routes.choiceDetail,
        arguments: {
          'choice': choice,
          'classifyId': classifyId,
        },
      );

  toBloggerCollectionDetail(int collectionId) =>
      toNamed(Routes.bloggerCollectionDetail,
          arguments: {'collectionId': collectionId});

  toImageViewer(List<String> images, {int? currentIndex}) => toNamed(
        Routes.imageviewer,
        arguments: images,
        parameters: currentIndex != null
            ? {
                "index": currentIndex.toString(),
              }
            : {},
      );

  toShortVideoPlay(List<VideoBaseModel> items, {required int idx}) => toNamed(
        Routes.shortvideoplayer,
        arguments: items,
        parameters: {"idx": '$idx'},
      );

  toMediaViewer({
    required List<String> images,
    String? playPath,
    String? extraInfo,
  }) =>
      toNamed(Routes.mediaviewer, arguments: {
        "images": images,
        "video": playPath
      }, parameters: {
        'extra': extraInfo ?? '',
      });

// toProductDetail({required int id}) => toNamed(
//       Routes.productDetail,
//       parameters: {'id': id.toString()},
//     );

// toResourceDetail({required int id}) => toNamed(
//       Routes.resourceDetail,
//       parameters: {'id': id.toString()},
//     );

  toTopicDetail({required String id}) => toNamed(
        Routes.topicDetail,
        parameters: {
          'id': id,
        },
      );

  toBloggerDetail({required int userId}) => toNamed(
        Routes.bloggerDetail,
        arguments: {
          'userId': userId,
        },
      );

  toCommunityDetail({required int dynamicId}) => toNamed(
        Routes.communityDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toUnboxPage() => toNamed(
        Routes.unboxPage,
      );

  toCommunityDetailNew({required int dynamicId}) => toNamed(
        Routes.communityDetailNew,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toRadioDetail({required int dynamicId}) => toNamed(
        Routes.radioDetail,
        parameters: {
          'dynamicId': '$dynamicId',
        },
      );

  toInfoPromotionDetail({required int infoId}) => toNamed(
        Routes.infoPromotionDetail,
        parameters: {
          'infoId': '$infoId',
        },
      );

  toEngagementDetail({required int meetUserId}) => toNamed(
        Routes.engagementDetail,
        parameters: {
          'meetUserId': '$meetUserId',
        },
      );

  toEngagementStationMore(
          {required int stationId, required String stationName}) =>
      toNamed(
        Routes.engagementStationMorePage,
        parameters: {
          'stationId': '$stationId',
          'stationName': stationName,
        },
      );

  toPostCommunity({required int type}) =>
      toNamed(Routes.postCommunity, parameters: {
        'type': '$type',
      });

  toGameDetail(int id) => toNamed(
        Routes.adultGameDetail,
        parameters: {
          "id": id.toString(),
        },
      );

  toAdultGameSearchResultByWord(String word) => toNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toAdultGameSearchResultByWordReplace(String word) => offNamed(
        Routes.adultGameSearchResult,
        parameters: {
          "word": word,
        },
      );

  toPlaylistDetail(int playlistId) =>
      toNamed(Routes.playlistDetail, arguments: {'playlistId': playlistId});

  ///前往聊天
  ///[userId] 聊天对象
  ///[userNickName] 聊天对象昵称
  ///[msgId] 消息id  用于搜索跳转
  toChat(
          {required int userId,
          required String userNickName,
          int messageId = -1}) =>
      toNamed(Routes.message_chat, arguments: {
        'userId': userId,
        'userNickName': userNickName,
        'messageId': messageId,
      });

  toShare({int tabIndex = 0}) =>
      toNamed(Routes.share, arguments: {'tabIndex': tabIndex});

  ///充值记录
  ///[type] 2:vip  3:金币
  toRechargeRecord({required int type}) =>
      toNamed(Routes.rechargeRecord, arguments: {'type': type});

  toActivityDetail(int activityId) =>
      toNamed(Routes.activityDetail, arguments: {'activityId': activityId});

  toIncomeDynamicDetail({int dynamicId = 0}) =>
      toNamed(Routes.minesincomedynmaic, arguments: {'dynamicId': dynamicId});

  toIncomeVideoDetail({int videoId = 0, int videoMark = 0}) =>
      toNamed(Routes.minesincomevideo, arguments: {
        'videoId': videoId,
        'videoMark': videoMark,
      });

  toComicsSecondPage({int stationId = 0, String stationName = ''}) =>
      toNamed(Routes.comicsSecondPage, arguments: {
        'stationId': stationId,
        'stationName': stationName,
      });

  ///去会员界面
  ///[tabInitIndex]0 会员  1 畅聊会员
  toVip({int tabInitIndex = 0}) =>
      toNamed(Routes.vip, arguments: {'tabInitIndex': tabInitIndex});
// toArroundDetail({
//   int userId = 0,
// }) =>
//     toNamed(Routes.arroundDetail, arguments: {
//       'id': userId,
//     });
}
