import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/color.dart';

class ExpandableText extends StatefulWidget {
  const ExpandableText({
    super.key,
    required this.text,
    this.maxLines = 2,
    this.moreText = '...全文',
  });

  final String text;
  final int? maxLines;
  final String? moreText;

  @override
  State createState() => _ExpandableTextState();
}

class _ExpandableTextState extends State<ExpandableText> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        LayoutBuilder(
          builder: (context, constraints) {
            final availableWidth = constraints.maxWidth;

            // 创建 TextPainter 用于测量文本
            final textPainter = TextPainter(
              text: TextSpan(
                text: widget.text,
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 14.w,
                  height: 1.5,
                ),
              ),
              maxLines: widget.maxLines,
              textDirection: TextDirection.ltr,
            );
            textPainter.layout(maxWidth: availableWidth);

            final isOverflowing = textPainter.didExceedMaxLines;

            return RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: isExpanded
                        ? widget.text
                        : _getShortenedText(availableWidth),
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 14.w,
                      height: 1.5,
                    ),
                  ),
                  if (!isExpanded && isOverflowing)
                    TextSpan(
                      text: widget.moreText,
                      style: TextStyle(
                        color: COLOR.color_959595,
                        fontSize: 14.w,
                        height: 1.5,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          setState(() {
                            isExpanded = true;
                          });
                        },
                    ),
                ],
              ),
            );
          },
        ),
      ],
    );
  }

  String _getShortenedText(double maxWidth) {
    final textStyle = TextStyle(
      color: COLOR.white,
      fontSize: 14.w,
      height: 1.5,
    );

    // 创建 TextPainter 用于动态计算
    final textPainter = TextPainter(
      textDirection: TextDirection.ltr,
      maxLines: widget.maxLines,
    );

    String truncatedText = widget.text;
    String finalText = '';
    int endIndex = truncatedText.length;

    var text = widget.moreText ?? '';
    while (endIndex > 0) {
      // 截断文本
      finalText = truncatedText.substring(0, endIndex) + text;

      // 设置带有“...More”的文本
      textPainter.text = TextSpan(text: finalText, style: textStyle);
      textPainter.layout(maxWidth: maxWidth);

      // 如果文本没有超出两行，结束循环
      if (!textPainter.didExceedMaxLines) {
        break;
      }

      // 动态减少字符数
      endIndex--;
    }

    return truncatedText.substring(0, endIndex);
  }
}
