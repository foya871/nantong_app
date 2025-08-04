/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-09 09:23:30
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-17 18:47:28
 * @FilePath: /nantong_app/lib/src/views/search/result/search_comics_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/model/comics/comics_base.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/model/search/search_res_model.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/comics/comics_list_cell.dart';
import 'package:nantong_app/views/search/search_controller.dart';

import '../../../http/service/api_service.dart';
import 'search_top_guess_uesr/search_top_guess_uesr_view.dart';

class SearchComicsResult extends StatefulWidget {
  final int searchType;
  const SearchComicsResult({super.key, required this.searchType});

  @override
  State<SearchComicsResult> createState() => _SearchComicsResultState();
}

class _SearchComicsResultState extends State<SearchComicsResult> {
  final _pageSize = 30;

  final PagingController<int, ComicsBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  Future _initListData(int pageKey) async {
    final resp = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = resp.comicsListResList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(resp.comicsListResList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(resp.comicsListResList, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    ever(searchvc.keyWord, (v) {
      _pagingController.refresh();
    });
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return NestedScrollView(
      headerSliverBuilder: (context, innerBoxScrolled) {
        return [
          const SearchTopGuessUesrPage().sliver,
        ];
      },
      body: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView(
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<ComicsBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return ComicsListCell(
              comics: value,
              showLikeBtn: true,
            ).marginBottom(12.w);
          }),
        ),
      ),
    ).keepAlive;
  }
}
