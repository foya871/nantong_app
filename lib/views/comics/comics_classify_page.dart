import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/views/comics/comics_filter_dialog.dart';

import '../../../assets/styles.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/base_refresh/base_refresh_share_tab_widget.dart';
import '../../../components/grid_view/heighted_grid_view.dart';
import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import '../../model/comics/comics_base.dart';
import 'comics_classify_page_controller.dart';
import 'comics_grid_cell.dart';

class ComicsClassifyPage extends StatelessWidget {
  ComicsClassifyPage({super.key})
      : controller = Get.put(ComicsClassifyPageController());

  ComicsClassifyPageController controller;

  Widget _buildTabBar(List<String> tabs,
      {required TabController tabController}) {
    return SizedBox(
      height: 25.w,
      child: TabBar(
        controller: tabController,
        tabs: tabs.map((e) => Tab(text: e)).toList(),
        indicatorColor: COLOR.transparent,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          height: 25.w,
          widthExtra: 40.w,
          color: COLOR.color_B940FF,
          borderRadius: Styles.borderRadius.all(13.w),
        ),
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        padding: EdgeInsets.zero,
        labelPadding: EdgeInsets.symmetric(horizontal: 20.w),
        labelStyle: TextStyle(color: COLOR.white, fontSize: 12.w),
        unselectedLabelStyle: TextStyle(color: COLOR.white, fontSize: 12.w),
      ),
    );
  }

  Widget _buildMarkTabBar() => _buildTabBar(
        controller.markTabs.map((e) => e.title ?? "").toList(),
        tabController: controller.markTabController!,
      );

  Widget _buildTagsTitleTabBarRow(BuildContext context) {
    return SizedBox(
      height: 23.w,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Obx(() => ListView.builder(
                itemCount: controller.showTagList.length,
                controller: controller.horScrollCtr,
                scrollDirection: Axis.horizontal,
                itemBuilder: (context, index) {
                  var tag = controller.showTagList.value[index];
                  bool isSelect = controller.selectTags.contains(tag.tagId) ||
                      (controller.selectTags.isEmpty && index == 0);
                  return Container(
                    height: 23.w,
                    // key: controller.itemKeys[index],
                    alignment: Alignment.center,
                    padding:
                        EdgeInsets.symmetric(horizontal: isSelect ? 20.w : 6.w),
                    margin: EdgeInsets.only(right: 4.w),
                    decoration: BoxDecoration(
                        color:
                            isSelect ? COLOR.color_B940FF : Colors.transparent,
                        borderRadius: BorderRadius.circular(12.w)),
                    child: Text(
                      tag.title ?? "",
                      style: TextStyle(fontSize: 12.w, color: Colors.white),
                    ),
                  ).onTap(() {
                    showComicsFilterDialog(
                        context,
                        controller.showTagList.value,
                        controller.selectTags, (selectTagList, selectTagIds) {
                      if (selectTagIds.isEmpty) {
                        controller.showTagList.value = controller.orgTagTabs;
                      } else {
                        controller.showTagList.value = selectTagList;
                      }
                      controller.selectTags = selectTagIds;
                      controller.update();
                      controller.onTagsTabIndexChange(controller.selectTags);
                    });
                  });
                })),
          ),
          Image.asset(AppImagePath.filter, width: 42.w, height: 16.w).onTap(() {
            showComicsFilterDialog(
                context, controller.showTagList, controller.selectTags,
                (selectTagList, selectTagIds) {
              if (selectTagIds.isEmpty) {
                controller.showTagList.value = controller.orgTagTabs;
              } else {
                controller.showTagList.value = selectTagList;
              }
              controller.selectTags = selectTagIds;
              controller.update();
              controller.onTagsTabIndexChange(controller.selectTags);
            });
            // showFilterSheet(context, () {
            //   controller.filter();
            //   controller.horScrollCtr.animateTo(0,
            //       duration: const Duration(milliseconds: 300),
            //       curve: Curves.easeInOut);
            //   controller.onTagsTabIndexChange(controller.selectTags);
            // });
          }).marginOnly(left: 6.w),
        ],
      ),
    );
  }

  Widget _buildComicsClassifyTabBar() => _buildTabBar(
        controller.comicsClassifyTabs.map((e) => e.title ?? "").toList(),
        tabController: controller.comicsClassifyTabController!,
      );

  Widget _buildComicsTypeTabBar() => _buildTabBar(
        ComicsClassifyPageController.comicsTypeTabs
            .map((e) => e.item1)
            .toList(),
        tabController: controller.comicsTypeTabController,
      );

  Widget _buildComicsTimesTabBar() => _buildTabBar(
        ComicsClassifyPageController.comicsTimesTabs
            .map((e) => e.item1)
            .toList(),
        tabController: controller.comicsTimesTabController,
      );

  Widget _buildTarBarView() => BaseRefreshShareTabWidget.builder(
        controller,
        childBuilder: (context, physics) {
          return ScrollToTopList(
            scrollController: controller.scrollC,
            showBackToTop: true,
            child: CustomScrollView(
              controller: controller.scrollC,
              physics: physics,
              slivers: [
                Obx(
                  () {
                    final data = controller.getCurrentData<ComicsBaseModel>();
                    final dataInited = controller.currentDataInited;
                    // final isSmallLayout =
                    //     controller.layout.value == VideoLayout.small;
                    return HeightedGridView.sliver(
                      crossAxisCount: 3,
                      itemCount: data.length,
                      itemBuilder: (ctx, i) => ComicsCell(comics: data[i]),
                      rowSepratorBuilder: (ctx, i) => 10.verticalSpaceFromWidth,
                      noData: dataInited,
                    );
                  },
                )
              ],
            ),
          );
        },
      ).baseMarginHorizontal;

  Widget _buildBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        6.verticalSpaceFromWidth,
        _buildMarkTabBar().baseMarginHorizontal,
        14.verticalSpaceFromWidth,
        _buildTagsTitleTabBarRow(context).baseMarginHorizontal,
        14.verticalSpaceFromWidth,
        _buildComicsClassifyTabBar().baseMarginHorizontal,
        14.verticalSpaceFromWidth,
        _buildComicsTypeTabBar().baseMarginHorizontal,
        14.verticalSpaceFromWidth,
        _buildComicsTimesTabBar().baseMarginHorizontal,
        14.verticalSpaceFromWidth,
        Expanded(child: _buildTarBarView()),
      ],
    );
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        backgroundColor: COLOR.scaffoldBg,
        // appBar: _buildAppBar(),
        body: GetBuilder(
            init: controller,
            builder: (controller) {
              return controller.obx(
                (_) => _buildBody(context),
                onLoading: const BaseLoadingWidget(),
                onError: (_) => BaseErrorWidget(onTap: controller.initClassify),
              );
            }),
      );
}
