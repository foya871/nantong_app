import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/serial_model.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

class SerialBottomSheet extends StatelessWidget {
  final ValueCallback<int>? tap;
  final SerialModel model;

  const SerialBottomSheet({
    super.key,
    this.tap,
    required this.model,
  });

  void _dismiss() => Get.back();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 400.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15.w),
          topRight: Radius.circular(15.w),
        ),
        color: Colors.white,
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              14.horizontalSpace,
              TextView(
                text: '${model.videoNum}个视频',
                fontSize: 14.w,
                color: Colors.black,
              ),
              Image.asset(AppImagePath.close_btn, width: 14.w)
                  .onTap(() => _dismiss()),
            ],
          ).marginHorizontal(14.w).paddingTop(14.w),
          Row(
            children: [
              Image.asset(AppImagePath.collection_num, width: 20.w),
              5.horizontalSpace,
              TextView(
                text: '剧集',
                fontSize: 16.w,
                color: Colors.black,
              ),
            ],
          ).marginHorizontal(14.w).paddingTop(20.w),
          Row(
            children: [
              TextView(
                text: '${Utils.numFmtCh(model.fakeWatchTimes)}次播放',
                fontSize: 10.w,
                color: const Color(0xff666666),
              ),
              5.horizontalSpace,
              TextView(
                text: model.updateString,
                fontSize: 10.w,
                color: const Color(0xff666666),
              ),
              5.horizontalSpace,
              Image.asset(AppImagePath.icons_ic_arrow_right, height: 12.w,)
            ],
          ).marginHorizontal(14.w).paddingTop(20.w),
          25.verticalSpace,
          SizedBox(
            width: Get.width,
            child: Wrap(
              spacing: 6.w,
              runSpacing: 6.w,
              alignment: WrapAlignment.start,
              runAlignment: WrapAlignment.start,
              children: model.videos.mapIndexed((index, e) {
                final itemW = (Get.width - 14.w * 2 - 5 * 6.w) / 6.0;
                return Container(
                  width: itemW,
                  height: itemW,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(4.w),
                    color: const Color(0xffeeeeee),
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: Center(
                          child: TextView(
                            text: '${index + 1}',
                            color: Colors.black,
                            fontSize: 18.w,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      if ((e.price ?? 0) > 0)
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                            width: 25.w,
                            height: 12.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(6.w),
                                topRight: Radius.circular(6.w),
                              ),
                              color: const Color(0xfff52443),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(AppImagePath.gold_coin,
                                    width: 10.w),
                                1.horizontalSpace,
                                TextView(
                                  text: e.priceText,
                                  color: Colors.white,
                                  fontSize: 10.w,
                                )
                              ],
                            ),
                          ),
                        )
                    ],
                  ),
                ).onTap(() {
                  tap?.call(e.videoId ?? 0);
                  _dismiss();
                });
              }).toList(),
            ).baseMarginHorizontal,
          ),
        ],
      ),
    );
  }
}
