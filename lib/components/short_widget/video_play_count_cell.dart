import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/utils.dart';

class VideoPlayCountCell extends StatelessWidget {
  final int playCount;

  const VideoPlayCountCell({super.key, required this.playCount});

  @override
  Widget build(BuildContext context) {
    final text = Utils.numFmt(playCount);
    final textStyle = TextStyle(
      color: Styles.color.whiteText,
      fontSize: Styles.fontSize.xs,
    );
    return Row(
      children: [
        ImageView(
          src: AppImagePath.list_like,
          width: 10.w,
          height: 8.5.w,
        ),
        Text(text, style: textStyle)
      ],
    );
  }
}
