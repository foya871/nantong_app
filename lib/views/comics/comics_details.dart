/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-08 19:18:41
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-09 14:46:51
 * @FilePath: /nantong_app/lib/views/comics/comics_details.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/comics/comics_chapter_dialog.dart';

import '../../assets/assets.dart';
import '../../assets/styles.dart';
import '../../components/base_page/base_loading_widget.dart';
import '../../components/common_permission_alert.dart';
import '../../components/image_view.dart';
import '../../http/service/api_service.dart';
import '../../model/comics/comics_base.dart';
import '../../model/comics/comics_details.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/events.dart';
import '../../utils/utils.dart';
import 'comics_chapter.dart';
import 'comics_grid_cell.dart';

class ComicsDetails extends StatefulWidget {
  final int comicsId;

  const ComicsDetails({super.key, required this.comicsId});

  @override
  State<StatefulWidget> createState() => _ComicsDetails();
}

class _ComicsDetails extends State<ComicsDetails> {
  ComicsDetailsModel comicsInfo = ComicsDetailsModel.fromJson({});
  List<ComicsBaseModel> recComics = [];
  bool loading = true;
  double height = 0;
  final ScrollController _scrollController = ScrollController();

  ValueNotifier<bool> isLiked = ValueNotifier(false);
  ValueNotifier<bool> isFavorite = ValueNotifier(false);

  Future initdata() async {
    final details = await httpInstance.get<ComicsDetailsModel>(
        url: '/comics/base/info',
        queryMap: {'comicsId': widget.comicsId},
        complete: ComicsDetailsModel.fromJson);
    getRecommendData();
    if (details != null) {
      comicsInfo = details;
      isLiked.value = comicsInfo.isLike ?? false;
      isFavorite.value = comicsInfo.isFavorite ?? false;
      height = details.chapterList!.length * 72.w;
    }

    setState(() {
      loading = false;
    });
  }

  Future getRecommendData() async {
    final recResp = await httpInstance.get<ComicsBaseModel>(
        url: '/comics/base/getRec',
        queryMap: {'comicsId': widget.comicsId},
        complete: ComicsBaseModel.fromJson);
    if (recResp != null) {
      recComics = recResp;
      setState(() {});
    }
  }

  Future favSubmit() async {
    await httpInstance.post(url: '/comics/favorite/submit', body: {
      'comicsId': widget.comicsId,
      'isFavorite': isFavorite.value ? false : true
    });
    setState(() {
      comicsInfo.isFavorite = !isFavorite.value;
      isFavorite.value = !isFavorite.value;
    });
  }

  Future likeSubmit() async {
    await httpInstance.post(url: '/comics/like/submit', body: {
      'comicsId': widget.comicsId,
      'isLike': isLiked.value ? false : true
    });
    setState(() {
      comicsInfo.isLike = !isLiked.value;
      isLiked.value = !isLiked.value;
    });
  }

  void vipTip() {
    permission_alert(context, desc: "您还不是会员,会员才可以观看", oktitle: "立即开通",
        okAction: () {
      Get.toNamed(Routes.vip);
    });
  }

  ValueNotifier<bool> showTitle = ValueNotifier(false);

  void _onScroll() {
    if (_scrollController.offset >= 197.w) {
      showTitle.value = true;
    } else {
      showTitle.value = false;
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      _onScroll();
    });
    initdata();
  }

  @override
  void dispose() {
    // scrollController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void showComicsChapter() {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 700.w),
        backgroundColor: COLOR.hexColor("#111111"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        builder: (BuildContext context) {
          return ComicsChapterDialog(comicsInfo);
        });
  }

  List<Widget> buildTag() {
    if (comicsInfo.tagList == null) return [const SizedBox.shrink()];
    List<Widget> children = [];
    for (var i = 0; i < comicsInfo.tagList!.length; i++) {
      children.add(Container(
        color: COLOR.hexColor(i % 2 == 0 ? '#FFF6D9' : '#FFD9E2'),
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.1),
        child: Text(
          '${comicsInfo.tagList![i].title}',
          style: TextStyle(
              color: COLOR.hexColor(i % 2 == 0 ? '#FFA176' : '#FF7676')),
        ),
      ));
    }
    return children;
  }

  Widget buildHeader() {
    return Stack(
      children: [
        Container(
          width: 400.w,
          color: Colors.transparent,
          height: kIsWeb ? 252.w : 252.w + MediaQuery.of(context).padding.top,
          child: Stack(
            children: [
              ImageView(
                src: comicsInfo.coverImg ?? "",
                height: 197.w,
                width: 400.w,
              ),
              SizedBox(
                  height: 200.w,
                  width: 400.w,
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 3, sigmaY: 3),
                    child: Container(color: const Color(0xd9232323)),
                  )),
            ],
          ),
        ),
        Positioned(
            bottom: 10.w,
            left: 0,
            right: 0,
            child: Container(
              width: 400.w,
              height: 162.w,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                children: [
                  ImageView(
                    src: comicsInfo.coverImg ?? "",
                    width: 119.w,
                    height: 162.w,
                    borderRadius: BorderRadius.circular(4.w),
                  ),
                  10.horizontalSpace,
                  Expanded(
                      child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextView(
                          text: comicsInfo.comicsTitle ?? "",
                          fontSize: 20.w,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          fontWeight: FontWeight.w500,
                          color: Colors.white),
                      const Spacer(),
                      if (comicsInfo.classList?.isNotEmpty ?? false)
                        Wrap(
                          children: comicsInfo.classList
                                  ?.map((e) => Container(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12.w, vertical: 4.w),
                                      decoration: BoxDecoration(
                                          color: const Color(0x44b940ff),
                                          borderRadius:
                                              BorderRadius.circular(3.w)),
                                      child: TextView(
                                        text: e.title ?? "",
                                        style: TextStyle(
                                            color: COLOR.color_B940FF,
                                            fontSize: 12.w,
                                            height: 1),
                                      )))
                                  .toList() ??
                              [],
                        ),
                      8.verticalSpaceFromWidth,
                      SizedBox(
                        width: 243.w,
                        height: 46.w,
                        child: Stack(
                          children: [
                            Positioned.fill(
                                child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TextView(
                                    text:
                                        "${Utils.numFmt(comicsInfo.fakeWatchTimes ?? 0)} 热度/${Utils.numFmt(comicsInfo.fakeLikes ?? 0)} 人收藏",
                                    color: COLOR.color_999999,
                                    fontSize: 12.w),
                                const Spacer(),
                                TextView(
                                    text: comicsInfo.getUpdateString,
                                    color: COLOR.color_999999,
                                    fontSize: 12.w),
                              ],
                            )),
                            Positioned(
                                right: 0,
                                bottom: 0,
                                child: Column(
                                  children: [
                                    Image.asset(
                                      (comicsInfo.isLike ?? false)
                                          ? AppImagePath.short_like_y
                                          : AppImagePath.short_like,
                                      width: 18.w,
                                      color: (comicsInfo.isLike ?? false)
                                          ? Colors.yellow
                                          : Colors.white,
                                    ),
                                    4.verticalSpaceFromWidth,
                                    TextView(
                                      text: "喜欢",
                                      fontSize: 12.w,
                                      color: Colors.white,
                                    )
                                  ],
                                ).onTap(() {
                                  likeSubmit();
                                }))
                          ],
                        ),
                      )
                    ],
                  ).marginVertical(12.w))
                ],
              ),
            )),
      ],
    );
  }

  Widget buildDesc() {
    return Container(
      alignment: Alignment.centerLeft,
      margin: EdgeInsets.symmetric(horizontal: 14.w),
      child: Text(
        '${comicsInfo.info}',
        style: TextStyle(color: COLOR.white, fontSize: 15.w),
      ),
    );
  }

  Widget buildTags() {
    return Wrap(
      alignment: WrapAlignment.start,
      spacing: 10.w,
      runSpacing: 10.w,
      children: comicsInfo.tagList
              ?.map((e) => Container(
                      padding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.w),
                      decoration: BoxDecoration(
                          color: const Color(0xffb940ff),
                          borderRadius: BorderRadius.circular(3.w)),
                      child: TextView(
                        text: e.title ?? "",
                        style: TextStyle(
                            color: COLOR.white, fontSize: 12.w, height: 1),
                      )).onTap(() {
                    Get.offHome();
                    eventBus.fire(JumpComicsClassifyTagEvent(1, e.tagId ?? 0));
                  }))
              .toList() ??
          [],
    );
  }

  Widget buildChapter() {
    if (comicsInfo.chapterList == null) return const SizedBox.shrink();
    return Column(
      children: [
        Padding(padding: EdgeInsets.only(top: 20.w)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: EdgeInsets.only(left: 14.w)),
            Container(
              width: 4.w,
              height: 17.w,
              color: COLOR.color_B940FF,
            ),
            6.horizontalSpace,
            Expanded(
                child: Text(
              '章节目录',
              style: TextStyle(
                  color: COLOR.hexColor('#fff'),
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: () {
                showComicsChapter();
              },
              child: Row(
                children: [
                  Text(
                    comicsInfo.isEnd == true
                        ? '已完结'
                        : '更新至${comicsInfo.chapterNewNum}话',
                    style: TextStyle(
                        color: COLOR.hexColor('#808080'), fontSize: 12.w),
                  ),
                  Padding(padding: EdgeInsets.only(left: 8.w)),
                  Image.asset(
                    AppImagePath.icon_fans_more,
                    width: 12.w,
                  )
                ],
              ),
            ),
            Padding(padding: EdgeInsets.only(right: 14.w))
          ],
        )
      ],
    );
  }

  Widget buildRecComics() {
    return recComics.isEmpty
        ? const SliverToBoxAdapter()
        : SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
            sliver: SliverGrid.builder(
                itemCount: recComics.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 5.w,
                    mainAxisSpacing: 12.w,
                    childAspectRatio: 119 / 192),
                itemBuilder: (BuildContext context, int index) {
                  return ComicsCell(
                    comics: recComics[index],
                  );
                }));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.color_111,
      body: loading ? const BaseLoadingWidget() : Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
              child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                floating: false,
                snap: false,
                pinned: true,
                expandedHeight: 252.w,
                title: ValueListenableBuilder(
                    valueListenable: showTitle,
                    builder: (context, value, child) {
                      return value
                          ? Text('${comicsInfo.comicsTitle}')
                          : const SizedBox.shrink();
                    }),
                flexibleSpace: FlexibleSpaceBar(
                  centerTitle: true,
                  collapseMode: CollapseMode.pin,
                  background: buildHeader(),
                ),
              ),
              if (comicsInfo.tagList?.isNotEmpty == true) ...[
                10.verticalSpaceFromWidth.sliver,
                buildTags().marginHorizontal(14.w).sliver,
                20.verticalSpaceFromWidth.sliver,
              ],
              buildDesc().sliver,
              buildChapter().sliver,
              SliverToBoxAdapter(
                child: Container(
                  height: 90.w,
                  margin: EdgeInsets.only(left: 14.w, top: 12.w),
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: comicsInfo.chapterList!.length,
                      itemBuilder: (BuildContext context, int index) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Stack(
                              children: [
                                Container(
                                  width: 110.w,
                                  height: 63.w,
                                  margin: EdgeInsets.only(
                                      right: index ==
                                              comicsInfo.chapterList!.length
                                          ? 14
                                          : 8.w),
                                  alignment: Alignment.centerLeft,
                                  clipBehavior: Clip.hardEdge,
                                  decoration: BoxDecoration(
                                      borderRadius: Styles.borderRadius.m),
                                  child: ImageView(
                                    src: comicsInfo
                                            .chapterList![index].coverImg ??
                                        '',
                                    width: 110.w,
                                    height: 63.w,
                                    borderRadius: BorderRadius.circular(4.w),
                                  ),
                                ),
                                comicsInfo.chapterList![index].watchCondition ==
                                        2
                                    ? Positioned(
                                        right: 4.w,
                                        top: 0,
                                        child: Container(
                                          width: 38.w,
                                          height: 18.w,
                                          decoration: BoxDecoration(
                                            borderRadius: Styles
                                                .borderRadius.mDiagonalRight,
                                            color: Styles.color.primaryLight,
                                          ),
                                          child: Center(
                                              child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Image.asset(Assets.iconGold,
                                                  width: 13.w, height: 13.w),
                                              SizedBox(width: 3.w),
                                              Text(
                                                '${comicsInfo.chapterList![index].price}',
                                                style: TextStyle(
                                                  fontSize: Styles.fontSize.xs,
                                                  color: Styles.color.whiteText,
                                                ),
                                              )
                                            ],
                                          )),
                                        ))
                                    : const SizedBox.shrink()
                              ],
                            ),
                            Padding(padding: EdgeInsets.only(top: 8.w)),
                            SizedBox(
                              width: 110.w,
                              child: Text(
                                '${comicsInfo.chapterList![index].chapterTitle}',
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                style: TextStyle(
                                    color: comicsInfo.lastReadChapterId ==
                                            comicsInfo
                                                .chapterList![index].chapterId
                                        ? COLOR.color_B940FF
                                        : COLOR.white,
                                    fontSize: 12.w),
                              ),
                            )
                          ],
                        ).onOpaqueTap(() {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => ComicsChapter(
                                      chapterId: comicsInfo
                                          .chapterList![index].chapterId!,
                                      chapters: comicsInfo.chapterList!,
                                      comicsInfo: comicsInfo)));
                        });
                      }),
                ),
              ),
              // SliverToBoxAdapter(
              //   child: Container(
              //     margin: EdgeInsets.only(left: 14.w, right: 14.w, top: 20.w),
              //     child: InsertAd(
              //       adress: AdPlaceNameEnum.COMMUNITY_INSERT,
              //     ),
              //   ),
              // ),
              buildRecommendTitle().sliver,
              buildRecComics()
            ],
          )),
          Container(
            height: 87.w,
            width: 400.w,
            alignment: Alignment.center,
            color: COLOR.color_111,
            padding: EdgeInsets.only(
                bottom: kIsWeb ? 34 : 0, right: 28.w, left: 28.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: ValueListenableBuilder(
                        valueListenable: isFavorite,
                        builder: (context, value, child) {
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                AppImagePath.comics_fav,
                                width: 20.w,
                                height: 18.w,
                                color: value ? Colors.yellow : Colors.white,
                              ),
                              Padding(padding: EdgeInsets.only(left: 5.w)),
                              Text(
                                '收藏',
                                style: TextStyle(
                                    color: Colors.white, fontSize: 12.w),
                              )
                            ],
                          ).onTap(() {
                            favSubmit();
                          });
                        })),
                30.horizontalSpace,
                Container(
                  width: 230.w,
                  height: 42.w,
                  decoration: BoxDecoration(
                      gradient: const LinearGradient(
                          colors: [
                            Color(0xffd47fff),
                            Color(0xff8911c7),
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight),
                      borderRadius: BorderRadius.circular(22.w)),
                  alignment: Alignment.center,
                  child: Text(
                    comicsInfo.lastReadChapterId != 0 ? '续看' : '开始阅读',
                    style: TextStyle(color: Colors.white, fontSize: 16.w),
                  ),
                ).onTap(() {
                  if (comicsInfo.chapterList!.isEmpty) return;
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ComicsChapter(
                              chapterId: comicsInfo.lastReadChapterId == 0
                                  ? comicsInfo.chapterList![0].chapterId!
                                  : comicsInfo.lastReadChapterId!,
                              chapters: comicsInfo.chapterList!,
                              comicsInfo: comicsInfo,
                              callBack: (v) {
                                // isInBook.value = v;
                                // comicsInfo.isBooking = v;
                              })));
                }),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget buildRecommendTitle() {
    if (recComics.isEmpty) return const SizedBox.shrink();
    return Column(
      children: [
        Padding(padding: EdgeInsets.only(top: 18.w)),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(padding: EdgeInsets.only(left: 14.w)),
            Container(
              width: 4.w,
              height: 17.w,
              color: COLOR.color_B940FF,
            ),
            6.horizontalSpace,
            Expanded(
                child: Text(
              '相似作品',
              style: TextStyle(
                  color: COLOR.hexColor('#fff'),
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600),
            )),
            GestureDetector(
              onTap: () {
                getRecommendData();
              },
              child: Row(
                children: [
                  Text(
                    "换一批",
                    style: TextStyle(
                        color: COLOR.hexColor('#808080'), fontSize: 12.w),
                  ),
                  6.horizontalSpace,
                  Image.asset(
                    AppImagePath.switch_other,
                    width: 12.w,
                  ),
                ],
              ),
            ),
            Padding(padding: EdgeInsets.only(right: 14.w))
          ],
        )
      ],
    );
  }
}
