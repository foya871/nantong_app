/*
 * @Author: wdz
 * @Date: 2025-05-26 14:57:33
 * @LastEditTime: 2025-06-11 19:56:06
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/components/announcement/open_screen_ads.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/extension.dart';
import '../../model/advertisements/ad_resp_model.dart';
import '../../utils/ad_jump.dart';
import '../image_view.dart';

class OpenScreenAds extends StatelessWidget {
  final List<AdvertisementInfos> models;
  final VoidCallback? dismiss;
  const OpenScreenAds({
    super.key,
    required this.models,
    this.dismiss,
  });

  @override
  Widget build(BuildContext context) {
    final gap = 8.w;
    final itemW = (330.w - gap * 3) / 4.0;
    return SizedBox(
      width: 330.w,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            constraints: BoxConstraints(maxHeight: 450.w),
            width: 330.w,
            child: SingleChildScrollView(
              child: Wrap(
                spacing: gap,
                runSpacing: gap,
                children: models.map((v) {
                  return SizedBox(
                    width: itemW,
                    child: Column(
                      children: [
                        ImageView(
                            width: itemW,
                            height: itemW,
                            src: v.adImage ?? '',
                            borderRadius: BorderRadius.circular(5.w)),
                        4.verticalSpaceFromWidth,
                        Text(
                          '${v.adName}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(color: Colors.white, fontSize: 13.w),
                        )
                      ],
                    ).onOpaqueTap(() {
                      kAdjump(v, v.adId ?? 0);
                    }),
                  );
                }).toList(),
              ),
            ),
          ),
          15.verticalSpaceFromWidth,
          Icon(size: 40.w, Icons.cancel, color: Colors.white).onTap(dismiss)
        ],
      ),
    );
  }
}
