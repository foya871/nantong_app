import 'package:carousel_slider/carousel_slider.dart';
import 'package:collection/collection.dart';
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/views/comics/comics_details.dart';
import 'package:nantong_app/views/comics/comics_rank_page_controller.dart';

import '../../../assets/styles.dart';
import '../../../components/base_page/base_error_widget.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../utils/color.dart';
import '../../../utils/extension.dart';
import 'comics_list_cell.dart';

class ComicsRankPage extends StatelessWidget {
  ComicsRankPage({super.key})
      : controller = Get.put(ComicsRankPageController());
  final ComicsRankPageController controller;

  Widget _buildTabBar(List<String> tabs) {
    return Obx(() {
      return SizedBox(
        width: 90.w,
        child: Column(
          children: tabs
              .mapIndexed((index, value) => Stack(
                    children: [
                      Container(
                          width: 90.w,
                          height: 64.w,
                          color: index == controller.selectIndex.value
                              ? COLOR.color_292929
                              : COLOR.transparent,
                          padding: EdgeInsets.only(left: 2.w),
                          alignment: Alignment.center,
                          child: TextView(
                            text: value,
                            color: Colors.white,
                            fontSize: 16.sp,
                            fontWeight: index == controller.selectIndex.value
                                ? FontWeight.bold
                                : FontWeight.normal,
                          )),
                      Positioned(
                          right: 0,
                          child: ColoredBox(
                            color: index == controller.selectIndex.value
                                ? COLOR.color_B940FF
                                : COLOR.transparent,
                            child: SizedBox(
                              width: 2.w,
                              height: 64.w,
                            ),
                          ))
                    ],
                  ).onTap(() {
                    controller.changeTab(index);
                  }))
              .toList(),
        ),
      );
    });
  }

  Widget _buildRecList() {
    return Obx(() {
      if (controller.comicsRecList.isEmpty) {
        return const SizedBox.shrink();
      }

      return Container(
        decoration: BoxDecoration(borderRadius: Styles.borderRadius.m),
        margin: EdgeInsets.symmetric(horizontal: 14.w),
        clipBehavior: Clip.hardEdge,
        child: Stack(
          alignment: AlignmentDirectional.center,
          children: [
            CarouselSlider.builder(
              itemCount: controller.comicsRecList.length,
              itemBuilder: (context, index, pageViewIndex) {
                final item = controller.comicsRecList[index];
                return SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: GestureDetector(
                    onTap: () {
                      if (item.type == 2) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ComicsDetails(
                              comicsId: item.targetId ?? 0,
                            ),
                          ),
                        );
                      } else {
                        Get.toPlayVideo(videoId: item.targetId ?? 0);
                      }
                    },
                    child: ImageView(
                      src: item.img ?? '',
                      fit: BoxFit.cover,
                    ),
                  ),
                );
              },
              options: CarouselOptions(
                autoPlay: true,
                enlargeCenterPage: true,
                viewportFraction: 1,
                aspectRatio: (372 / 186),
                onPageChanged: (index, reason) {
                  controller.carouselCurrentIndex.value = index;
                },
              ),
            ),
            Positioned(
              bottom: 10.w,
              right: 8.w,
              child: Obx(() => Container(
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.comicsRecList.length,
                        (index) => Container(
                          margin: EdgeInsets.only(right: 4.w),
                          decoration: BoxDecoration(
                            color:
                                controller.carouselCurrentIndex.value == index
                                    ? COLOR.hexColor('#9C78F2')
                                    : const Color.fromRGBO(255, 255, 255, 0.2),
                          ),
                          width: 20.w,
                          height: 2.w,
                        ),
                      ),
                    ),
                  )),
            ),
          ],
        ),
      );
    });
  }

  Widget _buildBody(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.verticalSpaceFromWidth,
        _buildRecList(),
        13.verticalSpaceFromWidth,
        Expanded(
            child: Row(
          children: [
            _buildTabBar(
                ComicsRankPageController.rankTabs.map((e) => e.item1).toList()),
            24.horizontalSpace,
            Expanded(child: _buildList().marginRight(14.w))
          ],
        ))
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.scaffoldBg,
      // appBar: _buildAppBar(),
      body: controller.obx(
        (_) => _buildBody(context),
        onLoading: const BaseLoadingWidget(),
        onError: (_) => BaseErrorWidget(onTap: () => controller.initData(true)),
      ),
    );
  }

  Widget _buildList() {
    return EasyRefresh(
      onRefresh: () async {
        controller.initData(true);
      },
      onLoad: () => controller.initData(false),
      controller: controller.refreshController,
      child: ListView.separated(
          itemBuilder: (context, index) {
            return ComicsListCell(
              comics: controller.comics[index],
              showTopTag: true,
              index: index,
            );
          },
          separatorBuilder: (context, index) => SizedBox(height: 22.w),
          itemCount: controller.comics.length),
    );
  }
}
