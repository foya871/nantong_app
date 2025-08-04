import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/views/community/views/community_cell.dart';
import 'package:nantong_app/views/community/views/community_hot_topic_view.dart';

class CommunityListPage extends StatefulWidget {
  const CommunityListPage({
    super.key,
    required this.dataType,
    this.classifyId,
    this.sortType,
    this.hideTopView,
    this.userId,
    this.topic,
    this.topicId,
  });

  final int dataType;
  final int? classifyId;
  final int? sortType;
  final bool? hideTopView;
  final int? userId;
  final String? topic;
  final String? topicId;

  @override
  State createState() => _CommunityListPageState();
}

class _CommunityListPageState extends State<CommunityListPage> {
  final _pageSize = 20;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);

  final scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }

  Future initListData(int pageKey) async {
    List<CommunityModel>? result;
    if (widget.dataType == 1 || widget.dataType == 5) {
      result = await Api.getTypeDynamicList(
        classifyId: widget.classifyId ?? 0,
        sortType: widget.sortType ?? 0,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 2) {
      result = await Api.getTopicDynamicList(
        topicId: widget.topicId ?? '',
        sortType: 1,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 3) {
      result = await Api.getTopicDynamicList(
        topicId: widget.topicId ?? '',
        sortType: 3,
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 4) {
      result = await Api.getTopicDynamicList(
        topicId: widget.topicId ?? '',
        sortType: 5,
        page: pageKey,
        pageSize: _pageSize,
      );
    }

    result ??= [];
    final isLastPage = result.length < _pageSize;
    if (isLastPage) {
      _pagingController.appendLastPage(result);
    } else {
      final nextPageKey = pageKey + 1;
      _pagingController.appendPage(result, nextPageKey as int?);
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: ScrollToTopList(
          scrollController: scrollController,
          child: PagedListView<int, CommunityModel>(
            scrollController: scrollController,
            pagingController: _pagingController,
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) {
                if (widget.dataType == 1 && index > 0 && (index + 1) % 5 == 0) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      CommunityCell(data: item),
                      const CommunityHotTopicView(isHide: true),
                    ],
                  );
                }
                return CommunityCell(data: item);
              },
            ),
          ),
        ),
      ),
    );
  }
}
