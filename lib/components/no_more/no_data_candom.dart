import 'package:flutter/widgets.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/color.dart';

class NoDataCandom extends StatelessWidget {
  const NoDataCandom({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Image.asset(AppImagePath.community_no_data, width: 35.w, height: 62.w),
        12.verticalSpaceFromWidth,
        Text(
          '受不了了，快掏出来填满我…',
          style: TextStyle(
            color: COLOR.color_999999,
            fontSize: 14.w,
          ),
        ),
      ],
    );
  }
}
