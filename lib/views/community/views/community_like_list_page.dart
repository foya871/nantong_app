import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/blogger_model.dart';
import 'package:nantong_app/views/community/views/blogger_like_cell.dart';

class CommunityLikeListPage extends StatefulWidget {
  const CommunityLikeListPage({
    super.key,
    required this.dynamicId,
  });

  final int dynamicId;

  @override
  State createState() => _CommunityLikeListPageState();
}

class _CommunityLikeListPageState extends State<CommunityLikeListPage> {
  final _pageSize = 20;
  final PagingController<int, BloggerModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    super.initState();
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
  }

  Future initListData(int pageKey) async {
    var result = await Api.getBloggerList(
      dynamicId: widget.dynamicId,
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
  Widget build(BuildContext context) {
    return KeepAliveWrapper(
      child: RefreshIndicator(
        onRefresh: () => Future.sync(
          () => _pagingController.refresh(),
        ),
        child: PagedListView<int, BloggerModel>(
          pagingController: _pagingController,
          padding: EdgeInsets.only(top: 0.w),
          addAutomaticKeepAlives: true,
          builderDelegate: PagedChildBuilderDelegate<BloggerModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => BloggerLikeCell(data: item),
          ),
        ),
      ),
    );
  }
}
