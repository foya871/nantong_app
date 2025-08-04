import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

class CommunityMineTopicCell extends StatelessWidget {
  const CommunityMineTopicCell({
    super.key,
    required this.data,
  });

  final CommunityTopicModel data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ImageView(
          src: data.logo ?? '',
          width: 80.w,
          height: 80.w,
          borderRadius: BorderRadius.circular((6.w)),
        ),
        Text(
          data.name ?? '',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 11.w,
          ),
          maxLines: 1,
        ).marginOnly(top: 5.w),
        SizedBox(
          width: 80.w,
          child: Text(
            Utils.dateAgo(data.refreshAt ?? ''),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.color_A4A4B2,
              fontSize: 10.w,
            ),
          ),
        ),
      ],
    ).marginOnly(right: 8.w).onOpaqueTap(() {
      Get.toTopicDetail(id: data.id ?? '');
    });
  }
}
