import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/components/common_permission_alert.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/no_more/no_data_candom.dart';
import 'package:nantong_app/components/no_more/no_more.dart';
import 'package:nantong_app/components/scroll_to_top_list.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/community_main_page_controller.dart';
import 'package:nantong_app/views/community/views/blogger_hot_cell.dart';
import 'package:nantong_app/views/community/views/community_cell.dart';

import 'community_release_page.dart';

class CommunityAttentionPage extends StatefulWidget {
  const CommunityAttentionPage({
    super.key,
    required this.classifyId,
  });

  final int classifyId;

  @override
  State createState() {
    return _CommunityAttentionPageState();
  }
}

class _CommunityAttentionPageState extends State<CommunityAttentionPage> {
  final controller = Get.put(CommunityMainPageController());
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
    var result = await Api.getDynamicList(
      classifyId: widget.classifyId,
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

  Future showDialog(BuildContext context) {
    return showModalBottomSheet(
        context: context,
        builder: (BuildContext context) {
          return Container(
            width: double.infinity,
            height: 169.w,
            decoration: BoxDecoration(
              color: COLOR.color_111,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(0.w),
                topRight: Radius.circular(0.w),
              ),
            ),
            child: Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Padding(
                      padding: EdgeInsets.all(14.w),
                      child: SizedBox(width: 14.w),
                    ),
                    Padding(
                      padding: EdgeInsets.all(20.w),
                      child: Image.asset(
                        AppImagePath.community_dialog_close,
                        width: 16.w,
                        height: 16.w,
                      ),
                    ).onOpaqueTap(() {
                      Navigator.pop(context);
                    }),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Image.asset(
                          AppImagePath.community_release_image,
                          width: 50.w,
                          height: 50.w,
                        ),
                        Text(
                          '图文帖子',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 16.w,
                          ),
                        ).marginOnly(top: 12.w),
                      ],
                    ).onOpaqueTap(() {
                      // if (Get.find<UserService>().isVIP == false) {
                      //   permission_alert(
                      //     Get.context!,
                      //     desc: "VIP用户才可以发布哦!",
                      //   );
                      //   return;
                      // }
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const CommunityReleasePage(dataType: 1)),
                      );
                    }),
                    Column(
                      children: <Widget>[
                        Image.asset(
                          AppImagePath.community_release_video,
                          width: 50.w,
                          height: 50.w,
                        ),
                        Text(
                          '视频帖子',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 16.w,
                            fontWeight: FontWeight.w400,
                          ),
                        ).marginOnly(top: 12.w),
                      ],
                    ).onOpaqueTap(() {
                      // if (Get.find<UserService>().isVIP == false) {
                      //   permission_alert(
                      //     Get.context!,
                      //     desc: "VIP用户才可以发布哦!",
                      //   );
                      //   return;
                      // }
                      Navigator.pop(context);
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) =>
                                const CommunityReleasePage(dataType: 2)),
                      );
                    }),
                  ],
                ).marginOnly(left: 70.w, right: 70.w),
              ],
            ),
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    return controller.communityList.isNotEmpty
        ? KeepAliveWrapper(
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
                    itemBuilder: (context, item, index) =>
                        CommunityCell(data: item),
                  ),
                ),
              ),
            ),
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                '热门推荐',
                style: TextStyle(
                  color: COLOR.color_DDDDDD,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 14.w, top: 10.w, bottom: 12.w),
              Row(
                children: <Widget>[
                  Column(
                    children: <Widget>[
                      Stack(
                        children: <Widget>[
                          CircleImage.network(
                            controller.us.user.logo ?? '',
                            size: 60.w,
                          ),
                          Positioned(
                            right: 0,
                            bottom: 0,
                            child: Image.asset(
                                AppImagePath.community_release_icon,
                                width: 16.w,
                                height: 16.w),
                          ),
                        ],
                      ),
                      Text(
                        '你的快拍',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 12.w,
                        ),
                      ).marginOnly(top: 10.w),
                    ],
                  ).marginOnly(right: 20.w).onOpaqueTap(() {
                    showDialog(context);
                  }),
                  Expanded(
                    child: SizedBox(
                      height: 89.w,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: controller.bloggers.length,
                        itemBuilder: (context, index) => BloggerHotCell(
                          data: controller.bloggers[index],
                        ).onOpaqueTap(() {
                          Get.toBloggerDetail(
                              userId: controller.bloggers[index].userId ?? 0);
                        }),
                      ),
                    ),
                  ),
                ],
              ).marginOnly(left: 14.w),
              const Align(
                alignment: Alignment.center,
                child: NoDataCandom(),
              ).marginOnly(top: 62.w),
            ],
          );
  }
}
