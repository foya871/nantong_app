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
import 'package:nantong_app/components/search/search_top_cell.dart';

import 'package:nantong_app/components/short_widget/video_base_cell.dart';
import 'package:nantong_app/model/search/search_res_model.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/search/search_controller.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/zservices/user_service.dart';

import '../../../components/short_widget/video_base_or_ad_cell.dart';
import '../../../http/api/api.dart';
import '../../../http/service/api_service.dart';
import '../../../model/message/same_user_model.dart';
import '../../../model/mine/user_portrait_model.dart';
import 'search_top_guess_uesr/search_top_guess_uesr_view.dart';

class SearchMovieResult extends StatefulWidget {
  final int searchType;

  const SearchMovieResult({super.key, required this.searchType});

  @override
  State<SearchMovieResult> createState() => _SearchVideoResult();
}

class _SearchVideoResult extends State<SearchMovieResult> {
  final _pageSize = 20;

  final PagingController<int, VideoBaseModel> _pagingController =
      PagingController(firstPageKey: 1);
  final searchvc = Get.find<SearchPageController>();
  var topTags = ''.obs;
  RxList<SameUserModel> sameModel = <SameUserModel>[].obs;

  Future _initListData(int pageKey) async {
    // getTopTag();
    // getTopSameModel();
    final videos = await httpInstance.get<SearchResModel>(
        url: 'search/keyWord',
        queryMap: {
          'pageSize': _pageSize,
          'searchType': widget.searchType,
          'searchWord': searchvc.keyWord,
          'page': pageKey,
        },
        complete: SearchResModel.fromJson);
    final isLastPage = videos.videoList.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(videos.videoList);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(videos.videoList, nextPageKey as int?);
    }
  }

  // getTopTag() async {
  //   var user = Get.find<UserService>();
  //   final response = await Api.getUserPortrait(userId: user.user.userId!);
  //   if (response?.isNotEmpty == true) {
  //     if (response![0].topTags?.isNotEmpty == true) {
  //       topTags.value = response[0].topTags![0].tagsTitle ?? "";

  //     }
  //   }
  // }

  // getTopSameModel() async {
  //   //用户推广记录
  //   try {
  //     final List<SameUserModel> resp = await httpInstance.get<SameUserModel>(
  //       url: 'user/actionTag/getGuessUserList',
  //       queryMap: {
  //         'page': 1,
  //         'pageSize': 10,
  //       },
  //       complete: SameUserModel.fromJson,
  //     );
  //     sameModel.value = resp;
  //     sameModel.refresh();
  //   } catch (e) {
  //     return null;
  //   }
  // }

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
          builderDelegate: PagedChildBuilderDelegate<VideoBaseModel>(
              noMoreItemsIndicatorBuilder: (_) {
            return const NoMore();
          }, noItemsFoundIndicatorBuilder: (_) {
            return const NoData();
          }, itemBuilder: (context, value, index) {
            return VideoBaseOrAdCell.smallVertical(
              value,
              isVideoSerial: false,
            );
          }),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              mainAxisSpacing: 5.w,
              crossAxisSpacing: 5.w,
              crossAxisCount: 3,
              childAspectRatio: 0.6),
        ),
      ),
    ).keepAlive;
  }
}
