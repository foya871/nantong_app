import 'dart:ui';

import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/base_page/base_loading_widget.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/no_more/no_data.dart';
import 'package:nantong_app/components/tab_bar/custom_tab_bar.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/app_utils.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/events.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/search/search_controller.dart';

import '../../../components/short_widget/video_layout_button.dart';
import '../controllers/blogger_detail_controller.dart';

/// 博主详情页面
class BloggerDetailPage extends StatefulWidget {
  const BloggerDetailPage({super.key});

  @override
  State<BloggerDetailPage> createState() => _BloggerDetailPageState();
}

class _BloggerDetailPageState extends State<BloggerDetailPage> {
  /// 控制器tag
  late final String _tag = DateTime.now().millisecondsSinceEpoch.toString();

  /// 控制器实例
  late final BloggerDetailController _controller;

  /// 搜索控制器
  final TextEditingController _searchController = TextEditingController();

  /// 搜索焦点
  final FocusNode _searchFocusNode = FocusNode();

  /// 用户ID
  late final int _userId;

  /// 滚动控制器
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _userId = Get.arguments["userId"];
    _controller = Get.put(BloggerDetailController(userId: _userId), tag: _tag);
    _controller.getPageDetail();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<BloggerDetailController>(
      tag: _tag,
      builder: (_) {
        if (!_controller.isLoadedData) {
          return const BaseLoadingWidget();
        }

        return Scaffold(
          backgroundColor: COLOR.color_111,
          body: RefreshIndicator(
            onRefresh: () async {
              eventBus.fire(BloggerRefreshEvent(
                  _controller.tabItems[_controller.currentIndex.value]));
            },
            notificationPredicate: (notification) => true,
            child: _buildNestedScrollView(),
          ),
        );
      },
    );
  }

  /// 构建嵌套滚动视图
  Widget _buildNestedScrollView() {
    return ExtendedNestedScrollView(
      controller: _scrollController,
      onlyOneScrollInBody: true,
      headerSliverBuilder: _buildSliverAppBar,
      body: _buildBody(),
    );
  }

  /// 构建SliverAppBar
  List<Widget> _buildSliverAppBar(BuildContext context, bool innerBoxScrolled) {
    return [
      _buildAppBar(),
      _buildHeaderInfo(),
      if (_controller.tabItems.isNotEmpty) _buildStickyTabBar(),
    ];
  }

  /// 构建AppBar
  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 308.w - ScreenUtil().statusBarHeight,
      elevation: 0.0,
      pinned: true,
      toolbarHeight: 56,
      centerTitle: true,
      titleSpacing: 0,
      forceElevated: false,
      scrolledUnderElevation: 0,
      automaticallyImplyLeading: false,
      flexibleSpace: _buildFlexibleSpace(),
      leading: _buildBackButton(),
    );
  }

  /// 构建返回按钮
  Widget _buildBackButton() {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Get.back(),
      child: Row(
        children: [
          ImageView(
            src: AppImagePath.icon_back_white,
            width: 16.w,
            height: 16.w,
          )
        ],
      ).marginOnly(left: 16.w),
    );
  }

  /// 构建头部信息
  Widget _buildHeaderInfo() {
    return SliverToBoxAdapter(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          _buildHeaderContainer(),
          _buildHeaderDivider(),
        ],
      ),
    );
  }

  /// 构建头部容器
  Widget _buildHeaderContainer() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
          color: COLOR.hexColor("#111111"),
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(14.w), topRight: Radius.circular(14.w))),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (_controller.blogger.value.personSign?.isNotEmpty ?? false)
            _buildPersonSign(),
          if (_controller.bloggerFansGroup.groupId != 0) _buildFansGroup(),
          if (_controller.tabItems.isNotEmpty) _buildSearchBar(),
        ],
      ),
    );
  }

  /// 构建个性签名
  Widget _buildPersonSign() {
    return Container(
      padding: EdgeInsets.only(top: 14.w),
      child: Text(
        _controller.blogger.value.personSign ?? "",
        maxLines: 3,
        textAlign: TextAlign.left,
        overflow: TextOverflow.ellipsis,
        style: kTextStyle(COLOR.color_F3F4F5, fontsize: 12.w),
      ),
    );
  }

  /// 构建粉丝团
  Widget _buildFansGroup() {
    return Container(
      width: 400.w,
      height: 32.w,
      margin: EdgeInsets.only(top: 20.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if (_controller.blogger.value.newFans != null) _buildNewFans(),
          _buildJoinFansGroupButton(),
        ],
      ),
    );
  }

  /// 构建新粉丝列表
  Widget _buildNewFans() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      mainAxisSize: MainAxisSize.max,
      children: [
        Container(
          constraints: BoxConstraints(maxWidth: 288.w),
          child: Stack(
            clipBehavior: Clip.none,
            children: _buildAvatarItems(),
          ),
        ),
      ],
    );
  }

  /// 构建加入粉丝团按钮
  Widget _buildJoinFansGroupButton() {
    return Row(
      children: [
        Container(
          width: 80.w,
          height: 24.w,
          alignment: Alignment.center,
          decoration: BoxDecoration(
              color: COLOR.hexColor("#FFE1AC"),
              borderRadius: BorderRadius.circular(6.w)),
          child: Text(
            "加入粉丝团",
            style: kTextStyle(COLOR.hexColor("#FF4900"), fontsize: 13.w),
          ),
        )
      ],
    ).onOpaqueTap(() {
      Get.toNamed(Routes.arroundFans,
          arguments: {'tag': _tag, 'userId': _userId});
    });
  }

  /// 构建搜索栏
  Widget _buildSearchBar() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Container(
          width: 322.w,
          height: 32,
          margin: EdgeInsets.only(top: 16.w),
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: COLOR.color_1D1D1D,
            borderRadius: BorderRadius.circular(16.w),
          ),
          child: TextFormField(
            controller: _searchController,
            enabled: false,
            focusNode: _searchFocusNode,
            textAlign: TextAlign.left,
            style: kTextStyle(COLOR.white, fontsize: 12.w),
            decoration: InputDecoration(
              prefixIcon: ImageView(
                src: AppImagePath.icons_search,
                width: 13.w,
                height: 13.w,
              ).marginRight(8),
              prefixIconConstraints: BoxConstraints(
                maxHeight: 13.w,
                maxWidth: 30.w,
              ),
              border: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              enabledBorder: InputBorder.none,
              disabledBorder: InputBorder.none,
              hintText: "搜TA的片",
              contentPadding: const EdgeInsets.only(bottom: 15),
              hintStyle: kTextStyle(COLOR.color_8B8B98, fontsize: 12.w),
            ),
          ),
        ),
        Text(
          "搜索",
          style: kTextStyle(COLOR.white, fontsize: 16.w),
        ).paddingTop(12),
      ],
    ).marginBottom(16.w).onOpaqueTap(() {
      Get.toNamed(Routes.searchuserresult, arguments: {
        'word': _controller.blogger.value.nickName,
        'user_id': _userId
      });
    });
  }

  /// 构建头部分割线
  Widget _buildHeaderDivider() {
    return Positioned(
        top: -2.w,
        child: Container(
          width: 400.w,
          color: COLOR.color_111,
          height: 4.w,
        ));
  }

  /// 构建标签栏
  CustomTabBar _buildTabBar() {
    return CustomTabBar(
      _controller.tabItems,
      tabController: _controller.tabController,
      onTap: (value) {
        _controller.currentIndex.value = value;
      },
    );
  }

  /// 构建粘性标签栏
  Widget _buildStickyTabBar() {
    return SliverPersistentHeader(
        pinned: true,
        delegate: _StickyTabBarDelegate(
            child: _buildTabBar(), controller: _controller));
  }

  /// 构建主体内容
  Widget _buildBody() {
    return Container(
      color: COLOR.color_111,
      child: _controller.tabItems.isNotEmpty
          ? TabBarView(
              controller: _controller.tabController,
              children: _controller.pageItems,
            )
          : const Column(
              children: [
                NoData(
                  tips: "受不了了，快掏出来填满我…",
                )
              ],
            ),
    );
  }

  /// 构建头像列表
  List<Widget> _buildAvatarItems() {
    final List<Widget> widgets = [];
    final len = _controller.blogger.value.newFans?.length ?? 0;

    for (int i = 0; i < len; i++) {
      widgets.add(Positioned(
          left: (i * 20).w,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: COLOR.white),
              borderRadius: BorderRadius.circular(24.w),
            ),
            child: ImageView(
              src: _controller.blogger.value.newFans![i],
              width: 24.w,
              height: 24.w,
              borderRadius: BorderRadius.circular(24.w),
            ),
          )));
    }

    widgets.add(Positioned(
        left: len * 20 + 16.w,
        child: Text(
          "已有${_controller.blogger.value.fansGroupNum}人加入TA的粉丝团",
          style: kTextStyle(COLOR.color_EBEBEB, fontsize: 12.w),
        ).paddingTop(4.w)));

    return widgets;
  }

  _buildFlexibleSpace() {
    return FlexibleSpaceBar(
      centerTitle: true,
      collapseMode: CollapseMode.pin,
      background: Stack(
        clipBehavior: Clip.none,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              SizedBox(
                width: 400.w,
                height: 308.w,
                child: _controller.blogger.value.logo!.isNotEmpty
                    ? ImageView(
                        src: _controller.blogger.value.logo ?? '',
                        width: 400.w,
                        height: 308.w,
                        fit: BoxFit.cover,
                      )
                    : Image.asset('assets/icon/avatar.png'),
              ),
              ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
                  child: Container(
                    height: double.infinity,
                    color: COLOR.white.withOpacity(0.2),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: -2.w,
                child: Container(
                  height: 14.w,
                  decoration: BoxDecoration(
                      color: COLOR.color_111,
                      borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(14.w),
                          topRight: Radius.circular(14.w))),
                ),
              )
            ],
          ),
          // Positioned(
          //     top: 112.w - 19.w - 26.w,
          //     right: 14.w,
          //     child: Container(
          //       height: 26.w,
          //       alignment: Alignment.center,
          //       padding: EdgeInsets.only(left: 8.w, right: 8.w),
          //       decoration: BoxDecoration(
          //           color: Colors.black.withValues(alpha: 0.35),
          //           borderRadius: BorderRadius.circular(13.w)),
          //       child: TextView(
          //           text: '你们性趣相似度高达80%，打个招呼吧',
          //           color: Colors.white,
          //           fontSize: 9.w),
          //     )),
          Positioned(
              top: 112.w,
              left: 14.w,
              right: 14.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Stack(
                        alignment: Alignment.bottomCenter,
                        children: [
                          Obx(
                            () => Container(
                              width: 84.w,
                              height: 84.w,
                              decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(42.w)),
                              alignment: Alignment.center,
                              child: ImageView(
                                src: _controller.blogger.value.logo ?? '',
                                width: 80.w,
                                height: 80.w,
                                fit: BoxFit.cover,
                                borderRadius: BorderRadius.circular(40.w),
                                defaultPlace: AppImagePath.avatar,
                              ).onTap(() {
                                Get.toBloggerDetail(
                                    userId:
                                        _controller.blogger.value.userId ?? 0);
                              }),
                            ),
                          ),
                          Obx(() => (_controller.blogger.value.vipType ?? 0) >
                                      0 &&
                                  AppUtils.getVipTypeToImagePath(
                                          _controller.blogger.value.vipType ??
                                              0)
                                      .isNotEmpty
                              ? ImageView(
                                  src: AppUtils.getVipTypeToImagePath(
                                      _controller.blogger.value.vipType ?? 0),
                                  height: 17.w,
                                  fit: BoxFit.fitHeight,
                                )
                              : const SizedBox.shrink()),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${_controller.blogger.value.nickName}",
                            style: kTextStyle(COLOR.hexColor("#F3F4F5"),
                                weight: FontWeight.w600, fontsize: 16.w),
                          ),
                          6.verticalSpace,
                          Text(
                            "用户ID：${_controller.blogger.value.userId}",
                            style: kTextStyle(COLOR.hexColor("#FFFFFF"),
                                fontsize: 11.w),
                          ),
                          6.verticalSpace,
                          Obx(() =>
                              (_controller.blogger.value.chatVipType ?? 0) > 0
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ImageView(
                                          src: AppImagePath.mine_chat_vip,
                                          height: 17.w,
                                        ),
                                        3.horizontalSpace,
                                        TextView(
                                            text: "畅聊会员时间：${Utils.dateFmt(
                                              _controller.blogger.value
                                                      .chatExpiredVip ??
                                                  "",
                                              ["yyyy", "/", "mm", "/", "dd"],
                                            )}",
                                            fontSize: 11.w,
                                            color: COLOR.white),
                                      ],
                                    )
                                  : const SizedBox.shrink()),
                        ],
                      ).marginOnly(left: 8.w)
                    ],
                  ),
                  if (_controller.topTags.isNotEmpty)
                    Container(
                      margin: EdgeInsets.only(top: 4.w),
                      height: 18.w,
                      child: Row(
                        children: [
                          Text(
                            "TOP10标签",
                            style:
                                kTextStyle(COLOR.color_F3F4F5, fontsize: 11.w),
                          ),
                          6.horizontalSpace,
                          Row(
                            children: List.generate(
                                _controller.topTags.length, (index) {
                              return Row(
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    padding:
                                        EdgeInsets.only(left: 4.w, right: 4.w),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(2.w)),
                                        color: COLOR.hexColor("#b940ff")),
                                    child: Text(
                                      _controller.topTags[index].tagsTitle??"",
                                      style: kTextStyle(COLOR.color_F3F4F5,
                                          fontsize: 11.w),
                                    ),
                                  ),
                                  if (index != _controller.topTags.length - 1)
                                    SizedBox(
                                      width: 2.w,
                                    ),
                                ],
                              );
                            }),
                          )
                        ],
                      ),
                    ),
                  Container(
                    height: 18.w,
                    child: Row(
                      children: List.generate(_controller.stringItems.length,
                          (index) {
                        return Row(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              padding: EdgeInsets.only(left: 4.w, right: 4.w),
                              decoration: BoxDecoration(
                                  borderRadius: index == 0
                                      ? BorderRadius.only(
                                          topLeft: Radius.circular(4.w),
                                          bottomLeft: Radius.circular(4.w))
                                      : index ==
                                              _controller.stringItems.length - 1
                                          ? BorderRadius.only(
                                              topRight: Radius.circular(4.w),
                                              bottomRight: Radius.circular(4.w))
                                          : null,
                                  color: COLOR
                                      .hexColor("#A8BBFF")
                                      .withOpacity(0.33)),
                              child: Text(
                                _controller.stringItems[index],
                                style: kTextStyle(COLOR.color_F3F4F5,
                                    fontsize: 11.w),
                              ),
                            ),
                            if (index != _controller.stringItems.length - 1)
                              SizedBox(
                                width: 1.w,
                              ),
                          ],
                        );
                      }),
                    ),
                  ),
                  SizedBox(
                    width: 400.w,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  "${_controller.blogger.value.bu}",
                                  style:
                                      kTextStyle(COLOR.white, fontsize: 13.w),
                                ),
                                Text(
                                  "粉丝",
                                  style:
                                      kTextStyle(COLOR.white, fontsize: 13.w),
                                )
                              ],
                            ).marginOnly(right: 32.w),
                            Column(
                              children: [
                                Text(
                                  "${_controller.blogger.value.ua}",
                                  style:
                                      kTextStyle(COLOR.white, fontsize: 13.w),
                                ),
                                Text(
                                  "关注",
                                  style:
                                      kTextStyle(COLOR.white, fontsize: 13.w),
                                )
                              ],
                            )
                          ],
                        ),
                        Row(
                          children: [
                            Obx(() => SizedBox(
                                  width: 68.w,
                                  height: 26.w,
                                  child: Image.asset(
                                    _controller.isAttention.value == true
                                        ? AppImagePath.focus_y
                                        : AppImagePath.focus,
                                  ),
                                ).onOpaqueTap(() {
                                  _controller.attentionUser(_userId);
                                })),
                            ImageView(
                              src: AppImagePath.icon_arround_chat,
                              width: 68.w,
                              height: 26.w,
                            ).marginLeft(15.w).onOpaqueTap(() {
                              Get.toChat(
                                  userId: _controller.blogger.value.userId ?? 0,
                                  userNickName:
                                      "${_controller.blogger.value.nickName}");
                            })
                          ],
                        )
                      ],
                    ),
                  )
                ],
              )),
        ],
      ),
    );
  }
}

/// 粘性标签栏代理
class _StickyTabBarDelegate extends SliverPersistentHeaderDelegate {
  final CustomTabBar child;
  final BloggerDetailController controller;

  _StickyTabBarDelegate({
    required this.child,
    required this.controller,
  });

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: COLOR.color_111,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Expanded(
            child: child,
          ),
          if (["视频", "刷片", "粉丝团专属", '喜欢', '收藏']
              .contains(controller.currentIndexTitle.value))
            Obx(
              () => VideoLayoutButton(
                controller.layout.value,
                text: '切换',
                onTap: () {
                  controller.toogleLayout();
                  eventBus.fire(VideoLayoutEvent(controller.layout.value));
                },
              ).marginLeft(5.w),
            )
        ],
      ).paddingOnly(left: 14.w, right: 8.w),
    );
  }

  @override
  double get maxExtent => 44;

  @override
  double get minExtent => 44;

  @override
  bool shouldRebuild(_StickyTabBarDelegate oldDelegate) {
    return maxExtent != oldDelegate.maxExtent ||
        minExtent != oldDelegate.minExtent ||
        child != oldDelegate.child;
  }
}
