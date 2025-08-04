import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/topic_classify_model.dart';
import 'package:nantong_app/utils/color.dart';

class TopicClassifyCell extends StatelessWidget {
  const TopicClassifyCell({super.key, required this.data});

  final TopicClassifyModel data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90.w,
      height: 64.w,
      decoration: data.isSelect == true
          ? const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(AppImagePath.community_topic_classify_bg),
                fit: BoxFit.cover,
              ),
            )
          : const BoxDecoration(
              color: COLOR.transparent,
            ),
      child: Center(
        child: Text(
          data.name ?? '',
          style: TextStyle(
            color: data.isSelect == true ? COLOR.white : COLOR.color_999999,
            fontSize: 16.w,
          ),
        ),
      ),
    );
  }
}
