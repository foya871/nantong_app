import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_bottom_cell.dart';
import 'package:nantong_app/views/community/views/community_picture_cell.dart';
import 'package:nantong_app/views/community/views/community_tag_cell.dart';
import 'package:nantong_app/views/community/views/community_top_cell.dart';
import 'package:nantong_app/views/community/widget/expandable_text.dart';

class CommunityCell extends StatelessWidget {
  const CommunityCell({
    super.key,
    required this.data,
    this.keyWord,
  });

  final CommunityModel data;
  final String? keyWord;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        CommunityTopCell(data: data).marginOnly(left: 14.w, right: 14.w),
        if (data.topic != null && data.topic!.isNotEmpty)
          CommunityTagCell(data: data)
              .marginOnly(left: 14.w, top: 12.w, right: 14.w),
        RichText(
          text: TextSpan(
            children: <InlineSpan>[
              if (data.topDynamic == true)
                WidgetSpan(
                  child: Container(
                    width: 32.w,
                    height: 14.w,
                    alignment: Alignment.center,
                    child: Image.asset(
                      AppImagePath.community_top,
                      fit: BoxFit.fill,
                    ),
                  ).marginOnly(right: 5.w),
                  alignment: PlaceholderAlignment.middle,
                ),
              WidgetSpan(child: ExpandableText(text: data.title ?? '')),
            ],
          ),
        ).marginOnly(left: 14.w, top: 15.w, right: 14.w),
        CommunityPictureCell(data: data)
            .marginOnly(left: 14.w, top: 15.w, right: 14.w),
        CommunityBottomCell(data: data)
            .marginOnly(left: 30.w, top: 10.w, right: 30.w, bottom: 20.w),
        Divider(
          color: COLOR.color_181818,
          thickness: 3.w,
          height: 3.w,
        ).marginOnly(bottom: 20.w),
      ],
    ).onOpaqueTap(() {
      Get.toCommunityDetail(dynamicId: data.dynamicId ?? 0);
    });
  }
}
