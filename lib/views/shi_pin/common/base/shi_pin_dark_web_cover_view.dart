import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';

class ShiPinDarkWebCoverView extends StatelessWidget {
  const ShiPinDarkWebCoverView({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ImageView(
          src: AppImagePath.shi_pin_dark_web,
        ),
        Column(
          children: [
            100.w.verticalSpaceFromWidth,
            ImageView(
              src: AppImagePath.shi_pin_dark_web_title,
              width: 350.w,
            ),
            ImageView(
              src: AppImagePath.shi_pin_dark_web_subtitle_1,
              width: 350.w,
            ),
            ImageView(
              src: AppImagePath.shi_pin_dark_web_action,
              width: 289.w,
              height: 104.w,
            ).onOpaqueTap(() {
              Get.toVip();
            }),
            ImageView(
              src: AppImagePath.shi_pin_dark_web_subtitle_2,
              width: 350.w,
            ),
          ],
        ),
        Positioned(
          top: 0,
          child: ImageView(
            src: AppImagePath.shi_pin_dark_web_header,
            height: 295.w,
          ),
        ),
      ],
    );
  }
}
