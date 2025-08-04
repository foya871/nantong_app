import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class CommunityHotTopicCell extends StatefulWidget {
  const CommunityHotTopicCell({
    super.key,
    required this.data,
  });

  final CommunityTopicModel data;

  @override
  State createState() => _CommunityHotTopicCellState();
}

class _CommunityHotTopicCellState extends State<CommunityHotTopicCell> {
  Future subscribe(String id, bool isSubscribe) async {
    final result = await Api.topicSubscribe(
      id: id,
      isSubscribe: isSubscribe,
    );

    if (result) {
      bool participated = widget.data.participated!;
      setState(() {
        widget.data.participated = !participated;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String introduction = widget.data.introduction ?? '';
    if (introduction.length > 25) {
      introduction = '${introduction.substring(0, 20)}...';
    }
    return Row(
      children: <Widget>[
        Expanded(
          child: Row(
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
                      widget.data.name ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      introduction,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: COLOR.color_A4A4B2,
                        fontSize: 10.w,
                      ),
                    ).marginOnly(top: 5.w, right: 8.w),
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
          ),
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
    ).marginOnly(bottom: 12.w).onOpaqueTap(() {
      Get.toTopicDetail(id: widget.data.id ?? '');
    });
  }
}
