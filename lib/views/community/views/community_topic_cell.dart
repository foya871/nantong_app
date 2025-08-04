import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/model/community/community_video_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/community/views/community_hot_topic_view.dart';
import 'package:nantong_app/views/community/views/community_mine_topic_view.dart';

class CommunityTopicCell extends StatelessWidget {
  CommunityTopicCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});
  late bool hasVideo = false;
  var topicName = '';
  var coverImg = '';

  void setData() {
    data.topic ??= [];
    data.coverImg ??= [];
    if (data.topic!.isNotEmpty) {
      topicName = data.topic![0].name ?? '';
    }
    if (data.coverImg!.isNotEmpty) {
      coverImg = data.coverImg![0] ?? '';
    }

    if (data.dynamicType == 2) {
      if (data.contents != null) {
        for (int i = 0; i < data.contents!.length; i++) {
          switch (data.contents![i].type) {
            case 2:
              videoBean = data.contents![i].video!;
              hasVideo = true;
              coverImg = videoBean.coverImg ?? '';
              break;
          }
        }
      }
    } else {
      data.coverImg ??= [];
      if (data.coverImg!.isNotEmpty) {
        coverImg = data.coverImg![0] ?? '';
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    setData();
    return data.dataType == 1
        ? const CommunityMineTopicView()
        : data.dataType == 2
            ? const CommunityHotTopicView()
            : Column(
                children: <Widget>[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: <Widget>[
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            RichText(
                              text: TextSpan(
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 12.w,
                                ),
                                children: <InlineSpan>[
                                  if (data.topDynamic == true)
                                    WidgetSpan(
                                      child: Image.asset(
                                        AppImagePath.community_top,
                                        width: 32.w,
                                        height: 14.w,
                                      ).marginOnly(right: 5.w),
                                    ),
                                  TextSpan(
                                    text: data.title,
                                  ),
                                ],
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Row(
                              children: <Widget>[
                                ImageView(
                                  src: data.logo ?? '',
                                  width: 20.w,
                                  height: 20.w,
                                  defaultPlace: AppImagePath.avatar,
                                  borderRadius: BorderRadius.circular((6.w)),
                                ),
                                Text(
                                  topicName,
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 9.w,
                                  ),
                                ).marginOnly(left: 5.w),
                                Text(
                                  Utils.dateAgo(data.checkAt ?? ''),
                                  style: TextStyle(
                                    color: COLOR.white,
                                    fontSize: 9.w,
                                  ),
                                ).marginOnly(left: 15.w),
                              ],
                            ).marginOnly(top: 5.w),
                          ],
                        ),
                      ),
                      if (coverImg.isNotEmpty)
                        Stack(
                          alignment: Alignment.center,
                          children: <Widget>[
                            ImageView(
                              src: coverImg,
                              width: 90.w,
                              height: 55.w,
                              borderRadius: BorderRadius.circular((6.w)),
                            ),
                            if (hasVideo)
                              Image.asset(
                                AppImagePath.community_video_play,
                                width: 25.w,
                                height: 25.w,
                              ),
                          ],
                        ),
                    ],
                  ),
                  Divider(
                    color: COLOR.color_292929,
                    thickness: 1.w,
                    height: 1.w,
                  ).marginOnly(top: 12.w, bottom: 12.w),
                ],
              ).marginOnly(left: 14.w, right: 14.w).onOpaqueTap(() {
                Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
              });
  }
}
