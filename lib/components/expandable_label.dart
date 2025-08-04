import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/extension.dart';

class ExpandableLabel extends StatefulWidget {
  final String text;
  final TextStyle? textStyle;
  final TextStyle? expandTextStyle;
  final int maxLines;
  final String expandText;
  final String collapseText;
  final Color expandColor;
  final double maxWidth;

  const ExpandableLabel({
    super.key,
    required this.text,
    this.textStyle,
    this.expandTextStyle,
    this.maxLines = 2,
    this.expandText = '展开',
    this.collapseText = '收起',
    this.expandColor = const Color(0xffB93FFF),
    this.maxWidth = double.infinity,
  });

  @override
  State<ExpandableLabel> createState() => _ExpandableLabelState();
}

class _ExpandableLabelState extends State<ExpandableLabel> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) {
    final textStyle = widget.textStyle ??
        TextStyle(
          color: const Color(0xff999999),
          fontSize: 13.w,
          height: 1.5,
        );

    // 计算实际文本是否溢出
    final textSpan = TextSpan(
      text: widget.text,
      style: textStyle,
    );
    final textPainter = TextPainter(
      text: textSpan,
      maxLines: widget.maxLines,
      textDirection: TextDirection.ltr,
    )..layout(maxWidth: widget.maxWidth);

    // 检查第二行末尾的位置
    final lineMetrics = textPainter.computeLineMetrics();
    final isTextOverflowing = lineMetrics.length > widget.maxLines ||
        (lineMetrics.length == widget.maxLines &&
            lineMetrics.last.width > widget.maxWidth * 0.9);

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Text(
            widget.text,
            style: textStyle,
            maxLines: _isExpanded ? null : widget.maxLines,
            overflow:
                _isExpanded ? TextOverflow.visible : TextOverflow.ellipsis,
          ),
        ),
        if (isTextOverflowing && !_isExpanded)
          Text(
            widget.expandText,
            style: widget.expandTextStyle ??
                TextStyle(
                  color: widget.expandColor,
                  fontSize: 13.w,
                ),
          ),
        if (isTextOverflowing && _isExpanded)
          Text(
            widget.collapseText,
            style: widget.expandTextStyle ??
                TextStyle(
                  color: widget.expandColor,
                  fontSize: 13.w,
                ),
          ),
      ],
    ).onTap(() {
      setState(() {
        _isExpanded = !_isExpanded;
      });
    });
  }
}
