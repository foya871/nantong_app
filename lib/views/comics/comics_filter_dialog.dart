import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/classify/tag_list_model.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../components/diolog/dialog.dart';
import '../../components/text_view.dart';
import '../../utils/color.dart';

class ComicsFilterDialog extends StatefulWidget {
  const ComicsFilterDialog(this.showTagList, this.tagIds, this.callback,
      {super.key});

  final List<TagListModel> showTagList;
  final List<int> tagIds;
  final FutureOrValueCallback2<List<TagListModel>, List<int>, void> callback;

  @override
  State<StatefulWidget> createState() => _ComicsFilterDialogState();
}

class _ComicsFilterDialogState extends State<ComicsFilterDialog> {
  List<TagListModel> selectTagList = [];
  List<int> selectTagIds = [];

  @override
  void initState() {
    super.initState();
    selectTagList.addAll(widget.showTagList);
    selectTagIds.addAll(widget.tagIds);
  }

  void resetTag() {
    setState(() {
      selectTagIds.clear();
      for (var e in widget.showTagList) {
        if (!selectTagIds.contains(e.tagId) && e.title != '全部') {
          e.rankNum = 0;
        }
      }
    });
  }

  void onSelectTab(TagListModel tag, int index) {
    if (index == 0) {
      resetTag();
    } else {
      if (selectTagIds.contains(tag.tagId ?? 0)) {
        selectTagIds.remove(tag.tagId ?? 0);
        for (var e in widget.showTagList) {
          if (!selectTagIds.contains(e.tagId) && !e.isAll) {
            e.rankNum = 0;
          }
        }
      } else {
        if (selectTagIds.length >= 4) {
          showToast("最多选中4个标签");
        } else {
          selectTagIds.add(tag.tagId ?? 0);
          tag.rankNum = selectTagIds.length;
        }
      }
      setState(() {});
    }
  }

  List<TagListModel> get sortedList => widget.showTagList.sorted((a, b) {
        int compareRank = b.rankNum.compareTo(a.rankNum); // field1倒序
        if (compareRank != 0) return compareRank;
        return a.sortNum!.compareTo(b.sortNum!); // field2正序
      });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: COLOR.transparent,
      body: Material(
        color: COLOR.transparent,
        child: AnimatedPadding(
          // 使用AnimatedPadding来控制显示和隐藏动画
          padding: MediaQuery.of(context).viewInsets,
          // 控制初始隐藏状态
          duration: const Duration(milliseconds: 300),
          // 动画时长
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: [
              Expanded(
                child: Container(
                  color: COLOR.black.withOpacity(0.4),
                  width: 98.w,
                  height: Get.height,
                ).onTap(() {
                  Get.back();
                }),
              ),
              Container(
                width: 302.w,
                // 宽度
                height: MediaQuery.of(context).size.height,
                // 高度，根据需要调整
                padding: EdgeInsets.only(left: 20.w, top: kIsWeb ? 15 : 44.w),
                color: const Color(0xff343439),
                // 背景颜色
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    Row(
                      children: [
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            '筛选（可多选）',
                            style: TextStyle(
                              color: COLOR.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 18.w,
                            ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          width: 48.w,
                          height: 30.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: COLOR.color_B940FF,
                              borderRadius: BorderRadius.circular(4.r)),
                          child: TextView(
                            text: "重置",
                            fontSize: 13.w,
                            color: Colors.white,
                          ),
                        ).onTap(() {
                          resetTag();
                        }),
                        12.horizontalSpace,
                        Container(
                          width: 48.w,
                          height: 30.w,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                              color: COLOR.color_B940FF,
                              borderRadius: BorderRadius.circular(4.r)),
                          child: TextView(
                            text: "筛选",
                            fontSize: 13.w,
                            color: Colors.white,
                          ),
                        ).onTap(() {
                          Get.back();
                          widget.callback.call(sortedList, selectTagIds);
                        }),
                        12.horizontalSpace,
                      ],
                    ).marginBottom(4.w),
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: 20.w,
                        height: 3.w,
                        decoration: BoxDecoration(
                            color: COLOR.hexColor("#B940FF"),
                            borderRadius: BorderRadius.circular(3.r)),
                      ),
                    ),
                    30.verticalSpaceFromWidth,
                    Wrap(
                      spacing: 12.w,
                      runSpacing: 12.w,
                      children: widget.showTagList.mapIndexed((index, e) {
                        return Builder(builder: (context) {
                          bool isSelect = selectTagIds.contains(e.tagId) ||
                              (selectTagIds.isEmpty && index == 0);
                          return Container(
                            alignment: Alignment.center,
                            width: 82.w,
                            height: 38.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8.w),
                              color: isSelect
                                  ? COLOR.color_B940FF
                                  : const Color(0xff292933),
                            ),
                            child: Text(
                              e.title ?? "",
                              style: TextStyle(
                                color: COLOR.white,
                                fontSize: 13.w,
                                fontWeight: isSelect ? FontWeight.bold : null,
                              ),
                            ),
                          ).onTap(() {
                            onSelectTab(e, index);
                          });
                        });
                      }).toList(),
                    ),
                    30.verticalSpaceFromWidth,
                  ],
                )),
              )
            ],
          ),
        ),
      ),
    );
  }
}

showComicsFilterDialog(BuildContext context, List<TagListModel> showTagList,
    List<int> tagIds, FutureOrValueCallback2 callBack) {
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return ComicsFilterDialog(showTagList, tagIds, callBack);
    },
  );
}
