import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class TopicListCell extends StatefulWidget {
  const TopicListCell({
    super.key,
    required this.data,
  });

  final CommunityTopicModel data;

  @override
  State createState() => _TopicListCellState();
}

class _TopicListCellState extends State<TopicListCell> {
  Future subscribe(String id, bool isSubscribe) async {
    final result = await Api.topicSubscribe(
      id: id,
      isSubscribe: isSubscribe,
    );

    if (result) {
      setState(() {
        widget.data.participated = !widget.data.participated!;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String name = widget.data.name ?? '';
    if (name.length > 10) {
      name = '${name.substring(0, 10)}...';
    }
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                ImageView(
                  src: widget.data.logo ?? '',
                  width: 50.w,
                  height: 50.w,
                  borderRadius: BorderRadius.circular((6.w)),
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      name,
                      // widget.data.name ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      '${widget.data.participate ?? 0}成员',
                      style: TextStyle(
                        color: COLOR.color_A4A4B2,
                        fontSize: 10.w,
                      ),
                    ).marginOnly(top: 7.w),
                  ],
                ).marginOnly(left: 8.w),
              ],
            ),
            Image.asset(
              widget.data.participated == true
                  ? AppImagePath.community_topic_join_in
                  : AppImagePath.community_topic_join_in_no,
              width: 64.w,
              height: 27.w,
            ).onOpaqueTap(() {
              subscribe(
                widget.data.id ?? '',
                widget.data.participated ?? false,
              );
            }),
          ],
        ),
        Text(
          widget.data.introduction ?? '',
          style: TextStyle(
            color: COLOR.color_A4A4B2,
            fontSize: 10.w,
          ),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ).marginOnly(left: 6.w, top: 15.w, right: 6.w),
      ],
    ).marginOnly(bottom: 25.w).onOpaqueTap(() {
      Get.toTopicDetail(id: widget.data.id ?? '');
    });
  }
}
