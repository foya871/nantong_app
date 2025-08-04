import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bar/app_bar_view.dart';
import 'package:nantong_app/components/no_more/no_data_sliver_list.dart';

import '../../../components/base_refresh/base_refresh_simple_widget.dart';
import '../../../components/no_more/no_data_sliver_grid.dart';
import 'game_cell.dart';
import 'game_list_controller.dart';
import 'game_unlocked_list_controller.dart';

class GameUnlockedListPage extends GetView<GameUnlockedListController> {

  const GameUnlockedListPage({
    super.key,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(titleText: "我的解锁",),
      body: BaseRefreshSimpleWidget(
        controller,
        child: Obx(() {
          return CustomScrollView(
            slivers: [
              // SliverToBoxAdapter(
              //   child: Row(
              //     children: controller.tabs
              //         .mapIndexed((index, item) => _buildTop(item, index))
              //         .toList(),
              //   ).marginSymmetric(vertical: 12.w),
              // ),
              SliverPadding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                sliver: NoDataSliverList.separated(
                  noData: controller.dataInited,
                  // gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  //   crossAxisCount: 1,
                  //   crossAxisSpacing: 14.w,
                  //   childAspectRatio: 372 / 240, // 保持设计比例
                  // ),
                  separatorBuilder: (context, index) => 14.verticalSpaceFromWidth,
                  itemCount: controller.data.length,
                  itemBuilder: (BuildContext context, int index) {
                    var model = controller.data[index];
                    return GameCell(game: model);
                  },
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  // Widget _buildTop(GameRuleType item, int index) {
  //   return Obx(() {
  //     return TextView(
  //       fontSize: 14.w,
  //       text: item.title,
  //       fontWeight: FontWeight.w500,
  //       color:
  //           controller.currentTab.value == item ? COLOR.white : COLOR.white_60,
  //     ).marginOnly(left: 16.w).onOpaqueTap(() => controller.updateType(index));
  //   });
  // }
}
