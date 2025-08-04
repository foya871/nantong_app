import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class CommunityTagCell extends StatelessWidget {
  const CommunityTagCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;

  double _getTextWidth(String text, TextStyle style) {
    TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    return textPainter.size.width;
  }

  @override
  Widget build(BuildContext context) {
    data.topic ??= [];
    return data.topic!.isNotEmpty
        ? Wrap(
            spacing: 20.w,
            runSpacing: 10.w,
            children: data.topic!.asMap().entries.map((e) {
              return Container(
                height: 24.w,
                width: _getTextWidth(
                        e.value.name ?? '', TextStyle(fontSize: 11.w)) +
                    32,
                decoration: BoxDecoration(
                  color: COLOR.transparent,
                  border: Border.all(
                    width: 1.w,
                    color: COLOR.color_2B2B2B,
                  ),
                ),
                child: Row(
                  children: <Widget>[
                    Image.asset(AppImagePath.community_tag,
                        width: 11.w, height: 11.w),
                    Text(
                      e.value.name ?? '',
                      style: TextStyle(
                        color: COLOR.color_959595,
                        fontSize: 11.w,
                      ),
                    ).marginOnly(left: 5.w),
                  ],
                ).marginOnly(left: 8.w),
              ).onOpaqueTap(() {
                Get.toTopicDetail(id: e.value.id ?? '');
              });
            }).toList(),
          )
        : const SizedBox.shrink();
  }
}
