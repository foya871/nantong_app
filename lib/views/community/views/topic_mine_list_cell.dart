import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';

// ignore: must_be_immutable
class TopicMineListCell extends StatefulWidget {
  TopicMineListCell({
    super.key,
    this.tap,
    required this.data,
  });

  ValueCallback<CommunityTopicModel>? tap;
  final CommunityTopicModel data;

  @override
  State createState() => _TopicMineListCellState();
}

class _TopicMineListCellState extends State<TopicMineListCell> {
  @override
  Widget build(BuildContext context) {
    String name = widget.data.name ?? '';
    if (name.length > 10) {
      name = '${name.substring(0, 10)}...';
    }
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        ImageView(
          src: widget.data.logo ?? '',
          width: 60.w,
          height: 60.w,
          borderRadius: BorderRadius.circular((6.w)),
        ),
        Expanded(
          child: Column(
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
                widget.data.introduction ?? '',
                style: TextStyle(
                  color: COLOR.color_A4A4B2,
                  fontSize: 10.w,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ).marginOnly(top: 5.w),
              Text(
                '${widget.data.participate ?? 0}成员',
                style: TextStyle(
                  color: COLOR.color_A4A4B2,
                  fontSize: 10.w,
                ),
              ),
            ],
          ).marginOnly(left: 5.w),
        ),
      ],
    ).onOpaqueTap(() {
      if (widget.tap != null) {
        widget.tap!.call(widget.data);
      } else {
        Get.toTopicDetail(id: widget.data.id ?? '');
      }
    });
  }
}
