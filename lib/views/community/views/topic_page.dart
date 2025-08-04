import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_topic_cell.dart';

class TopicPage extends StatefulWidget {
  const TopicPage({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  @override
  State createState() => _TopicPageState();
}

class _TopicPageState extends State<TopicPage> {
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
    List<CommunityModel>? result = await Api.getDynamicList(
      classifyId: widget.classifyId,
      page: pageKey,
      pageSize: _pageSize,
    );

    result ??= [];
    if (pageKey == 1) {
      result.insert(0, CommunityModel.addData('', 1));
      result.insert(1, CommunityModel.addData('', 2));
    }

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
        '话题圈',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      titleSpacing: 0,
      actions: [
        Padding(
          padding: EdgeInsets.all(14.w),
          child: Image.asset(
            AppImagePath.community_search,
            width: 16.w,
            height: 16.w,
          ).onOpaqueTap(() {
            Get.toNamed(Routes.search, arguments: '1');
          }),
        ),
      ],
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
          child: PagedListView<int, CommunityModel>(
            pagingController: _pagingController,
            padding: EdgeInsets.only(top: 0.w),
            addAutomaticKeepAlives: true,
            builderDelegate: PagedChildBuilderDelegate<CommunityModel>(
              noMoreItemsIndicatorBuilder: (context) => const NoMore(),
              noItemsFoundIndicatorBuilder: (context) => const NoData(),
              itemBuilder: (context, item, index) => CommunityTopicCell(
                data: item,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
