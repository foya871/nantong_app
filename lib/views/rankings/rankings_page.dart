import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:get/get_state_manager/src/simple/get_view.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/rankings/rankings_controller.dart';
import 'package:easy_refresh/easy_refresh.dart';

class RankingsPage extends GetView<RankingsController> {
  const RankingsPage({super.key});

  Widget _buildAppTabBar() {
    const indicatorColor = Color(0xfff0d94c);
    final fontSize = Styles.fontSize.m;
    final unselectedColor = Styles.color.whiteText;
    final selectedStyle = TextStyle(
      color: indicatorColor,
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: fontSize,
    );
    return SizedBox(
      height: 36.w,
      child: TabBar(
        controller: controller.tabController,
        tabAlignment: TabAlignment.start,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 0.w,
          height: 3.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 6.w),
        labelColor: indicatorColor,
        indicatorWeight: 1,
        labelPadding: EdgeInsets.only(right: 20.w),
        tabs: controller.tabs.map((v) => Tab(text: v)).toList(),
      ),
    );
  }

  Widget _buildTagList(int tabIndex) {
    return Obx(() {
      final tagList = controller.tagListStates[tabIndex]?.value.item2 ?? [];
      final selectedIndex = controller.selectedTagIndices[tabIndex]?.value ?? 0;

      if (tagList.isEmpty) {
        return const SizedBox();
      }

      return SizedBox(
        width: 90.w,
        child: ListView.builder(
          itemCount: tagList.length,
          itemBuilder: (context, index) {
            final tag = tagList[index];
            return Stack(
              children: [
                Container(
                    width: 90.w,
                    height: 64.w,
                    color: index == selectedIndex
                        ? COLOR.color_292929
                        : COLOR.transparent,
                    padding: EdgeInsets.only(left: 2.w),
                    alignment: Alignment.center,
                    child: TextView(
                      text: tag.tagsTitle ?? "",
                      color: Colors.white,
                      fontSize: 16.sp,
                      fontWeight: index == selectedIndex
                          ? FontWeight.bold
                          : FontWeight.normal,
                    )),
                Positioned(
                    right: 0,
                    child: ColoredBox(
                      color: index == selectedIndex
                          ? COLOR.color_B940FF
                          : COLOR.transparent,
                      child: SizedBox(
                        width: 2.w,
                        height: 64.w,
                      ),
                    ))
              ],
            ).onTap(() {
              controller.onTagSelected(index);
            });
          },
        ),
      );
    });
  }

  Widget _buildShadowRow(VideoBaseModel model) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: 0,
      child: Container(
        height: 24.w,
        padding: EdgeInsets.symmetric(horizontal: 6.w),
        width: double.infinity,
        clipBehavior: Clip.hardEdge,
        decoration: BoxDecoration(
          image: Styles.gradient.gradientImage,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(4.w),
            bottomRight: Radius.circular(4.w),
          ),
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: TextView(
            text: "${model.fakeWatchNum ?? 0}热度值",
            color: Colors.white,
            fontSize: 12.w,
          ),
        ),
      ),
    );
  }

  Widget _buildListItem(VideoBaseModel model, int index) {
    return Stack(
      children: [
        Column(
          children: [
            11.w.verticalSpaceFromWidth,
            Stack(
              children: [
                ImageView(
                  src: model.hCover,
                  width: 274.w,
                  height: 157.w,
                  fit: BoxFit.cover,
                  borderRadius: BorderRadius.circular(4.w),
                ),
                _buildShadowRow(model),
              ],
            ),
            10.w.verticalSpaceFromWidth,
            SizedBox(
              width: 274.w,
              child: TextView(
                text: model.title ?? "",
                color: Colors.white,
                fontSize: 14.w,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            )
          ],
        ),
        Positioned(
            top: 0,
            left: 0,
            child: Container(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 3.w),
              decoration: BoxDecoration(
                  color: COLOR.color_F52443,
                  borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(12.w),
                      topRight: Radius.circular(12.w),
                      bottomRight: Radius.circular(12.w))),
              child: TextView(
                text: "TOP${index + 1}",
                color: Colors.white,
                fontSize: 11.w,
                fontWeight: FontWeight.w500,
              ),
            ))
      ],
    ).onTap(() => Get.toPlayVideo(videoId: model.videoId ?? 0));
  }

  Widget _buildVideoList(int tabIndex) {
    return Obx(() {
      final state = controller.videoListStates[tabIndex]?.value;
      if (state == null) return const SizedBox();

      if (state.item3.isEmpty) {
        return const NoData();
      }

      return EasyRefresh(
        onRefresh: () async => controller.onRefresh(),
        onLoad: () async => controller.onLoadMore(),
        child: ListView.separated(
          itemBuilder: (context, index) {
            return _buildListItem(state.item3[index], index);
          },
          separatorBuilder: (context, index) {
            return 10.w.verticalSpaceFromWidth;
          },
          itemCount: state.item3.length,
        ),
      );
    });
  }

  Widget _buildTopTip() {
    return SizedBox(
      width: 90.w,
      height: 20.w,
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextView(
              text: "TOP10 标签",
              color: Colors.white,
              fontSize: 10.w,
              fontWeight: FontWeight.w500,
            ),
            Align(
              alignment: Alignment.topCenter,
              child: ImageView(
                src: AppImagePath.shi_pin_top,
                width: 6.w,
                height: 8.w,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDesc() {
    return TextView(
      text: "仅展示TOP100内作品、每日零点更新",
      color: COLOR.color_FEE041,
      fontSize: 10.w,
      fontWeight: FontWeight.w500,
    );
  }

  Widget _buildTabView() {
    return Column(
      children: [
        SizedBox(
          height: 15.w,
          child: Row(
            spacing: 20.w,
            children: [_buildTopTip(), _buildDesc()],
          ),
        ),
        15.w.verticalSpaceFromWidth,
        Expanded(
          child: PageView(
            controller: controller.pageController,
            onPageChanged: (index) {
              controller.tabController.animateTo(index);
              controller.onTabChanged(index);
            },
            children: List.generate(
              controller.tabs.length,
              (index) => Row(
                children: [
                  _buildTagList(index),
                  22.w.horizontalSpace,
                  Expanded(
                    child: _buildVideoList(index),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _buildAppTabBar(),
      ),
      body: _buildTabView(),
    );
  }
}
