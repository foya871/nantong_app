/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-26 19:13:05
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-10-24 20:15:38
 * @FilePath: /mitao_app/lib/src/components/comics/comics_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../assets/styles.dart';
import '../../components/image_view.dart';
import '../../components/text_view.dart';
import '../../generate/app_image_path.dart';
import '../../http/service/api_service.dart';
import '../../model/comics/comics_base.dart';
import '../../routes/routes.dart';
import '../../utils/color.dart';
import '../../utils/events.dart';
import '../../utils/utils.dart';
import 'comics_details.dart';

class ComicsListCell extends StatefulWidget {
  final double width;
  final double height;
  final ComicsBaseModel comics;
  final int index;
  final bool showTopTag;
  final bool showClassifyTag;
  final bool showLikeBtn;

  const ComicsListCell({
    super.key,
    this.width = 119,
    this.height = 162,
    this.index = 0,
    this.showTopTag = false,
    this.showClassifyTag = false,
    this.showLikeBtn = false,
    required this.comics,
  });

  @override
  State<StatefulWidget> createState() => _ComicsListCell();
}

class _ComicsListCell extends State<ComicsListCell> {
  @override
  void initState() {
    super.initState();
  }

  double getContentTopPadding() {
    if (widget.showTopTag) {
      return 7.w;
    }
    if (widget.showClassifyTag) {
      return 10.w;
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ComicsDetails(
                      comicsId: widget.comics.comicsId ?? 0,
                    )));
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: widget.width.w,
            height: widget.showTopTag ? (widget.height + 7).w : widget.height.w,
            child: Stack(
              children: [
                Positioned(
                    top: widget.showTopTag ? 7.w : 0,
                    child: Container(
                      width: widget.width.w,
                      height: widget.height.w,
                      decoration: BoxDecoration(
                          borderRadius: Styles.borderRadius.s,
                          border: Border.all(color: const Color(0xff979797))),
                      child: ImageView(
                        src: widget.comics.coverImg ?? "",
                        // width: widget.width.w,
                        // height: widget.height.w,
                        borderRadius: Styles.borderRadius.s,
                        vertical: true,
                      ),
                    )),
                if (widget.showTopTag)
                  Positioned(
                      top: 0,
                      left: 0,
                      child: Container(
                        alignment: Alignment.center,
                        padding: EdgeInsets.symmetric(
                            horizontal: 10.w, vertical: 3.w),
                        decoration: BoxDecoration(
                            color: COLOR.color_F52443,
                            borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(12.w),
                                topRight: Radius.circular(12.w),
                                bottomRight: Radius.circular(12.w))),
                        child: TextView(
                          text: "TOP${widget.index + 1}",
                          color: Colors.white,
                          fontSize: 11.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ))
              ],
            ),
          ),
          10.horizontalSpace,
          Expanded(
              child: Container(
            height: widget.showTopTag ? (widget.height + 7).w : widget.height.w,
            padding: EdgeInsets.only(top: getContentTopPadding()),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                TextView(
                  text: widget.comics.comicsTitle ?? "",
                  fontSize: 13.w,
                  fontWeight: FontWeight.w600,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  color: Colors.white,
                ),
                widget.showTopTag
                    ? 5.verticalSpaceFromWidth
                    : 12.verticalSpaceFromWidth,
                TextView(
                  text: widget.comics.info ?? "",
                  fontSize: 10.w,
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  color: COLOR.color_999999,
                ),
                const Spacer(),
                Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      mainAxisSize: MainAxisSize.max,
                      children: [
                        TextView(
                          text:
                              "${Utils.numFmt(widget.comics.fakeLikes ?? 0)}人气",
                          fontSize: 10.w,
                          color: COLOR.color_999999,
                        ),
                        5.verticalSpaceFromWidth,
                        TextView(
                          text: widget.comics.getUpdateString,
                          fontSize: 9.w,
                          color: COLOR.color_999999,
                        ),
                      ],
                    ),
                    8.horizontalSpace,
                    const Spacer(),
                    if (widget.showClassifyTag) _buildTagList()
                  ],
                ),
                // 3.verticalSpaceFromWidth
              ],
            ),
          )),
          if (widget.showLikeBtn) _buildLikeContainer()
        ],
      ),
    );
  }

  Widget _buildLikeContainer() {
    return Container(
        width: 90.w,
        alignment: Alignment.topRight,
        child: Column(
          children: [
            Image.asset(
                (widget.comics.isLike ?? false)
                    ? AppImagePath.short_like_y
                    : AppImagePath.short_like,
                width: 18.w,
                color: (widget.comics.isLike ?? false)
                    ? Colors.yellow
                    : Colors.white),
            4.verticalSpaceFromWidth,
            TextView(
              text: "喜欢",
              fontSize: 12.w,
              color: Colors.white,
            )
          ],
        ).onTap(() {
          likeSubmit(widget.comics.isLike ?? false);
        }));
  }

  // 最多显示2个
  Widget _buildTagList() {
    return Wrap(
      alignment: WrapAlignment.end,
      spacing: 10.w,
      children: ((widget.comics.tagList?.length ?? 0) > 2
                  ? widget.comics.tagList?.sublist(0, 2)
                  : widget.comics.tagList)
              ?.map((e) => Container(
                    height: 20.w,
                    padding: EdgeInsets.symmetric(horizontal: 12.w),
                    decoration: BoxDecoration(
                        color: COLOR.color_B940FF,
                        borderRadius: BorderRadius.circular(2.w)),
                    alignment: Alignment.center,
                    child: TextView(
                      text: e.title ?? "",
                      color: Colors.white,
                      fontSize: 12.w,
                    ),
                  ).onTap(() {
                    Get.offHome();
                    eventBus.fire(JumpComicsClassifyTagEvent(1, e.tagId ?? 0));
                  }))
              .toList() ??
          [],
    );
  }

  Future likeSubmit(bool isLiked) async {
    await httpInstance.post(
        url: '/comics/like/submit',
        body: {'comicsId': widget.comics.comicsId, 'isLike': !isLiked});
    setState(() {
      widget.comics.isLike = !isLiked;
    });
  }
}
