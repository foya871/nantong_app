import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/activity_cell/activity_cell.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/env/environment_service.dart';
import 'package:nantong_app/model/community/original_publish_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';

import 'my_publish_page_controller.dart';
import 'publish_item_view.dart';

/// 我的发布
class MyPublishPage extends GetView<MyPublishPageController> {
  const MyPublishPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: controller.tabController,
        children: [
          _buildBodyView(3),
          _buildBodyView(4),
        ],
      ),
    );
  }

  _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: false,
      title: Row(
        children: [
          TabBar(
            controller: controller.tabController,
            tabs: controller.tabs,
            isScrollable: true,
            dividerHeight: 0,
            tabAlignment: TabAlignment.start,
            labelStyle: TextStyle(
              color: COLOR.color_B93FFF,
              fontSize: 14.w,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: TextStyle(
              color: COLOR.color_808080,
              fontSize: 14.w,
            ),
            indicator: EasyFixedIndicator(
              color: COLOR.color_B93FFF,
              width: 10.w,
              height: 3.w,
            ),
            indicatorPadding: EdgeInsets.only(bottom: 8.w),
            onTap: (index) {
              controller.tabIndex = index;
            },
          ),
          const Spacer(),
          Obx(() => TextView(
                text: "金币余额：${controller.userService.assets.gold}",
                color: COLOR.color_E77F36,
                fontSize: 14.w,
              )),
        ],
      ),
    );
  }

  _buildBodyView(int tabIndex) {
    return KeepAliveWrapper(
      child: EasyRefresh(
        controller: controller.refreshController,
        refreshOnStart: true,
        onRefresh: () => controller.onRefresh(),
        onLoad: () => controller.onLoad(),
        child: PagedListView<int, OriginalPublishModel>(
          padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
          addAutomaticKeepAlives: true,
          pagingController: tabIndex == 3
              ? controller.pendingPagingControllers
              : controller.successPagingControllers,
          builderDelegate: PagedChildBuilderDelegate<OriginalPublishModel>(
            firstPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            newPageProgressIndicatorBuilder: (context) =>
                const SizedBox.shrink(),
            noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => PublishItemView(
              type: tabIndex,
              images: item.images ?? [],
              title: item.title ?? "",
              belongsLogo: item.belongsLogo ?? "",
              orderNo: item.tradeNo ?? "",
              orderEndAt: item.buyAt.toString().isNotEmpty
                  ? item.buyAt.toString().substring(0, 19).replaceAll("T", " ")
                  : "",
              price: item.price ?? 0,
              orderStatus: item.status ?? 0,
              isOrigin: item.isOrigin ?? false,
              onOffShelf: () {
                controller.offShelfOriginal(productId: item.productId ?? 0);
              },
              onContact: () {
                Get.toChat(
                    userId: item.buyerId ?? 0,
                    userNickName: item.buyerNickName ?? "");
              },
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
    );
  }
}
