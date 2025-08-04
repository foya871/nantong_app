/*
 * @Author: wdz
 * @Date: 2025-06-05 17:42:09
 * @LastEditTime: 2025-06-09 14:40:48
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/blogger/views/arround_video_page.dart
 */
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/short_widget/video_base_cell.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/events.dart';

import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/video_base_model.dart';

class ArroundVideoPage extends StatefulWidget {
  final int userId;
  final VideoLayout videoLayout;
  final UserVideoType userVideoType;
  const ArroundVideoPage({
    super.key,
    required this.userId,
    required this.videoLayout,
    required this.userVideoType,
  });

  @override
  State<ArroundVideoPage> createState() => _ArroundVideoPageState();
}

class _ArroundVideoPageState extends State<ArroundVideoPage> {
  final _pageSize = 20;
  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  StreamSubscription? subscription;
  StreamSubscription? layoutEvent;
  late VideoLayout layout;
  @override
  void initState() {
    layout = widget.videoLayout;
    _pagingController.addPageRequestListener((pageKey) {
      if (widget.userVideoType == UserVideoType.mine) {
        _initListData(pageKey);
      } else if (widget.userVideoType == UserVideoType.collect) {
        _queryUserCollectVideo(pageKey);
      } else if (widget.userVideoType == UserVideoType.like) {
        _queryUserLikeVideo(pageKey);
      }
    });
    subscription = eventBus.on<BloggerRefreshEvent>().listen((event) {
      if (event.tabName == "视频") {
        _pagingController.refresh();
      }
    });
    layoutEvent = eventBus.on<VideoLayoutEvent>().listen((event) {
      layout = event.layout;
      if (mounted) setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PagedGridView(
      physics: const ClampingScrollPhysics(),
      showNewPageProgressIndicatorAsGridChild: false,
      showNewPageErrorIndicatorAsGridChild: false,
      showNoMoreItemsIndicatorAsGridChild: false,
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 8.w),
      pagingController: _pagingController,
      builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
          noMoreItemsIndicatorBuilder: (_) {
        return const NoMore();
      }, noItemsFoundIndicatorBuilder: (_) {
        return const NoData();
      }, itemBuilder: (context, value, index) {
        return layout == VideoLayout.small
            ? VideoBaseCell.small(video: value)
            : VideoBaseCell.big(video: value);
      }),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisSpacing: 8.w,
          crossAxisSpacing: 12.w,
          crossAxisCount: layout == VideoLayout.small ? 2 : 1,
          childAspectRatio:
              layout == VideoLayout.small ? 182 / 146 : 374 / 240),
    );
  }

  Future _initListData(int pageKey) async {
    final videos = await httpInstance.get<VideoBaseModel>(
        url: 'video/queryPersonVideoByType',
        queryMap: {
          'videoMark': 1,
          'userId': widget.userId,
          'page': pageKey,
          'pageSize': _pageSize,
        },
        complete: VideoBaseModel.fromJson);
    final isLastPage = videos.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos, nextPageKey as int?);
    }
  }

  // 获取用户收藏视频
  _queryUserCollectVideo(int page) async {
    final res = await Api.getUserFavoritesList(
        page: page, pageSize: _pageSize, videoMark: 1, userId: widget.userId);
    if (res != null) {
      final isLastPage = res.length < _pageSize;
      if (isLastPage) {
        _pagingController.appendLastPage(res);
      } else {
        _pagingController.appendPage(res, page + 1);
      }
    }
  }

  // 获取用户喜欢的视频
  _queryUserLikeVideo(int page) async {
    final res = await Api.getUserLikeList(
        page: page, pageSize: _pageSize, videoMark: 1, userId: widget.userId);
    final isLastPage = res.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(res);
    } else {
      _pagingController.appendPage(res, page + 1);
    }
  }

  @override
  void dispose() {
    subscription?.cancel();
    layoutEvent?.cancel();
    super.dispose();
  }
}
