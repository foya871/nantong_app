import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/views/community/views/topic_list_cell.dart';

class TopicListPage extends StatefulWidget {
  const TopicListPage({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  @override
  State createState() => _TopicListPageState();
}

class _TopicListPageState extends State<TopicListPage> {
  final _pageSize = 20;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);
  late int currentClassifyId;

  @override
  void initState() {
    currentClassifyId = widget.classifyId;
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
    super.initState();
  }

  Future initListData(int pageKey) async {
    var result = await Api.getTopicClassifyList(
      classifyId: currentClassifyId,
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

  @override
  void didUpdateWidget(covariant TopicListPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.classifyId != widget.classifyId) {
      setState(() {
        currentClassifyId = widget.classifyId;
        Future.sync(
          () => _pagingController.refresh(),
        );
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, CommunityTopicModel>(
          pagingController: _pagingController,
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          builderDelegate: PagedChildBuilderDelegate<CommunityTopicModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => TopicListCell(
              data: item,
            ),
          ),
        ),
      ),
    );
  }
}
