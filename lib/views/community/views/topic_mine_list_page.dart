import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/topic_mine_list_cell.dart';

class TopicMineListPage extends StatefulWidget {
  const TopicMineListPage({super.key});

  @override
  State createState() => _TopicMineListPageState();
}

class _TopicMineListPageState extends State<TopicMineListPage> {
  final _pageSize = 20;
  final PagingController<int, CommunityTopicModel> _pagingController =
      PagingController(firstPageKey: 1);

  @override
  void initState() {
    _pagingController.addPageRequestListener((pageKey) {
      initListData(pageKey);
    });
    super.initState();
  }

  Future initListData(int pageKey) async {
    var result = await Api.getTopicSubscribeList(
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

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        '我的话题圈',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      titleSpacing: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: KeepAliveWrapper(
        child: RefreshIndicator(
          onRefresh: () => Future.sync(
            () => _pagingController.refresh(),
          ),
          child: Column(
            children: <Widget>[
              Expanded(
                child: PagedListView<int, CommunityTopicModel>(
                  pagingController: _pagingController,
                  padding: EdgeInsets.only(top: 0.w),
                  addAutomaticKeepAlives: true,
                  builderDelegate:
                      PagedChildBuilderDelegate<CommunityTopicModel>(
                    noMoreItemsIndicatorBuilder: (context) => const NoMore(),
                    noItemsFoundIndicatorBuilder: (context) => const NoData(),
                    itemBuilder: (context, item, index) => TopicMineListCell(
                      data: item,
                    ).marginOnly(left: 14.w, right: 14.w, bottom: 25.w),
                  ),
                ),
              ),
              Padding(
                padding: EdgeInsets.all(15.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      '发现更多有趣圈子',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 12.w,
                      ),
                    ),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 15.w,
                      color: Colors.white,
                    ),
                  ],
                ).onOpaqueTap(() {
                  Get.toNamed(Routes.topicClassifyPage);
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
