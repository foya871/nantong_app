/*
 * @Author: wangdazhuang
 * @Date: 2024-08-26 16:25:58
 * @LastEditTime: 2025-06-12 17:40:10
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/main/views/main_page.dart
 */
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lazy_load_indexed_stack/lazy_load_indexed_stack.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/navigation_bar/easy_bottom_navigation_bar.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';
import 'package:nantong_app/views/find_fun/find_fun_view.dart';
import 'package:nantong_app/views/main/controllers/main_controller.dart';
import 'package:nantong_app/views/main/views/tabs/comics_tab.dart';
import 'package:nantong_app/views/main/views/tabs/community_tab.dart';
import 'package:nantong_app/views/main/views/tabs/shi_pin_tab.dart';
import 'package:nantong_app/views/message/main_message_page.dart';
import '../../../routes/routes.dart';
import '../../mine/mine_page.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  BottomNavigationBarItem _buildBarItem(
      {required String label,
      required String icon,
      required String activeIcon}) {
    return BottomNavigationBarItem(
      label: label,
      icon: Image.asset(icon, width: 26.w, height: 26.w),
      activeIcon: Image.asset(activeIcon, width: 26.w, height: 26.w),
    );
  }

  Widget _buildBottomTabbar() {
    return EasyBottomNavigationBar.common(
      currentIndex: controller.currentIndex.value,
      onTap: controller.changeMainTabIndex,
      items: [
        _buildBarItem(
          label: '漫画',
          icon: "assets/tabbar/t2.png",
          activeIcon: "assets/tabbar/t2_y.png",
        ),
        _buildBarItem(
          label: '视频',
          icon: "assets/tabbar/t3.png",
          activeIcon: "assets/tabbar/t3_y.png",
        ),
        _buildBarItem(
          label: 'G圈',
          icon: "assets/tabbar/t4.png",
          activeIcon: "assets/tabbar/t4_y.png",
        ),
        _buildBarItem(
          label: '找乐子',
          icon: "assets/tabbar/t7.png",
          activeIcon: "assets/tabbar/t7_y.png",
        ),
        _buildBarItem(
          label: '消息',
          icon: "assets/tabbar/t5.png",
          activeIcon: "assets/tabbar/t5_y.png",
        ),
        _buildBarItem(
          label: '我的',
          icon: "assets/tabbar/t6.png",
          activeIcon: "assets/tabbar/t6_y.png",
        ),
      ],
    );
  }

  MainController get controller => Get.find<MainController>();

  Widget _buildRightBottomAd() {
    return Obx(
      () {
        if (!controller.displayFixedAd.value) {
          return SizedBox(width: Get.width, height: Get.height);
        }
        final bottom = controller.currentIndex.value == 1 ? 100.w : 30.w;
        final ad = controller.fixedAd.value;
        return Positioned(
          right: 14.w,
          bottom: bottom,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.cancel, color: Colors.white, size: 20.w)
                  .onTap(() => controller.hideFixedAd()),
              5.verticalSpace,
              ImageView(
                src: ad.adImage ?? '',
                width: 80.w,
                height: 80.w,
              ).onTap(() => kAdjump(ad.adJump, ad.adId)),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDouYin() {
    return Obx(() {
      final isVideo = controller.currentIndex.value == 1;
      if (!isVideo) return SizedBox(width: Get.width, height: Get.height);
      return Image.asset(AppImagePath.shi_pin_douyin, width: 80.w, height: 80.w)
          .onTap(() => Get.toNamed(Routes.douYin));
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      bottom: kIsWeb ? true : false,
      child: Scaffold(
        floatingActionButton: _buildDouYin(),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        body: Stack(
          children: [
            Positioned.fill(
              child: Obx(
                () => LazyLoadIndexedStack(
                  index: controller.currentIndex.value,
                  preloadIndexes: const [0],
                  children: [
                    ComicsTab(),
                    const ShiPinTab(),
                    CommunityTab(),
                    FindFunPage(),
                    const MainMessagePage(),
                    const MinePage(),
                  ],
                ),
              ),
            ),
            _buildRightBottomAd(),
          ],
        ),
        bottomNavigationBar: Obx(
          () => kIsWeb
              ? Container(
                  color: Colors.black,
                  padding: const EdgeInsets.only(bottom: 20),
                  child: _buildBottomTabbar())
              : _buildBottomTabbar(),
        ),
      ),
    );
  }
}
