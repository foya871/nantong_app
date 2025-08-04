import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';

class AdCardBanner extends StatelessWidget {
  const AdCardBanner({
    super.key,
    required this.address,
    this.height,
    this.margin,
    this.showIndicator,
    this.bottomMargin,
    this.selectedColor,
    this.normalColor,
    this.indicatorSize,
  });

  AdCardBanner.index({
    super.key,
    this.margin,
    this.bottomMargin,
    this.selectedColor,
    this.normalColor,
    this.indicatorSize,
  })  : address = AdPlaceNameEnum.INDEXBANNER,
        height = 180.w,
        showIndicator = true;

  final String address;
  final double? height;
  final EdgeInsets? margin;
  final bool? showIndicator;
  final double? indicatorSize;
  final double? bottomMargin;
  final Color? selectedColor;
  final Color? normalColor;

  @override
  Widget build(BuildContext context) {
    final ads = initSequenceAdvertisementInfo(address);
    ValueNotifier<int> idx = ValueNotifier(0);
    if (ads.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        Container(
          margin: margin,
          child: CarouselSlider.builder(
            itemCount: ads.length,
            itemBuilder: (context, index, pageViewIndex) {
              return SizedBox(
                width: 116.w,
                height: 177.w,
                child: ImageView(
                  src: ads[index].adImage ?? '',
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(4.w),
                )
                    .onOpaqueTap(() => kAdjump(ads[index], ads[index].adId)),
              );
            },
            options: CarouselOptions(
              autoPlay: true,
              height: 177.w,
              enlargeCenterPage: true,
              viewportFraction: 0.32,
              aspectRatio: (177 / 116),
              enlargeFactor: 0,
              onPageChanged: (index, reason) {
                idx.value = index;
              },
            ),
          ),
        ),
        if (showIndicator == true) 22.verticalSpaceFromWidth,
        // if (showIndicator == true)
        //   ValueListenableBuilder<int>(
        //     valueListenable: idx,
        //     builder: (BuildContext context, int value, Widget? _) {
        //       return Row(
        //         mainAxisAlignment: MainAxisAlignment.center,
        //         children: ads.mapIndexed((index, entry) {
        //           return Container(
        //             width: 8.w,
        //             height: 8.w,
        //             margin: EdgeInsets.symmetric(horizontal: 2.5.w),
        //             decoration: BoxDecoration(
        //               shape: BoxShape.circle,
        //               color: value == index
        //                   ? Colors.white
        //                   : Colors.white.withValues(alpha: 0.2),
        //             ),
        //           );
        //         }).toList(),
        //       );
        //     },
        //   ),
      ],
    );
  }
}
