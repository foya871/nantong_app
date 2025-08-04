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
import 'package:nantong_app/components/app_bar/app_bar_view.dart';
import 'package:nantong_app/model/comics/comics_base.dart';
import 'package:nantong_app/views/comics/comics_list_cell.dart';

import '../../../components/no_more/no_data.dart';
import '../../../components/no_more/no_more.dart';
import 'comics_second_page_controller.dart';

class ComicsSecondPage extends GetView<ComicsSecondPageController> {
  const ComicsSecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        titleText: controller.stationName,
      ),
      body: EasyRefresh(
        onRefresh: () async {
          controller.pagingController.refresh();
        },
        controller: controller.refreshController,
        child: PagedListView.separated(
          pagingController: controller.pagingController,
          builderDelegate: PagedChildBuilderDelegate<ComicsBaseModel>(
            itemBuilder: (context, item, index) => Container(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.w),
              child: ComicsListCell(comics: item, showClassifyTag: true),
            ),
            noMoreItemsIndicatorBuilder: (context) {
              return const NoMore();
            },
            noItemsFoundIndicatorBuilder: (context) {
              return const NoData();
            },
          ),
          separatorBuilder: (context, index) => Divider(
            height: 0.w,
            color: Colors.transparent,
          ),
        ),
      ),
    );
  }
}
