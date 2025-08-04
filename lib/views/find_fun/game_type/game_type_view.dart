import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/find_fun/game_type/game_type_list/game_type_list_view.dart';

import '../../../components/text_view.dart';
import '../../../utils/color.dart';
import 'game_type_controller.dart';

class GameTypePage extends StatelessWidget {
  const GameTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<GameTypeController>(
        init: GameTypeController(),
        builder: (controller) {
          return Container(
            child: controller.menuList.isEmpty
                ? const Center(child: NoData())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTabBar(controller),
                      Expanded(
                        child: TabBarView(
                            controller: controller.tabController,
                            children: controller.menuList.map((item) {
                              return GameTypeListPage(
                                      gameCollectionId: item.gameCollectionId)
                                  .keepAlive;
                            }).toList()),
                      )
                    ],
                  ),
          );
        });
  }

  Widget _buildTabBar(GameTypeController controller) {
    return SizedBox(
      height: 32.w,
      child: TabBar(
        controller: controller.tabController,
        tabs: controller.menuList
            .map((v) => Tab(
                  text: v.gameCollectionName,
                ))
            .toList(),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        // labelPadding: EdgeInsets.zero,
        labelStyle: TextStyle(
            fontSize: 15.w,
            fontWeight: FontWeight.w600,
            color: COLOR.color_B940FF),
        unselectedLabelStyle: TextStyle(
            fontSize: 15.w, fontWeight: FontWeight.w600, color: Colors.white60),
        indicator: const BoxDecoration(),
        /* EasyFixedIndicator(
            color: COLOR.color_1F7CFF, width: 18.w, height: 3.w),*/
        dividerHeight: 0,
      ),
    );
  }
}
