import 'package:flutter/material.dart';

import '../../assets/styles.dart';
import '../../utils/utils.dart';

class VideoDurationCell extends StatelessWidget {
  final int? playTime;

  const VideoDurationCell({super.key, required this.playTime});
  @override
  Widget build(BuildContext context) {
    final text = Utils.secondsToTime(playTime);
    final textStyle = TextStyle(
      fontSize: Styles.fontSize.xs,
      color: Styles.color.whiteText,
    );
    return Text(text, style: textStyle);
  }
}
