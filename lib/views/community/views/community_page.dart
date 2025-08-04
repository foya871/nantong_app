import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_list_page.dart';
import 'package:nantong_app/views/community/views/community_release_view.dart';

class CommunityPage extends StatefulWidget {
  const CommunityPage({
    super.key,
    required this.classifyId,
    required this.checkFilesNum,
    required this.gameNum,
  });

  final int classifyId;
  final String checkFilesNum;
  final String gameNum;

  @override
  State createState() => _CommunityPageState();
}

class _CommunityPageState extends State<CommunityPage>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  final List<String> selectedImages = [
    AppImagePath.community_tab_selected01,
    AppImagePath.community_tab_selected01,
  ];
  final List<String> unselectedImages = [
    AppImagePath.community_transparent,
    AppImagePath.community_transparent,
  ];
  late RxDouble tabAnimationValue = 0.0.obs;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 2, vsync: this);

    tabController.addListener(() {
      setState(() {
        tabAnimationValue.value = tabController.animation!.value;
      });
    });

    _preloadImages();
  }

  @override
  void dispose() {
    tabController.removeListener(() {});
    tabController.dispose();
    super.dispose();
  }

  void _preloadImages() {
    for (var image in selectedImages + unselectedImages) {
      precacheImage(AssetImage(image), Get.context!);
    }
  }

  _buildTabBar() {
    return SizedBox(
      height: 25.w,
      child: TabBar(
        controller: tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        dividerHeight: 0,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.only(right: 14.w),
        indicator: const BoxDecoration(),
        indicatorPadding: EdgeInsets.zero,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        tabs: List.generate(2, (index) {
          double animationValue = tabController.index.toDouble();
          double opacityValue =
              1.0 - (animationValue - index).abs().clamp(0.0, 1.0);
          return Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: 1.0 - opacityValue,
                child: Image.asset(
                  unselectedImages[index],
                  width: 65.w,
                  height: 25.w,
                ),
              ),
              Opacity(
                opacity: opacityValue,
                child: Image.asset(
                  selectedImages[index],
                  width: 65.w,
                  height: 25.w,
                ),
              ),
              SizedBox(
                width: 65.w,
                height: 25.w,
                child: Center(
                  child: Text(
                    index == 0 ? '最近更新' : '最多观看',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 12.w,
                    ),
                  ),
                ),
              ),
            ],
          );
        }),
      ),
    ).marginOnly(left: 14.w);
  }

  _buildTabBarView() {
    return TabBarView(
      controller: tabController,
      children: <Widget>[
        CommunityListPage(
          dataType: 1,
          classifyId: widget.classifyId,
          sortType: 1,
        ).marginOnly(top: 20.w),
        CommunityListPage(
          dataType: 5,
          classifyId: widget.classifyId,
          sortType: 3,
        ).marginOnly(top: 20.w),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var checkFilesNum = '0 人参与';
    if (widget.checkFilesNum.isNotEmpty) {
      checkFilesNum = widget.checkFilesNum ?? '';
    }
    var gameNum = '0 款';
    if (widget.gameNum.isNotEmpty) {
      gameNum = widget.gameNum ?? '';
    }
    return Stack(
      children: <Widget>[
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                Container(
                  width: 89.w,
                  height: 53.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.community_district01),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      checkFilesNum,
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 10.w,
                      ),
                    ).marginOnly(top: 25.w),
                  ),
                ).onOpaqueTap(() {
                  Get.toUnboxPage();
                }),
                Image.asset(
                  AppImagePath.community_district02,
                  width: 89.w,
                  height: 53.w,
                ).onOpaqueTap(() {
                  Get.toNamed(Routes.original);
                }),
                Container(
                  width: 89.w,
                  height: 53.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.community_district03),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      gameNum,
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 10.w,
                      ),
                    ).marginOnly(top: 25.w),
                  ),
                ).onOpaqueTap(() {
                  Get.toNamed(Routes.gamePage);
                }),
                Image.asset(
                  AppImagePath.community_district04,
                  width: 89.w,
                  height: 53.w,
                ).onOpaqueTap(() {
                  jump2Ai();
                }),
              ],
            ).marginOnly(left: 14.w, right: 14.w, bottom: 12.w),
            Divider(
              color: COLOR.color_181818,
              thickness: 3.w,
              height: 3.w,
            ).marginOnly(bottom: 15.w),
            _buildTabBar(),
            Expanded(
              child: _buildTabBarView(),
            ),
          ],
        ),
        const CommunityReleaseView(),
      ],
    );
  }
}
