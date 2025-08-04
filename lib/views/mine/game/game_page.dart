import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/extension.dart';
import '../../../components/keep_alive_wrapper.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../components/text_view.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';
import 'game_controller.dart';
import 'game_list_controller.dart';
import 'game_list_page.dart';

class GamePage extends GetView<GameController> {
  const GamePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: GetBuilder<GameController>(builder: (controller) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (controller.tabController != null) _buildTabBar(),
            if (controller.tabController != null)
              Expanded(
                child: TabBarView(
                  controller: controller.tabController,
                  children: controller.tabs.mapIndexed((index, item) {
                    return KeepAliveWrapper(
                      child: GameListPage(
                        index: index,
                        id: item.gameCollectionId ?? 0,
                      ),
                    );
                  }).toList(),
                ),
              ),
          ],
        );
      }),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      title: const Text('色色游戏'),
      titleTextStyle: TextStyle(
        fontSize: 18.w,
        color: COLOR.white,
        fontWeight: FontWeight.w500,
      ),
      iconTheme: const IconThemeData(color: COLOR.white),
      actions: [
        Container(
          width: 64.w,
          height: 30.w,
          margin: EdgeInsets.only(right: 14.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(color: COLOR.color_B940FF, borderRadius: BorderRadius.circular(30.r)),
          child: TextView(text: "我的解锁", color: Colors.white,fontSize: 13.w,),
        ).onTap((){
          Get.toNamed(Routes.gameUnLockedPage);
        })
      ],
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: controller.tabController,
      tabs: controller.tabs
          .map((v) => Tab(
                text: v.gameCollectionName,
              ))
          .toList(),
      isScrollable: true,
      tabAlignment: TabAlignment.start,
      // labelPadding: EdgeInsets.zero,
      labelStyle: TextStyle(
          fontSize: 15.w, fontWeight: FontWeight.w600, color: COLOR.color_B940FF),
      unselectedLabelStyle: TextStyle(
          fontSize: 15.w, fontWeight: FontWeight.w600, color: Colors.white60),
      indicator:  const BoxDecoration(),/* EasyFixedIndicator(
          color: COLOR.color_1F7CFF, width: 18.w, height: 3.w),*/
      dividerHeight: 0,
    );
  }
}
