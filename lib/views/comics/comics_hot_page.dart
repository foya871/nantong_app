/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-24 20:19:03
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-18 16:47:46
 * @FilePath: /mitao_app/lib/src/views/comics/comics_type1.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';

import '../../components/ad_banner/ad_banner.dart';
import '../../components/no_more/no_data.dart';
import '../../components/no_more/no_more.dart';
import '../../components/scroll_to_top_list.dart';
import '../../model/comics/comics_station.dart';
import '../../utils/enum.dart';
import 'comics_hot_page_controller.dart';
import 'comics_station_cell.dart';

class ComicsHotPage extends StatelessWidget {
  const ComicsHotPage({super.key});

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: GetBuilder(
        init: ComicsHotPageController(),
        builder: (controller) {
          return EasyRefresh(
            onRefresh: () async {
              controller.pagingController.refresh();
            },
            controller: controller.refreshController,
            child: ScrollToTopList(
              scrollController: controller.scrollController,
              showBackToTop: true,
              child: CustomScrollView(
                controller: controller.scrollController,
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.only(
                          left: 14.w, right: 14.w, top: 6.w, bottom: 14.w),
                      child: const AdBanner(
                        adress: AdPlaceNameEnum.INDEXBANNER,
                      ),
                    ),
                  ),
                  PagedSliverList(
                      pagingController: controller.pagingController,
                      builderDelegate:
                          PagedChildBuilderDelegate<ComicsStationModel>(
                              noMoreItemsIndicatorBuilder: (_) {
                        return const NoMore();
                      }, noItemsFoundIndicatorBuilder: (_) {
                        return const NoData();
                      }, itemBuilder: (context, value, index) {
                        return ComicsStationCell(
                          station: value,
                        );
                      }))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
