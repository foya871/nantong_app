import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_hot_topic_cell.dart';
import 'package:nantong_app/views/community/views/community_mine_page.dart';

class CommunityHotTopicView extends StatefulWidget {
  const CommunityHotTopicView({
    super.key,
    this.isTopic = false,
    this.isHide = false,
  });

  final bool? isTopic;
  final bool? isHide;

  @override
  State createState() => _CommunityHotTopicViewState();
}

class _CommunityHotTopicViewState extends State<CommunityHotTopicView> {
  var topics = <CommunityTopicModel>[];

  @override
  void initState() {
    getTopicHotList();
    super.initState();
  }

  Future getTopicHotList() async {
    var result = await Api.getTopicHotList(
      page: 1,
      pageSize: 100,
    );

    if (result != null) {
      setState(() {
        if (result.length > 3) {
          final random = Random();
          result.shuffle(random);
          topics = result.take(3).toList();
        } else {
          topics = result;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(AppImagePath.community_topic_icon,
                        width: 22.w, height: 22.w)
                    .marginOnly(right: 5.w),
                Text(
                  '发现话题圈',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 16.w,
                  ),
                ),
              ],
            ),
            Row(
              children: <Widget>[
                Text(
                  '查看更多',
                  style: TextStyle(
                    color: COLOR.color_808080,
                    fontSize: 12.w,
                  ),
                ),
                Image.asset(AppImagePath.community_topic_arrow,
                        width: 13.w, height: 13.w)
                    .marginOnly(left: 5.w),
              ],
            ).onOpaqueTap(() {
              Get.toNamed(Routes.topicClassifyPage);
            }),
          ],
        ).marginOnly(left: 14.w, right: 14.w, bottom: 20.w),
        SizedBox(
          height: 216.w,
          child: ListView.builder(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: topics.length,
            itemBuilder: (context, index) => CommunityHotTopicCell(
              data: topics[index],
            ),
          ).marginOnly(left: 14.w, right: 14.w),
        ),
        Divider(
          color: COLOR.color_181818,
          thickness: 3.w,
          height: 3.w,
        ).marginOnly(top: 8.w, bottom: 20.w),
        if (widget.isHide != true)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Text(
                '话题圈帖子',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 16.w,
                ),
              ),
              Row(
                children: <Widget>[
                  Text(
                    '我的帖子',
                    style: TextStyle(
                      color: COLOR.color_808080,
                      fontSize: 12.w,
                    ),
                  ),
                  Image.asset(AppImagePath.community_topic_arrow,
                          width: 13.w, height: 13.w)
                      .marginOnly(left: 5.w),
                ],
              ).onOpaqueTap(() {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const CommunityMinePage()),
                );
              }),
            ],
          ).marginOnly(left: 14.w, right: 14.w, bottom: 15.w),
      ],
    );
  }
}
