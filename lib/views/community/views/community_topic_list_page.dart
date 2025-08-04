import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/logger.dart';
import 'package:nantong_app/views/community/views/topic_mine_list_cell.dart';

import '../../../http/api/api.dart';

class CommunityTopicListPage extends StatefulWidget {
  final List<String>? selectedTopicModels;

  const CommunityTopicListPage({super.key, this.selectedTopicModels});

  @override
  State createState() => _CommunityTopicListPageState();
}

class _CommunityTopicListPageState extends State<CommunityTopicListPage> {
  final _pageSize = 100;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  var checkedItems = <String>[].obs;

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
    super.initState();
  }

  Future initListData(int pageKey) async {
    final resp = await Api.getTopicList(
        page: pageKey, pageSize: _pageSize, noPage: true);
    if (resp != null) {
      final isLastPage = resp.length < _pageSize;
      if (isLastPage) {
        _pagingController.appendLastPage(resp);
      } else {
        final nextPageKey = pageKey + 1;
        _pagingController.appendPage(resp, nextPageKey as int?);
      }
    }
    widget.selectedTopicModels?.forEach((element) {
      checkedItems.add(element);
    });
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        '选择话题圈',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      titleSpacing: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: Column(
            children: <Widget>[
              Expanded(
                child: PagedListView<int, CommunityTopicModel>(
                  pagingController: _pagingController,
                  padding: EdgeInsets.only(top: 0.w),
                  addAutomaticKeepAlives: true,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityTopicModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) => Obx(() => AppBgView(
                          decoration: BoxDecoration(
                            border: Border.all(
                                color: checkedItems.contains(item.name)
                                    ? COLOR.color_B93FFF
                                    : COLOR.transparent),
                            borderRadius: BorderRadius.circular(8.w),
                          ),
                          margin: EdgeInsets.symmetric(
                              horizontal: 14.w, vertical: 10.w),
                          padding: EdgeInsets.symmetric(
                              horizontal: 10.w, vertical: 7.w),
                          child: TopicMineListCell(
                            data: item,
                            tap: (sItem) {
                              if (checkedItems.contains(sItem.name)) {
                                checkedItems.remove(sItem.name);
                              } else {
                                if (checkedItems.length < 3) {
                                  checkedItems.add(sItem.name ?? "");
                                }
                              }
                            },
                          ),
                        )),
                  ),
                ),
              ),
              Image.asset(
                AppImagePath.topic_choose_confirm,
                width: double.infinity,
                height: 41.w,
              )
                  .marginOnly(left: 20.w, bottom: 35.w, right: 20.w)
                  .onOpaqueTap(() {
                Navigator.pop(context, checkedItems);
              }),
            ],
          ),
        ),
      ),
    );
  }
}
