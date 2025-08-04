import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_mine_list_page.dart';

class CommunityMinePage extends StatefulWidget {
  const CommunityMinePage({super.key});

  @override
  State createState() => _CommunityMinePageState();
}

class _CommunityMinePageState extends State<CommunityMinePage>
    with SingleTickerProviderStateMixin {
  var selectedIndex = 0;
  late TabController tabController = TabController(length: 2, vsync: this);

  @override
  void initState() {
    super.initState();
    tabController.addListener(() {
      selectedIndex = tabController.index;
      setTabIndex(selectedIndex);
    });
  }

  @override
  void dispose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        '我的帖子',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      titleSpacing: 0,
    );
  }

  Widget _buildTabBar() {
    const selectedColor = COLOR.white;
    var unselectedColor = COLOR.white;
    return Container(
      width: 372.w,
      height: 30.w,
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage(AppImagePath.community_tab_bg),
          fit: BoxFit.fill,
        ),
      ),
      child: Row(
        children: <Widget>[
          Container(
            width: 186.w,
            height: 30.w,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(selectedIndex == 0
                    ? AppImagePath.community_tab_selected
                    : AppImagePath.community_transparent),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.center,
            child: Center(
              child: Text(
                '我发布的',
                style: TextStyle(
                  color: selectedIndex == 0 ? selectedColor : unselectedColor,
                  fontSize: 15.w,
                ),
              ),
            ),
          ).onOpaqueTap(() {
            setSelectedIndex(0);
          }),
          Container(
            width: 186.w,
            height: 30.w,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(selectedIndex == 1
                    ? AppImagePath.community_tab_selected
                    : AppImagePath.community_transparent),
                fit: BoxFit.fill,
              ),
            ),
            alignment: Alignment.center,
            child: Center(
              child: Text(
                '我回应的',
                style: TextStyle(
                  color: selectedIndex == 1 ? selectedColor : unselectedColor,
                  fontSize: 15.w,
                ),
              ),
            ),
          ).onOpaqueTap(() {
            setSelectedIndex(1);
          }),
        ],
      ),
    );
  }

  Widget _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: <Widget>[
        const CommunityMineListPage(
          dataType: 1,
        ).marginOnly(top: 20.w),
        const CommunityMineListPage(
          dataType: 2,
        ).marginOnly(top: 20.w),
      ],
    );
  }

  Future setSelectedIndex(int index) async {
    selectedIndex = index;
    setTabIndex(index);
  }

  void setTabIndex(int index) {
    setState(() {
      tabController.animateTo(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: <Widget>[
          _buildTabBar(),
          Expanded(
            child: _buildTabBarView(),
          ),
        ],
      ),
    );
  }
}
