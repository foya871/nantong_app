/*
 * @Author: wangdazhuang
 * @Date: 2025-01-24 20:18:22
 * @LastEditTime: 2025-01-24 20:34:02
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/views/community/views/community_mine_topic_view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/no_more/no_data_candom.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_mine_topic_cell.dart';
import 'package:nantong_app/views/community/views/topic_mine_list_page.dart';

class CommunityMineTopicView extends StatefulWidget {
  const CommunityMineTopicView({super.key});

  @override
  State<StatefulWidget> createState() => _CommunityMineTopicViewState();
}

class _CommunityMineTopicViewState extends State<CommunityMineTopicView> {
  var topics = <CommunityTopicModel>[];

  @override
  void initState() {
    getDynamicList();
    super.initState();
  }

  Future getDynamicList() async {
    var result = await Api.getTopicSubscribeList(
      page: 1,
      pageSize: 100,
    );

    if (result != null) {
      setState(() {
        topics = result;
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
            Text(
              '我的话题圈',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
              ),
            ),
            Row(
              children: <Widget>[
                Text(
                  '全部',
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
                    builder: (context) => const TopicMineListPage()),
              );
            }),
          ],
        ).marginOnly(left: 14.w, right: 14.w, bottom: 20.w),
        topics.isNotEmpty
            ? SizedBox(
                height: 118.w,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: topics.length,
                  itemBuilder: (context, index) => CommunityMineTopicCell(
                    data: topics[index],
                  ),
                ).marginOnly(left: 14.w),
              )
            : const NoDataCandom(),
        Divider(
          color: COLOR.color_181818,
          thickness: 3.w,
          height: 3.w,
        ).marginOnly(top: 20.w, bottom: 20.w),
      ],
    );
  }
}
