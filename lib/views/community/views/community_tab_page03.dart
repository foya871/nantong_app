import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_date_model.dart';
import 'package:nantong_app/model/community/filter_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_date_cell.dart';
import 'package:nantong_app/views/community/views/filter_cell.dart';

class CommunityTabPage03 extends StatefulWidget {
  const CommunityTabPage03({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  @override
  State createState() => _CommunityTabPage03State();
}

class _CommunityTabPage03State extends State<CommunityTabPage03> {
  final _pageSize = 20;
  final PagingController<int, CommunityDateModel> _pagingController =
      PagingController(firstPageKey: 1);

  var filters01 = <FilterModel>[];
  var filters02 = <FilterModel>[];
  var filterType01 = 0;
  var filterType02 = 1;

  final scrollController = ScrollController();

  @override
  void initState() {
    getFilters01();
    getFilters02();
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }

  Future getFilters01() async {
    filters01.add(FilterModel.add('全部', 0));
    filters01.add(FilterModel.add('未观看', 1));
    filters01.add(FilterModel.add('已观看', 2));
  }

  Future getFilters02() async {
    filters02.add(FilterModel.add('时间_新至旧', 1));
    filters02.add(FilterModel.add('时间_旧至新', 2));
    filters02.add(FilterModel.add('观看_多至少', 3));
    filters02.add(FilterModel.add('评论_多至少', 4));
  }

  Future notifyDataSetChanged01(int position) async {
    setState(() {
      filterType01 = filters01[position].type ?? 0;
    });
  }

  Future notifyDataSetChanged02(int position) async {
    setState(() {
      filterType02 = filters02[position].type ?? 1;
    });
  }

  Future initListData(int pageKey) async {
    var result = await Api.getDayDynamicList(
      classifyId: widget.classifyId,
      viewed: filterType01,
      sortType: filterType02,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  Future _showDialog() {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.fromLTRB(0, 110.w, 0, 550.w),
          backgroundColor: COLOR.transparent,
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: double.infinity,
              height: 141.w,
              color: COLOR.color_111,
              child: ListView.builder(
                itemCount: filters01.length,
                itemBuilder: (context, index) => FilterCell(
                  data: filters01[index],
                ).onOpaqueTap(() {
                  notifyDataSetChanged01(index);
                  Navigator.of(context).pop();
                  Future.sync(
                    () => _pagingController.refresh(),
                  );
                }),
              ).marginOnly(top: 8.w),
            ),
          ),
        );
      },
    );
  }

  Future _showDialog02() {
    return showDialog(
      context: context,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          insetPadding: EdgeInsets.fromLTRB(0, 110.w, 0, 500.w),
          backgroundColor: COLOR.transparent,
          child: Align(
            alignment: Alignment.topCenter,
            child: Container(
              width: double.infinity,
              height: 183.w,
              color: COLOR.color_111,
              child: ListView.builder(
                itemCount: filters02.length,
                itemBuilder: (context, index) => FilterCell(
                  data: filters02[index],
                ).onOpaqueTap(() {
                  notifyDataSetChanged02(index);
                  Navigator.of(context).pop();
                  Future.sync(
                    () => _pagingController.refresh(),
                  );
                }),
              ).marginOnly(top: 8.w),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Row(
              children: <Widget>[
                Image.asset(AppImagePath.community_filter,
                    width: 21.w, height: 19.w),
                Text(
                  filterType01 == 0
                      ? '全部'
                      : filterType01 == 1
                          ? '未观看'
                          : '已观看',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 8.w),
                Image.asset(AppImagePath.community_filter_down,
                        width: 13.w, height: 7.w)
                    .marginOnly(left: 8.w),
              ],
            ).onOpaqueTap(() {
              _showDialog();
            }),
            Row(
              children: <Widget>[
                Image.asset(AppImagePath.community_filter_date,
                    width: 21.w, height: 17.w),
                Text(
                  filterType02 == 1
                      ? '时间_新至旧'
                      : filterType02 == 2
                          ? '时间_旧至新'
                          : filterType02 == 3
                              ? '观看_多至少'
                              : '评论_多至少',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 12.w,
                  ),
                ).marginOnly(left: 8.w),
                Image.asset(AppImagePath.community_filter_down,
                        width: 13.w, height: 7.w)
                    .marginOnly(left: 8.w),
              ],
            ).onOpaqueTap(() {
              _showDialog02();
            }),
          ],
        ).marginOnly(left: 14.w, top: 20.w, right: 14.w, bottom: 20.w),
        Expanded(
          child: KeepAliveWrapper(
            child: RefreshIndicator(
              onRefresh: () => Future.sync(
                () => _pagingController.refresh(),
              ),
              child: ScrollToTopList(
                scrollController: scrollController,
                child: PagedListView<int, CommunityDateModel>(
                  scrollController: scrollController,
                  pagingController: _pagingController,
                  padding: EdgeInsets.only(top: 0.w),
                  addAutomaticKeepAlives: true,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityDateModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) =>
                        CommunityDateCell(data: item),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
