import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/mine/mine_releases/mine_release_community_controller.dart';
import 'package:nantong_app/views/mine/mine_releases/mine_release_comunity_cell.dart';

import '../../../../components/no_more/no_data.dart';
import '../../../model/community/community_date_model.dart';

class MinesReleaseCommunityPage
    extends GetView<MineReleaseCommunityController> {
  final int status; //1-待审核 2-已发布 3-未通过

  const MinesReleaseCommunityPage({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    return EasyRefresh(
      refreshOnStart: true,
      controller: controller.refreshController,
      onRefresh: () {
        controller.onRefresh(status);
      },
      onLoad: () {
        controller.onLoad();
      },
      child: PagedListView<int, CommunityDateModel>(
        padding: EdgeInsets.only(top: 10, left: 14.w, right: 14.w),
        addAutomaticKeepAlives: true,
        pagingController: controller.pagingControllers,
        builderDelegate: PagedChildBuilderDelegate<CommunityDateModel>(
          firstPageProgressIndicatorBuilder: (context) =>
              const SizedBox.shrink(),
          newPageProgressIndicatorBuilder: (context) => const SizedBox.shrink(),
          noMoreItemsIndicatorBuilder: (context) => const SizedBox.shrink(),
          noItemsFoundIndicatorBuilder: (context) => const NoData(),
          itemBuilder: (context, item, index) => MineReleaseCommunityCell(
            model: item,
            status: status,
          ).onTap(() => controller.onclickItem(index, item)),
        ),
      ),
    );
  }
}
