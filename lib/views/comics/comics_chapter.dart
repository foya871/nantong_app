/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-10 18:57:03
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-11 20:10:50
 * @FilePath: /nantong_app/lib/views/comics/comics_chapter.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'dart:async';
import 'dart:math';
import 'dart:ui';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/ad_banner/ad_banner.dart';
import 'package:nantong_app/components/app_bar/app_bar_view.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/comics/comics_chapter_dialog.dart';

import '../../assets/styles.dart';
import '../../components/base_page/base_loading_widget.dart';
import '../../components/common_permission_alert.dart';
import '../../components/diolog/dialog.dart';
import '../../components/easy_toast.dart';
import '../../components/image_view.dart';
import '../../http/service/api_code.dart';
import '../../http/service/api_error_code_wrap.dart';
import '../../http/service/api_service.dart';
import '../../model/advertisements/ad_resp_model.dart';
import '../../model/comics/comics_chapter.dart';
import '../../model/comics/comics_details.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/enum.dart';
import '../../utils/initAdvertisementInfo.dart';
import '../../zservices/user_service.dart';

class ComicsChapter extends StatefulWidget {
  final List<ComicsChapterModel> chapters;
  final int chapterId;
  final ComicsDetailsModel comicsInfo;
  final Function? callBack;
  const ComicsChapter(
      {super.key,
      required this.chapterId,
      required this.chapters,
      required this.comicsInfo,
      this.callBack});

  @override
  State<StatefulWidget> createState() => _ComicsChapter();
}

class _ComicsChapter extends State<ComicsChapter> {
  ComicsChapterModel chapter = ComicsChapterModel.fromJson({});
  bool loading = true;
  int activeIdx = 0;

  double height = 0;
  // ScrollController scrollController = ScrollController();
  final ScrollController _scrollController = ScrollController();
  ValueNotifier<List<ComicsChapterModel>> chapterList = ValueNotifier([]);
  ValueNotifier<bool> isInBook = ValueNotifier(false);
  // ValueNotifier<bool> sort = ValueNotifier(true);
  // ValueNotifier<bool> offset = ValueNotifier(true);
  late List<AdvertisementInfos> ads;
  double scrollTop = 0;
  ValueNotifier<bool> show = ValueNotifier(true);
  final intervalNum = initRuleIntervalNum(AdPlaceNameEnum.HORIZONTAL_LIST_COMICS);

  Future initdata() async {
    final details = await httpInstance.get<ComicsChapterModel>(
        url: '/comics/base/chapterInfo',
        queryMap: {'chapterId': widget.chapterId},
        complete: ComicsChapterModel.fromJson);
    if (details != null) {
      setState(() {
        chapter = details;
        loading = false;
      });
    }
  }

  @override
  void initState() {
    initdata();
    ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.HORIZONTAL_LIST_COMICS);
    activeIdx =
        widget.chapters.indexWhere((v) => v.chapterId == widget.chapterId);
    chapterList.value = widget.chapters;
    height = widget.chapters.length * 72.w;
    isInBook.value = widget.comicsInfo.isBooking!;
    _scrollController.addListener(() {
      if (_scrollController.offset - scrollTop > 0) {
        if (show.value = false) return;
        show.value = false;
      }
      if (_scrollController.offset - scrollTop < 0) {
        if (show.value = true) return;
        show.value = true;
      }
      if (_scrollController.position.pixels ==
          _scrollController.position.maxScrollExtent) {
        show.value = true;
      }
      // Timer.periodic(const Duration(milliseconds: 500), (t) {
      scrollTop = _scrollController.offset;
      //   t.cancel();
      // });
    });
    super.initState();
  }

  @override
  void dispose() {
    // scrollController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  // Future bookSubmit() async {
  //   await httpInstance.post(url: '/comics/book/submit', body: {
  //     'comicsId': widget.comicsInfo.comicsId,
  //     'isInBook': isInBook.value ? false : true
  //   });
  //   isInBook.value = !isInBook.value;
  //   if (widget.callBack != null) {
  //     widget.callBack!(isInBook.value);
  //   }
  // }

  Future chapterBuy() async {
    try {
      await httpInstance.post(url: '/comics/base/tran/pur/comics', body: {
        'chapterId': widget.chapterId,
      });
      initdata();
      Get.find<UserService>().updateAPIAssetsInfo();
    } catch (e) {
      final code = ApiErrorWrap.wrap(e).code ?? 0;
      if (code == ApiCode.goldLack) {
        permission_alert(Get.context!, desc: "余额不足,请前往充值", oktitle: "去充值",
            okAction: () {
          Get.toNamed(Routes.recharge);
        });
      }
    }
  }

  void showComicsChapter() {
    showModalBottomSheet(
        context: context,
        isScrollControlled: true,
        constraints: BoxConstraints(maxHeight: 700.w),
        backgroundColor: COLOR.hexColor("#111111"),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0)),
        builder: (BuildContext context) {
          return ComicsChapterDialog(widget.comicsInfo);
        });
  }

  @override
  Widget build(BuildContext context) {
    print("intervalNum=$intervalNum");
    if (loading) return const BaseLoadingWidget();
    return Scaffold(
      // appBar: AppBarView(title: Container(
      //   alignment: Alignment.center,
      //   width: 170.w,
      //   child: Text(
      //     '${widget.chapters[activeIdx].chapterTitle}',
      //     overflow: TextOverflow.ellipsis,
      //   ),
      // ),),
      body: Flex(
        direction: Axis.vertical,
        children: [
          Expanded(
              child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              SliverAppBar(
                title: Container(
                  alignment: Alignment.center,
                  width: 170.w,
                  child: Text(
                    '${widget.chapters[activeIdx].chapterTitle}',
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                floating: true,
              ),
              chapter.canWatch == true
                  ? SliverList.builder(
                      itemBuilder: (context, index) {
                        if (index == 0) {
                          return Column(
                            children: [
                              _buildAd(),
                              // Container(
                              //   margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.w),
                              //   child: const AdBanner(
                              //       adress: AdPlaceNameEnum
                              //           .HORIZONTAL_LIST_COMICS),
                              // ),
                              ImageView(
                                src: chapter.imgList![index],
                                minHeight: 200.w,
                              ),
                            ],
                          );
                        }
                        if (index == chapter.imgList!.length - 1) {
                          return Column(
                            children: [
                              ImageView(
                                src: chapter.imgList![index],
                                minHeight: 200.w,
                              ),
                              _buildAd(),
                              // Container(
                              //   margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.w),
                              //   child: const AdBanner(
                              //       adress: AdPlaceNameEnum
                              //           .HORIZONTAL_LIST_COMICS),
                              // ),
                            ],
                          );
                        }
                        return ImageView(
                          src: chapter.imgList![index],
                          minHeight: 200.w,
                        ).paddingTop(0.w);
                      },
                      itemCount: chapter.imgList!.length,
                    )
                  : Stack(
                      children: [
                        SizedBox(
                          width: 400.w,
                          child: Image.asset(
                            'assets/comics/de_bg.jpg',
                            width: 400.w,
                          ),
                        ),
                        Positioned.fill(
                            child: BackdropFilter(
                          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                          child: Container(color: Styles.color.transparent),
                        )),
                        chapter.reasonType == 3
                            ? Positioned.fill(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '您还不是全能会员哦，无法观看',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.w,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Text(
                                      '升级VIP畅看所有内容',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16.w,
                                      ),
                                    ).padding(
                                        EdgeInsets.symmetric(vertical: 10.w)),
                                    Container(
                                      width: 164.w,
                                      alignment: Alignment.center,
                                      height: 36.w,
                                      margin: EdgeInsets.only(top: 10.w),
                                      decoration: const BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/comics/novel_gold_bg.png'))),
                                      child: Text(
                                        '开通会员免费观看',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18.w,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ).onOpaqueTap(() {
                                      Get.toNamed(Routes.vip);
                                    })
                                  ],
                                ),
                              )
                            : Positioned.fill(
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      '此章节需要金币购买才能观看',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 18.w,
                                          fontWeight: FontWeight.w600),
                                    ),
                                    Container(
                                      width: 164.w,
                                      alignment: Alignment.center,
                                      height: 36.w,
                                      margin: EdgeInsets.only(top: 10.w),
                                      decoration: const BoxDecoration(
                                          image: DecorationImage(
                                              image: AssetImage(
                                                  'assets/comics/novel_gold_bg.png'))),
                                      child: Text(
                                        '支付${chapter.price}金币观看',
                                        style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 18.w,
                                            fontWeight: FontWeight.w600),
                                      ),
                                    ).onOpaqueTap(() {
                                      chapterBuy();
                                    })
                                  ],
                                ),
                              )
                      ],
                    ).sliver,
            ],
          )),
          ValueListenableBuilder(
              valueListenable: show,
              builder: (context, value, child) {
                return Offstage(
                    offstage: !value,
                    child: Container(
                      height: 84.w,
                      width: 400.w,
                      color: COLOR.color_111,
                      margin: EdgeInsets.only(
                          bottom: kIsWeb ? 34.w : 0, left: 18.w, right: 18.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Container(
                            width: 100.w,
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
                              '上一话',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.w),
                            ),
                          ).onTap(() {
                            //当前章节下标
                            if (activeIdx == 0) {
                              showToast('当前为第一话');
                              return;
                            }
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ComicsChapter(
                                          chapterId: widget
                                              .chapters[activeIdx - 1]
                                              .chapterId!,
                                          chapters: widget.chapters,
                                          comicsInfo: widget.comicsInfo
                                            ..isBooking = isInBook.value,
                                          callBack: (v) {
                                            widget.callBack!(v);
                                          },
                                        )));
                          }),
                          const Spacer(),
                          Container(
                            width: 100.w,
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
                              '目录',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.w),
                            ),
                          ).onTap(() {
                            showComicsChapter();
                          }),
                          const Spacer(),
                          Container(
                            width: 100.w,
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
                              '下一话',
                              style: TextStyle(
                                  color: Colors.white, fontSize: 16.w),
                            ),
                          ).onTap(() {
                            if (activeIdx == widget.chapters.length - 1) {
                              showToast('当前为最后一话');
                              return;
                            }
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (context) => ComicsChapter(
                                          chapterId: widget
                                              .chapters[activeIdx + 1]
                                              .chapterId!,
                                          chapters: widget.chapters,
                                          comicsInfo: widget.comicsInfo
                                            ..isBooking = isInBook.value,
                                          callBack: (v) {
                                            widget.callBack!(v);
                                          },
                                        )));
                          }),
                        ],
                      ),
                    ));
              })
        ],
      ),
    );
  }

  Widget _buildAd() {
    return Container(
      height: ads.length > 2 ? 312.w : 150.w,
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 20.w),
      child: Wrap(
        spacing: 12.w,
        runSpacing: 12.w,
        children: ads
            .sublist(0, min(ads.length, 4))
            .map((e) => ImageView(
                  src: e.adImage ?? "",
                  width: 180.w,
                  height: 150.w,
          borderRadius: BorderRadius.circular(8.r),
                ))
            .toList(),
      ),
    );
  }
}
