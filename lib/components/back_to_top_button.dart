import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/extension.dart';

class BackToTopButton extends StatelessWidget {
  final VoidCallback onPressed;
  final bool show;

  const BackToTopButton({
    super.key,
    required this.onPressed,
    required this.show,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: show ? 1.0 : 0.0,
      duration: const Duration(milliseconds: 200),
      child: show
          ? ImageView(
              src: AppImagePath.scorll_to_top,
              width: 58.w,
              height: 58.w,
            ).onOpaqueTap(onPressed).paddingOnly(bottom: 20.w)
          : const SizedBox.shrink(),
    );
  }
}
