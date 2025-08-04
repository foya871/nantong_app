import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/community_main_page_controller.dart';
import 'package:nantong_app/views/community/views/community_attention_page.dart';
import 'package:nantong_app/views/community/views/community_page.dart';
import 'package:nantong_app/views/community/views/community_tab_page01.dart';
import 'package:nantong_app/views/community/views/community_tab_page02.dart';
import 'package:nantong_app/views/community/views/community_tab_page03.dart';
import 'package:nantong_app/views/community/views/portray_page.dart';

class CommunityTab extends StatelessWidget {
  CommunityTab({super.key});

  final controller = Get.put(CommunityMainPageController());

  Widget _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: COLOR.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      title: _buildTabBar(),
      titleSpacing: 0,
    );
  }

  Widget _buildTabBar() {
    final tabs = controller.tabs
        .map((e) => Tab(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Container(
                    alignment: Alignment.center,
                    width:
                        _getTextWidth(e.name ?? '', TextStyle(fontSize: 22.w)),
                    child: Text(e.name ?? '')),
              ),
            ))
        .toList();
    const selectedColor = COLOR.white;
    const unselectedColor = COLOR.color_666666;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 22.w,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 16.w,
    );
    return TabBar(
      tabAlignment: TabAlignment.start,
      indicator: const BoxDecoration(
        color: Colors.transparent,
      ),
      labelStyle: selectedStyle,
      unselectedLabelStyle: unselectedStyle,
      isScrollable: true,
      dividerHeight: 0,
      labelPadding: EdgeInsets.only(right: 15.w),
      tabs: tabs,
    ).marginOnly(left: 14.w, right: 14.w);
  }

  Widget _buildTabBarView() {
    return TabBarView(
      children: controller.tabs.map(
        (v) {
          return initTemplate(
            v.type ?? 0,
            v.classifyId ?? 0,
            v.checkFilesNum ?? '',
            v.gameNum ?? '',
          );
        },
      ).toList(),
    );
  }

  //类型 1-日签，2-阅读，3-插画，4-休闲，5-关注 6-电台
  Widget initTemplate(
      int type, int classifyId, String checkFilesNum, String gameNum) {
    //月份
    if (type == 0) {
      return const CommunityTabPage01();
    }
    //日签
    if (type == 1) {
      return CommunityTabPage02(
        classifyId: classifyId,
      );
    }
    //阅读
    if (type == 2) {
      return CommunityTabPage03(
        classifyId: classifyId,
      );
    }
    //插画
    if (type == 3) {
      return const PortrayPage();
    }
    //休闲
    if (type == 4) {
      return CommunityPage(
        classifyId: classifyId,
        checkFilesNum: checkFilesNum,
        gameNum: gameNum,
      );
    }
    //关注
    if (type == 5) {
      return CommunityAttentionPage(
        classifyId: classifyId,
      );
    }
    //电台
    if (type == 6) {
      return CommunityTabPage03(
        classifyId: classifyId,
      );
    }
    return const SizedBox.shrink();
  }

  double _getTextWidth(String text, TextStyle style) {
    TextPainter textPainter = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
    );
    textPainter.layout();
    return textPainter.size.width;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Obx(() {
        if (controller.tabs.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        return DefaultTabController(
          length: controller.tabs.length,
          child: Column(
            children: <Widget>[
              _buildAppBar(),
              Expanded(child: _buildTabBarView()),
            ],
          ),
        );
      }),
    );
  }
}
