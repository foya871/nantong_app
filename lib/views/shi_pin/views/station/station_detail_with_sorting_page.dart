import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../../../components/image_view.dart';
import '../../../../components/no_more/no_data.dart';
import '../../../../components/no_more/no_more.dart';
import '../../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../../model/video_base_model.dart';
import '../../../../utils/ad_utils.dart';
import '../../../../utils/color.dart';
import '../../../../utils/enum.dart';
import '../../common/base/shi_pin_sort_tab_bar.dart';
import '../../controllers/station/station_detail_with_sorting_page_controller.dart';

class StationDetailWithSortingPage extends StatelessWidget{
  const StationDetailWithSortingPage({super.key});


  PreferredSize _buildAppBar(StationDetailWithSortingPageController controller) {
    final statusBarHeight = ScreenUtil().statusBarHeight;
    final height = 60.0 + (statusBarHeight == 0 ? 30 : statusBarHeight);

    return PreferredSize(
      preferredSize: Size.fromHeight(height),
      child: AppBar(
        title: Text(controller.title, style: TextStyle(fontSize: 18.w)),
        backgroundColor: Colors.transparent,
        flexibleSpace: FlexibleSpaceBar(
          title: Text(
            controller.info,
            style: TextStyle(color: COLOR.color_FEE041, fontSize: 15.w),
          ),
          centerTitle: true,
          background: Stack(
            children: [
              ImageView(
                src: controller.coverImg,
                height: height + 56,
                width: 1.sw,
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
                  child: Container(
                    color: Colors.black.withOpacity(0.3),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTabView(int index, StationDetailWithSortingPageController controller, ) {
    return EasyRefresh(
      onRefresh: ()=>controller.pagingController.refresh(),
      child: Obx((){
        AdPlaceEnum place;
        VideoLayout layout = controller.layout.value;
        if (layout == VideoLayout.big) {
          place = AdPlaceNameEnum.VERTICAL_LIST_INSERT;
        } else {
          place = AdPlaceNameEnum.THREE_LIST_VERTICAL;
        }
        final interval = AdUtils.interval(place);
        return PagedGridView(
          scrollController: controller.scrollController,
          physics: const AlwaysScrollableScrollPhysics(),
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          padding: EdgeInsets.only(bottom: 8.w),
          pagingController: controller.pagingController,
          builderDelegate:
          PagedChildBuilderDelegate<VideoBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
                return const NoMore();
              }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {

            final model = AdUtils.modelByBuildIndex(
              index,
              models: controller.pagingController.itemList ?? [],
              interval: interval,
              place: place,
            );
            return layout == VideoLayout.small
                ? VideoBaseOrAdCell.small(
              model,
              isVideoSerial: false,
            )
                : VideoBaseOrAdCell.big(
              model,
              isVideoSerial: false,
            );
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            mainAxisSpacing: 10.w,
            crossAxisSpacing: 7.4.w,
            crossAxisCount: controller.layout.value == VideoLayout.big ? 1 : 2,
            childAspectRatio:
            controller.layout.value == VideoLayout.big ? 372 / 235 : 182 / 132,
          ),
        );
      }),
    );
  }

  Widget _buildTabViews(StationDetailWithSortingPageController controller) => TabBarView(
    controller: controller.tabController,
    physics: const NeverScrollableScrollPhysics(),
    children: controller.sortTabs
        .mapIndexed(
          (index, _) => _buildTabView(index, controller).keepAlive,
    )
        .toList(),
  );

  Widget _buildBody(StationDetailWithSortingPageController controller) {
    return Column(
      children: [
        8.verticalSpaceFromWidth,
        ShiPinSortTabBar(controller: controller, tabController: controller.tabController,),
        10.verticalSpaceFromWidth,
        Expanded(child: _buildTabViews(controller).baseMarginHorizontal),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => GetBuilder<StationDetailWithSortingPageController>(
      builder: (controller) {
    return DefaultTabController(
      length: controller.sortTabs.length,
      initialIndex: ShiPinSortTabBar.defaultIndex,
      child: Scaffold(
        appBar: _buildAppBar(controller),
        body: _buildBody(controller),
      ),
    );
  });
}
