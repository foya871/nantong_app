/*
 * @Author: wdz
 * @Date: 2025-01-21 09:23:04
 * @LastEditTime: 2025-06-09 14:39:56
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/community/views/comment_list.dart
 */
/*
 * @Author: wdz
 * @Date: 2025-01-21 09:23:04
 * @LastEditTime: 2025-06-09 14:39:49
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/community/views/comment_list.dart
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/comment/comment_dynamic_model.dart';
import 'package:nantong_app/model/comment/comment_send_model.dart';
import 'package:nantong_app/views/community/views/comment_item.dart';

import '../../../http/service/api_service.dart';

typedef CommentsType = int;

abstract class CommentTypeEnumValue {
  //帖子评论
  static const CommentsType topic = 1;
}

class CommentList extends StatefulWidget {
  final Function reply;
  final int gossipId;
  final int? parentId;
  final bool? hasMore;
  final CommentsType? type;
  final bool? isDarkThem;

  const CommentList({
    super.key,
    required this.reply,
    required this.gossipId,
    this.parentId,
    this.hasMore = true,
    this.type,
    this.isDarkThem = true,
  });

  @override
  State<StatefulWidget> createState() => _CommentList();
}

class _CommentList extends State<CommentList> {
  final PagingController<int, CommentDynamicModel> _pagingController =
      PagingController(firstPageKey: 1);
  final _pageSize = 20;

  Future _initListData(int pageKey) async {
    final params = widget.type == CommentTypeEnumValue.topic
        ? {
            'dynamicId': widget.gossipId,
            'parentId': widget.parentId,
          }
        : {
            'gossipId': widget.gossipId,
            'parentId': widget.parentId,
          };
    final comm = await httpInstance.get<CommentDynamicModel>(
        url: widget.type == CommentTypeEnumValue.topic
            ? 'community/dynamic/commentList'
            : '/gossip/commentList',
        queryMap: {
          'pageSize': _pageSize,
          'page': pageKey,
          ...params,
        },
        complete: CommentDynamicModel.fromJson);
    final isLastPage = comm.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(comm);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(comm, nextPageKey as int?);
    }
  }

  @override
  initState() {
    _pagingController.addPageRequestListener((pageKey) {
      _initListData(pageKey);
    });
    super.initState();
  }

  @override
  dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PagedListView(
        pagingController: _pagingController,
        builderDelegate: PagedChildBuilderDelegate<CommentDynamicModel>(
            noMoreItemsIndicatorBuilder: (_) {
          return const NoMore();
        }, noItemsFoundIndicatorBuilder: (_) {
          return const NoData();
        }, itemBuilder: (context, value, index) {
          return CommentItem(
            reply: (CommentSendModel v, String nick) {
              widget.reply(v, nick);
            },
            comment: value,
            hasMore: widget.hasMore,
            type: CommentTypeEnumValue.topic,
            isDarkThem: widget.isDarkThem,
          ).marginOnly(bottom: 30.w);
        }));
  }
}
