/*
 * @Author: wdz
 * @Date: 2025-06-24 18:44:38
 * @LastEditTime: 2025-06-25 12:00:52
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/shi_pin/common/shi_pin_tab/shi_pin_tab_tv_drama_widget.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/views/shi_pin/common/base/shi_pin_utils.dart';

import '../../../../components/ad_banner/ad_banner.dart';
import '../../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../../components/grid_view/heighted_grid_view.dart';
import '../../../../utils/extension.dart';
import '../base/shi_pin_choice_cell.dart';
import '../base/shi_pin_sort_tab_bar.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_tv_drama_controller.dart';

class ShiPinTabTvDramaWidget extends ShiPinTabBaseWidget {
  const ShiPinTabTvDramaWidget({super.key, required super.controllerTag});

  Widget _buildSliverChoices(ShiPinTabTvDramaController _) {
    return Obx(
      () => HeightedGridView.sliver(
        crossAxisCount: 4,
        itemCount: _.choices.length,
        itemBuilder: (ctx, i) => ShiPinChoiceCell(
          _.choices[i],
          classifyId: _.classify.classifyId,
        ),
        rowMainAxisAlignment: MainAxisAlignment.start,
        columnSpacing: 8.w,
        rowSepratorBuilder: (context, index) {
          return SizedBox(height: 8.w);
        },
        noData: false,
      ),
    );
  }

  Widget _buildSliverVideos(ShiPinTabTvDramaController _) {
    return Obx(() {
      final video = _.getCurrentData<VideoBaseModel>();
      final dataInited = _.currentDataInited;
      return ShiPinUtils.buildSilverLayoutVideos(
        video,
        layout: _.layout.value,
        dataInited: dataInited,
        isVerticalLayout: true,
        isVideoSerial: true,
      );
    });
  }

  Widget _buildBody(ShiPinTabTvDramaController _) {
    return BaseRefreshShareTabWidget(
      _,
      child: ScrollToTopList(
        scrollController: _.scrollC,
        child: CustomScrollView(
          controller: _.scrollC,
          slivers: [
            const AdBanner.index().baseMarginHorizontal.sliver,
            14.verticalSpaceFromWidth.sliver,
            _buildSliverChoices(_).sliverPaddingHorizontal(14.w),
            14.verticalSpaceFromWidth.sliver,
            ShiPinSortTabBar(controller: _, tabController: _.tabContorller)
                .sliver,
            14.verticalSpaceFromWidth.sliver,
            _buildSliverVideos(_).sliverPaddingHorizontal(14.w),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabTvDramaController>(tag: controllerTag);
    return _buildBody(_);
  }
}
