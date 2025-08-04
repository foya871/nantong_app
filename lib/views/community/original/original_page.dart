import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/env/environment_service.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/original_publish_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';

import 'order_item_view.dart';
import 'original_page_controller.dart';

///原味
class OriginalPage extends GetView<OriginalPageController> {
  const OriginalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "原味", color: COLOR.white),
      ),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        children: [
          10.verticalSpace,
          _buildOriginalOrderAndPublish(),
          30.verticalSpace,
          Expanded(
            child: EasyRefresh(
              controller: controller.refreshController,
              refreshOnStart: true,
              onRefresh: () => controller.onRefresh(),
              onLoad: () => controller.onLoad(),
              child: PagedListView<int, OriginalPublishModel>(
                padding: const EdgeInsets.only(
                  top: 10,
                ),
                addAutomaticKeepAlives: true,
                pagingController: controller.pagingControllers,
                builderDelegate:
                    PagedChildBuilderDelegate<OriginalPublishModel>(
                  firstPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  newPageProgressIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noMoreItemsIndicatorBuilder: (context) =>
                      const SizedBox.shrink(),
                  noItemsFoundIndicatorBuilder: (context) => const NoData(),
                  itemBuilder: (context, item, index) => OrderItemView(
                    images: item.images ?? [],
                    title: item.title ?? "",
                    belongsLogo: item.belongsLogo ?? "",
                    price: item.price ?? 0,
                    orderStatus: item.status ?? 0,
                    isOrigin: item.isOrigin ?? false,
                    id: item.id ?? '',
                    productId: item.productId ?? 0,
                    onBuy: () {},
                    onImageCall: () {
                      ///照片和视频查看器
                      final playPath = Environment.buildAuthPlayUrlString(
                          authKey: item.certVideo?.authKey ?? '',
                          videoUrl: item.certVideo?.url ?? '');
                      final images = item.images ?? [];
                      Get.toMediaViewer(
                          images: images,
                          playPath: item.certVideo == null ? '' : playPath,
                          extraInfo: item.title ?? '');
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  _buildOriginalOrderAndPublish() {
    return Row(
      children: [
        Expanded(
            flex: 1,
            child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.originalMyOrders);
              },
              child: ImageView(
                src: AppImagePath.original_my_order,
                height: 45.w,
                fit: BoxFit.fill,
              ),
            )),
        20.horizontalSpace,
        Expanded(
            flex: 1,
            child: GestureDetector(
              onTap: () {
                Get.toNamed(Routes.originalpublish);
              },
              child: ImageView(
                src: AppImagePath.original_start_pubilsh,
                height: 45.w,
                fit: BoxFit.fill,
              ),
            ))
      ],
    );
  }
}
