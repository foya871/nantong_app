/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-11-29 17:27:33
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2025-01-17 15:22:09
 * @FilePath: /nantong_app/lib/src/views/player/all_play_list.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/play_list_cell/play_list_cell.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/blogger/blogger_video_collection.dart';

import '../../http/service/api_service.dart';

class AllPlayList extends StatefulWidget {
  final int userId;

  const AllPlayList({super.key, required this.userId});

  @override
  State<StatefulWidget> createState() => _AllPlayList();
}

class _AllPlayList extends State<AllPlayList> {
  final _pageSize = 36;
  final PagingController<int, BloggerVideoCollectionModel> _pagingController =
      PagingController(firstPageKey: 1);

  Future _initListData(int pageKey) async {
    final players = await httpInstance.get<BloggerVideoCollectionModel>(
        url: 'bloggerCollection/queryCollectionByUser',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          'userId': widget.userId
        },
        complete: BloggerVideoCollectionModel.fromJson);
    final isLastPage = players.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(players);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(players, nextPageKey as int?);
    }
  }

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  void dispose() {
    _pagingController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('相关合集'),
      ),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: PagedGridView(
            showNewPageProgressIndicatorAsGridChild: false,
            showNewPageErrorIndicatorAsGridChild: false,
            showNoMoreItemsIndicatorAsGridChild: false,
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
            pagingController: _pagingController,
            builderDelegate:
                PagedChildBuilderDelegate<BloggerVideoCollectionModel>(
                    noMoreItemsIndicatorBuilder: (_) {
              return const NoMore();
            }, noItemsFoundIndicatorBuilder: (_) {
              return const NoData();
            }, itemBuilder: (context, value, index) {
              return PlayListCell(
                model: value,
              );
            }),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                mainAxisSpacing: 15.w,
                crossAxisSpacing: 14.w,
                crossAxisCount: 3,
                childAspectRatio: 114 / 140),
          ),
        ),
      ),
    );
  }
}
