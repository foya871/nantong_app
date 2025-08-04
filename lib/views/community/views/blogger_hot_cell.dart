import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/blogger_model.dart';
import 'package:nantong_app/utils/color.dart';

class BloggerHotCell extends StatelessWidget {
  const BloggerHotCell({super.key, required this.data});

  final BloggerModel data;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Stack(
          children: <Widget>[
            Image.asset(AppImagePath.community_blogger_shadow,
                width: 70.w, height: 70.w),
            Positioned(
              top: 4.5,
              left: 4.5,
              child: CircleImage.network(
                data.logo ?? '',
                size: 60.w,
              ),
            ),
          ],
        ),
        Text(
          data.nickName ?? '',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 12.w,
          ),
        ).marginOnly(top: 0.w),
      ],
    ).marginOnly(right: 20.w);
  }
}
