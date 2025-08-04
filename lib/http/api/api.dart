import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/pay/model/pay_link_model.dart';
import 'package:nantong_app/components/pay/model/recharge_request_model.dart';
import 'package:nantong_app/components/pay/model/vip_gold_type_model.dart';
import 'package:nantong_app/model/activity/activity_detail_model.dart';
import 'package:nantong_app/model/activity/activity_user_model.dart';
import 'package:nantong_app/model/activity/super_activity_model.dart';
import 'package:nantong_app/model/blogger_base_model.dart';
import 'package:nantong_app/model/attention/attenion_models.dart';
import 'package:nantong_app/model/blogger/blogger_fans_group.dart';
import 'package:nantong_app/model/blogger/blogger_fans_model.dart';
import 'package:nantong_app/model/blogger/blogger_video_collection.dart';
import 'package:nantong_app/model/choice/choice_models.dart';
import 'package:nantong_app/model/classify/tag_list_model.dart';
import 'package:nantong_app/model/comics/comics_base.dart';
import 'package:nantong_app/model/comics/comics_rank_rec_model.dart';
import 'package:nantong_app/model/community/archive_model.dart';
import 'package:nantong_app/model/community/blogger_model.dart';
import 'package:nantong_app/model/community/community_classify_model.dart';
import 'package:nantong_app/model/community/community_date_model.dart';
import 'package:nantong_app/model/community/community_release_model.dart';
import 'package:nantong_app/model/community/game_collection_model.dart';
import 'package:nantong_app/model/community/original_publish_model.dart';
import 'package:nantong_app/model/community/original_purchase_model.dart';
import 'package:nantong_app/model/community/topic_classify_model.dart';
import 'package:nantong_app/model/community/video_label_model.dart';
import 'package:nantong_app/model/engagement/engagement_model.dart';
import 'package:nantong_app/model/engagement/engagement_station_model.dart';
import 'package:nantong_app/model/game/game_detail_model.dart';
import 'package:nantong_app/model/merchat/merchat_picture.dart';

import 'package:nantong_app/model/message/message_model.dart';
import 'package:nantong_app/model/message/private_message_detail_model.dart';
import 'package:nantong_app/model/message/private_message_model.dart';
import 'package:nantong_app/model/message/same_user_model.dart';
import 'package:nantong_app/model/message/service_message_model.dart';
import 'package:nantong_app/model/mine/fans_club_model.dart';
import 'package:nantong_app/model/mine/system_notice_model.dart';
import 'package:nantong_app/model/mine/user_portrait_model.dart';
import 'package:nantong_app/model/rankings/video_tag.dart';

import 'package:nantong_app/utils/logger.dart';
import 'package:nantong_app/zservices/storage_service.dart';

import '../../model/adult_game_collection_model/adult_game_collection_model.dart';
import '../../model/adult_game_model/game_list_info_model.dart';
import '../../model/advertisements/app_update.dart';
import '../../model/ai/ai_models.dart';
import '../../model/classify/class_tab_model.dart';
import '../../model/classify/classify_models.dart';
import '../../model/comics/comics_station.dart';
import '../../model/comment/comment_model.dart';
import '../../model/community/community_model.dart';
import '../../model/community/community_topic_model.dart';
import '../../model/content_model.dart';
import '../../model/deduct/deduct_models.dart';
import '../../model/episode/episode_models.dart';
import '../../model/mine/buy_dynamic.dart';
import '../../model/mine/group_members_model.dart';
import '../../model/mine/official_community_model.dart';
import '../../model/mine/profit_dynamic_item_model.dart';
import '../../model/mine/profit_total_model.dart';
import '../../model/mine/publications_posts_model.dart';
import '../../model/mine/record_model.dart';
import '../../model/mine/resource_model.dart';
import '../../model/mine/service_model.dart';
import '../../model/mine/share_link_model.dart';
import '../../model/mine/share_record_model.dart';
import '../../model/mine/spread_user_model.dart';
import '../../model/play/cdn_model.dart';
import '../../model/play/play_list_model.dart';
import '../../model/play/time_discount_model.dart';
import '../../model/play/video_detail_model.dart';
import '../../model/serial_model.dart';
import '../../model/station_model.dart';
import '../../model/tag/tags_model.dart';
import '../../model/video_actress_model.dart';
import '../../model/video_base_model.dart';
import '../../utils/consts.dart';
import '../../utils/enum.dart';
import '../service/api_code.dart';
import '../service/api_service.dart';
import '../service/base_repsponse_model.dart';

part 'api_activity.dart';

part 'api_ai.dart';

part 'api_choice.dart';

part 'api_classify.dart';

part 'api_collection.dart';

part 'api_community.dart';

part 'api_content.dart';

part 'api_deduct.dart';

part 'api_engagement.dart';

part 'api_episode.dart';

part 'api_info_promotion.dart';

part 'api_message.dart';

part 'api_mine.dart';

part 'api_short_player.dart';

part 'api_sys.dart';

part 'api_user.dart';

part 'api_video.dart';

part 'api_blogger.dart';

part 'api_original.dart';

class _Api {}

// ignore: non_constant_identifier_names
final Api = _Api();
