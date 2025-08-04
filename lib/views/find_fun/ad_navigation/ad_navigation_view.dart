/*
 * @Author: wdz
 * @Date: 2025-06-24 18:44:38
 * @LastEditTime: 2025-07-08 19:15:14
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/find_fun/ad_navigation/ad_navigation_view.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/ad_banner/ad_banner.dart';
import 'package:nantong_app/components/no_more/no_data_grid_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../../components/image_view.dart';
import '../../../model/partner_model/partner_model.dart';
import '../../../utils/ad_jump.dart';
import '../../../utils/color.dart';
import 'ad_navigation_controller.dart';

class AdNavigationPage extends StatelessWidget {
  AdNavigationPage({super.key});

  final AdNavigationController controller = Get.put(AdNavigationController());

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                SliverToBoxAdapter(
                  child: AdBanner.index(height: 170.w)
                      .marginOnly(bottom: 10.w, top: 14.w),
                ),
                SliverToBoxAdapter(
                  child: Obx(() {
                    final arr = controller.businessItems
                        .where((p0) => p0.type == 2)
                        .toList();
                    if (arr.isEmpty) return const SizedBox.shrink();
                    final link = arr.first.link ?? '';
                    return Container(
                      margin: EdgeInsets.only(bottom: 10.w),
                      height: 24.w,
                      decoration: BoxDecoration(
                        color: COLOR.color_B940FF.withValues(alpha: 0.36),
                        borderRadius: BorderRadius.circular(3.w),
                      ),
                      alignment: Alignment.center,
                      child: TextView(
                        text: '商务合作联系:$link',
                        color: Colors.white,
                        fontSize: 12.w,
                      ),
                    ).onTap(() => jumpExternalAddress(link, null));
                  }),
                ),
              ];
            },
            body: NoDataGridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 174 / 98,
                  mainAxisSpacing: 10.w,
                  crossAxisSpacing: 7.w,
                ),
                itemBuilder: (context, index) {
                  return _buildItem(controller.recommends[index]);
                },
                itemCount: controller.recommends.length))
        .marginHorizontal(10.w);
    // return Container(
    //   color: COLOR.black,
    //   padding: EdgeInsets.symmetric(horizontal: 10.w),
    //   child: Column(
    //     children: [
    //       const AdBanner(adress: AdPlaceNameEnum.INDEXBANNER),
    //       10.verticalSpace,
    //       Obx(() {
    //         final arr =
    //             controller.businessItems.where((p0) => p0.type == 2).toList();
    //         if (arr.isEmpty) return const SizedBox.shrink();
    //         final link = arr.first.link ?? '';
    //         return Container(
    //           height: 24.w,
    //           decoration: BoxDecoration(
    //             color: COLOR.color_B940FF.withValues(alpha: 0.36),
    //             borderRadius: BorderRadius.circular(3.w),
    //           ),
    //           alignment: Alignment.center,
    //           child: TextView(
    //             text: '商务合作联系:$link',
    //             color: Colors.white,
    //             fontSize: 12.w,
    //           ),
    //         ).onTap(() => jumpExternalAddress(link, null));
    //       }),
    //       14.verticalSpace,
    //       Obx(() {
    //         return Expanded(
    //           child: NoDataGridView.builder(
    //               gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
    //                 crossAxisCount: 2,
    //                 childAspectRatio: 174 / 98,
    //                 mainAxisSpacing: 10.w,
    //                 crossAxisSpacing: 7.w,
    //               ),
    //               itemBuilder: (context, index) {
    //                 return _buildItem(controller.recommends[index]);
    //               },
    //               itemCount: controller.recommends.length),
    //         );
    //       })
    //     ],
    //   ),
    // );
  }

  _buildItem(PartnerModel model) {
    return GestureDetector(
      onTap: () {
        jumpExternalAddress(model.link ?? "", null);
      },
      child: ImageView(
        src: model.icon ?? '',
        width: 174.w,
        height: 98.w,
        fit: BoxFit.fill,
        borderRadius: BorderRadius.circular(8.w),
      ),
      // child: Column(
      // mainAxisSize: MainAxisSize.min,
      // children: [
      //   ImageView(
      //     src: model.icon ?? '',
      //     width: 174.w,
      //     height: 98.w,
      //     borderRadius: BorderRadius.circular(8.w),
      //   ),
      // SizedBox(
      //   height: 6.w,
      // ),
      // Container(
      //   width: 78.w,
      //   height: 20.w,
      //   alignment: Alignment.center,
      //   child: TextView(
      //     text: model.name ?? '',
      //     color: COLOR.white,
      //     fontSize: 14.w,
      //     maxLines: 1,
      //     overflow: TextOverflow.ellipsis,
      //   ),
      // ),
      // ],
      // ),
    );
  }
}
