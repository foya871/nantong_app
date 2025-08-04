/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-20 11:09:05
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-17 18:00:32
 * @FilePath: /nantong_app/lib/src/modules/search/search_video_result.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';

import 'package:nantong_app/components/short_widget/video_base_cell.dart';
import 'package:nantong_app/model/search/search_res_model.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';

import '../../../components/game_cell/game_cell.dart';
import '../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../http/service/api_service.dart';
import '../../../model/adult_game_model/game_list_info_model.dart';
import '../../../model/comics/comics_station.dart';
import '../../../utils/logger.dart';
import 'search_top_guess_uesr/search_top_guess_uesr_view.dart';

class SearchGameResult extends StatefulWidget {
  final int searchType;

  const SearchGameResult({super.key, required this.searchType});

  @override
  State<SearchGameResult> createState() => _SearchVideoResult();
}

class _SearchVideoResult extends State<SearchGameResult> {
  final _pageSize = 20;

  final PagingController<int, GameListInfoModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();

  Future _initListData(int pageKey) async {
    try {
      final videos = await httpInstance.get<SearchResModel>(
          url: 'search/keyWord',
          queryMap: {
            'pageSize': _pageSize,
            'searchType': widget.searchType,
            'searchWord': searchvc.keyWord,
            'page': pageKey,
          },
          complete: SearchResModel.fromJson);
      final isLastPage = videos.gameList.length < _pageSize;
      if (isLastPage) {
        _pagingController.appendLastPage(videos.gameList);
      } else {
        final nextPageKey = pageKey + 1;
        _pagingController.appendPage(videos.gameList, nextPageKey as int?);
      }
    } catch (e) {
      logger.e(e.toString());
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
        child: PagedGridView(
          physics: const AlwaysScrollableScrollPhysics(),
          showNewPageProgressIndicatorAsGridChild: false,
          showNewPageErrorIndicatorAsGridChild: false,
          showNoMoreItemsIndicatorAsGridChild: false,
          padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
          pagingController: _pagingController,
          builderDelegate: PagedChildBuilderDelegate<GameListInfoModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return GameCell.small(game: value);
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 5.w,
              crossAxisSpacing: 5.w,
              crossAxisCount: 2,
              childAspectRatio: 0.6),
        ),
      ),
    ).keepAlive;
  }
}
