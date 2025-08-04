import 'package:flutter/material.dart';
import 'package:nantong_app/assets/styles.dart';

class VideoCollectionInfoCell extends StatelessWidget {
  final int videoNum;
  final bool isEnd;

  const VideoCollectionInfoCell({
    super.key,
    required this.videoNum,
    required this.isEnd,
  });

  @override
  Widget build(BuildContext context) {
    final text = isEnd ? '完结' : '更新中·$videoNum集';
    final textStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.xs,
    );
    return Text(text, style: textStyle);
  }
}
