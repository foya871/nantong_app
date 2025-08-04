import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/utils.dart';

import '../../generate/app_image_path.dart';

class MessageItemView extends StatelessWidget {
  final String imagePath;
  final String title;
  final String content;
  final String? keywords; // 关键字
  final String dateTime;
  final int unReadCount;

  const MessageItemView({
    required this.imagePath,
    required this.title,
    required this.content,
    this.keywords,
    required this.dateTime,
    required this.unReadCount,
    super.key,
  });

  // 高亮显示关键词
  TextSpan _highlightText(String text, String? keywords) {
    if (keywords == null || keywords.isEmpty) {
      return TextSpan(
        text: text,
        style: TextStyle(color: COLOR.color_A4A4B2, fontSize: 10.w),
      );
    }

    List<TextSpan> spans = [];
    int startIndex = 0;

    // 查找并高亮关键词
    while (startIndex < text.length) {
      int keywordIndex = text.indexOf(keywords, startIndex);

      if (keywordIndex == -1) {
        // 如果没有找到关键词，剩余部分按常规样式显示
        spans.add(TextSpan(
          text: text.substring(startIndex),
          style: TextStyle(color: COLOR.color_A4A4B2, fontSize: 10.w),
        ));
        break;
      } else {
        // 找到关键词，分割成两部分
        if (keywordIndex > startIndex) {
          spans.add(TextSpan(
            text: text.substring(startIndex, keywordIndex),
            style: TextStyle(color: COLOR.color_A4A4B2, fontSize: 10.w),
          ));
        }
        spans.add(TextSpan(
          text: text.substring(keywordIndex, keywordIndex + keywords.length),
          style: TextStyle(color: COLOR.color_B93FFF, fontSize: 10.w), // 高亮颜色
        ));
        startIndex = keywordIndex + keywords.length;
      }
    }

    return TextSpan(children: spans);
  }

  @override
  Widget build(BuildContext context) {
    String date = Utils.formatTime(dateTime);
    return Container(
      height: 50.w,
      margin: EdgeInsets.only(bottom: 20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ImageView(
            src: imagePath,
            width: 50.w,
            height: 50.w,
            borderRadius: BorderRadius.circular(25.w),
            defaultPlace: AppImagePath.avatar,
          ),
          8.horizontalSpace,
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextView(
                  text: title,
                  color: COLOR.white,
                  fontSize: 14.w,
                ),
                RichText(
                  text: _highlightText(content, keywords),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          ),
          8.horizontalSpace,
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextView(
                text: date,
                color: COLOR.color_8D9198,
                fontSize: 10.w,
              ),
              unReadCount > 0
                  ? Badge.count(
                      backgroundColor: COLOR.color_DB3056,
                      count: unReadCount,
                      textStyle: TextStyle(
                        color: COLOR.white,
                        fontSize: 10.w,
                      ),
                    )
                  : const SizedBox.shrink(),
            ],
          )
        ],
      ),
    );
  }
}
