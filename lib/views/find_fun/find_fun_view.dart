import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/find_fun/ad_navigation/ad_navigation_view.dart';
import 'package:nantong_app/views/find_fun/ai_web_view.dart';
import 'package:nantong_app/views/find_fun/game_type/game_type_view.dart';

import '../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../utils/color.dart';
import 'find_fun_controller.dart';

class FindFunPage extends StatelessWidget {
  FindFunPage({super.key});

  final FindFunController controller = Get.put(FindFunController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: TabBarView(
        controller: controller.tabController,
        children: [AdNavigationPage(), GameTypePage(), AiWebView().keepAlive],
      ),
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: COLOR.transparent,
      foregroundColor: COLOR.transparent,
      automaticallyImplyLeading: false,
      titleSpacing: 0,
      title: Row(
        children: [
          TabBar(
            tabs: controller.tabs,
            controller: controller.tabController,
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            labelPadding: EdgeInsets.only(left: 14.w),
            dividerHeight: 0,
            labelStyle: TextStyle(
                color: COLOR.color_B93FFF,
                fontSize: 14.w,
                fontWeight: FontWeight.w600),
            unselectedLabelStyle:
                TextStyle(color: COLOR.color_898A8E, fontSize: 14.w),
            indicatorPadding: EdgeInsets.only(bottom: 10.w),
            indicator: EasyFixedIndicator(
              width: 10.w,
              height: 3.w,
              borderRadius: BorderRadius.circular(1.5.w),
              color: COLOR.color_B93FFF,
            ),
            onTap: (index) {
              controller.currentIndex.value = index;
            },
          ),
          ImageView(src: AppImagePath.ai_tabtag, width: 47.w, height: 15.w)
              .marginOnly(left: 2.w, bottom: 15.w),
        ],
      ),
      actions: [
        // Obx(() {
        //   return controller.currentIndex.value == 2
        //       ? TextButton(
        //           onPressed: () {
        //             // Get.toNamed(Routes.aiRecord);
        //           },
        //           child: TextView(
        //             text: '生成记录',
        //             color: COLOR.white.withValues(alpha: 0.7),
        //           ))
        //       : const SizedBox();
        // }),
      ],
    );
  }
}
