import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../assets/assets.dart';
import '../../assets/styles.dart';
import '../../components/custom_switch_button.dart';
import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../model/comics/comics_chapter.dart';
import '../../model/comics/comics_details.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';
import 'comics_chapter.dart';

class ComicsChapterDialog extends StatefulWidget {
  const ComicsChapterDialog(this.comicsInfo, {super.key});

  final ComicsDetailsModel comicsInfo;

  @override
  State<StatefulWidget> createState() => _ComicsChapterDialogState();
}

class _ComicsChapterDialogState extends State<ComicsChapterDialog> {
  ScrollController scrollController = ScrollController();
  late List<ComicsChapterModel> chapterList;
  ValueNotifier<bool> offset = ValueNotifier(true);
  RxBool sort = true.obs;
  double height = 0;

  @override
  void initState() {
    super.initState();
    chapterList = widget.comicsInfo.chapterList ?? [];
    height = chapterList.length * 72.w;
    scrollController.addListener(() {
      if (scrollController.offset < 100.w) {
        offset.value = true;
      }
      if (scrollController.offset > height - 600.w) {
        offset.value = false;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          width: Get.width,
          height: 749.w,
          child: Stack(
            children: [
              Flex(
                direction: Axis.vertical,
                children: [
                  _buildDialogTitle(),
                  _buildDialogInfo(),
                  Expanded(
                      child: ListView.builder(
                          padding: EdgeInsets.only(bottom: 34.w),
                          controller: scrollController,
                          itemCount: chapterList.length,
                          itemExtent: 72.w,
                          itemBuilder: (context, index) {
                            return _buildDialogListItem(
                                chapterList[index], index);
                          })),
                ],
              )
            ],
          ),
        ),
        Positioned(
            right: 25.w,
            bottom: 152.w,
            child: Image.asset(
              AppImagePath.ic_active,
              width: 36.w,
              height: 36.w,
            ).onTap(() {
              if (widget.comicsInfo.lastReadChapterId == 0) return;
              var idx = chapterList.indexWhere(
                  (v) => v.chapterId == widget.comicsInfo.lastReadChapterId);
              var height = 72 * idx;
              scrollController.jumpTo(height.w);
            })),
        ValueListenableBuilder(
            valueListenable: offset,
            builder: (context, value, child) {
              return Positioned(
                  right: 25.w,
                  bottom: 100.w,
                  child: Image.asset(
                    value
                        ? AppImagePath.ic_bottom
                        : AppImagePath.ic_top,
                    width: 36.w,
                    height: 36.w,
                  ).onTap(() {
                    if (value) {
                      scrollController.jumpToBottomIfNecessary();
                    } else {
                      scrollController.jumpTo(0);
                    }
                  }));
            })
      ],
    );
  }

  Widget _buildDialogTitle() {
    return SizedBox(
      width: 400.w,
      height: 57.w,
      child: Stack(
        children: [
          Center(
            child: TextView(
              text: '全部章节',
              fontSize: 18.w,
              fontWeight: FontWeight.w600,
              color: COLOR.hexColor('#fff'),
            ),
          ),
          Positioned(
              right: 13.w,
              top: 15.w,
              child: Padding(
                padding: EdgeInsets.all(5.w),
                child: Image.asset(AppImagePath.icons_ic_close_white,
                    width: 14.w, height: 14.w),
              ).onTap(() {
                Navigator.pop(context);
              }))
        ],
      ),
    );
  }

  Widget _buildDialogInfo() {
    return Container(
      height: 26.w,
      margin: EdgeInsets.only(bottom: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            widget.comicsInfo.getUpdateString,
            style: TextStyle(color: COLOR.hexColor('#fff'), fontSize: 12.w),
          ),
          Obx((){
            return CustomSwitchButton(
              value: sort.value,
              onChanged: (value) {
                sort.value = !value;
                setState(() {
                  chapterList = [...chapterList.reversed];
                });
              },
            );
          })
        ],
      ),
    );
  }

  Widget _buildDialogListItem(ComicsChapterModel item, int index) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 14.w, vertical: 5.w),
      height: 62.w,
      child: Row(
        children: [
          Stack(
            children: [
              Container(
                width: 111.w,
                height: 62.w,
                clipBehavior: Clip.hardEdge,
                decoration:
                    BoxDecoration(borderRadius: BorderRadius.circular(8.w)),
                child: ImageView(src: item.coverImg ?? ""),
              ),
              widget.comicsInfo.chapterList![index].watchCondition == 2
                  ? Positioned(
                      right: 0.w,
                      top: 0,
                      child: Container(
                        width: 38.w,
                        height: 18.w,
                        decoration: BoxDecoration(
                          borderRadius: Styles.borderRadius.mDiagonalRight,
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
                              '${widget.comicsInfo.chapterList![index].price}',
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
          Padding(padding: EdgeInsets.only(left: 6.w)),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(
                width: 240.w,
                child: Row(
                  children: [
                    SizedBox(
                      width: 220.w,
                      child: TextView(
                          text: '${item.chapterTitle}',
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                          color: item.chapterId ==
                                  widget.comicsInfo.lastReadChapterId
                              ? COLOR.color_B940FF
                              : COLOR.hexColor('#fff'),
                          fontSize: 12.w),
                    ),
                    Padding(padding: EdgeInsets.only(right: 4.w)),
                    item.chapterId == widget.comicsInfo.lastReadChapterId
                        ? Image.asset(AppImagePath.ic_position,
                            width: 10.w, color: COLOR.color_B940FF,)
                        : const SizedBox.shrink()
                  ],
                ),
              ),
              TextView(
                  text: Utils.dateFmt('${item.createdAt}'),
                  color: COLOR.hexColor('#999999'),
                  fontSize: 10.w)
            ],
          )
        ],
      ),
    ).onOpaqueTap(() {
      Navigator.pop(context);
      Navigator.push(
          context,
          MaterialPageRoute(
              builder: (context) => ComicsChapter(
                    chapterId: item.chapterId!,
                    chapters: widget.comicsInfo.chapterList!,
                    comicsInfo: widget.comicsInfo,
                  )));
    });
  }
}
