import 'package:flutter/material.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/views/community/views/community_mine_cell.dart';

class CommunityMineListPage extends StatefulWidget {
  const CommunityMineListPage({
    super.key,
    required this.dataType,
  });

  final int dataType;

  @override
  State<StatefulWidget> createState() {
    return _CommunityMineListPageState();
  }
}

class _CommunityMineListPageState extends State<CommunityMineListPage> {
  final _pageSize = 20;
  final PagingController<int, CommunityModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
    super.initState();
  }

  Future initListData(int pageKey) async {
    List<CommunityModel>? result;
    if (widget.dataType == 1) {
      result = await Api.getPersonDynamicList(
        page: pageKey,
        pageSize: _pageSize,
      );
    } else if (widget.dataType == 2) {
      result = await Api.getActionDynamicList(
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
        child: PagedListView<int, CommunityModel>(
          pagingController: _pagingController,
          addAutomaticKeepAlives: true,
          builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
            noMoreItemsIndicatorBuilder: (context) => const NoMore(),
            noItemsFoundIndicatorBuilder: (context) => const NoData(),
            itemBuilder: (context, item, index) => CommunityMineCell(
              data: item,
            ),
          ),
        ),
      ),
    );
  }
}
