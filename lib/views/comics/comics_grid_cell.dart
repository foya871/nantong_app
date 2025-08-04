/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-09-26 19:13:05
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-09 14:47:01
 * @FilePath: /nantong_app/lib/views/comics/comics_grid_cell.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/views/comics/comics_details.dart';

import '../../assets/styles.dart';
import '../../components/image_view.dart';
import '../../model/comics/comics_base.dart';
import '../../utils/color.dart';
import '../../utils/utils.dart';

class ComicsCell extends StatefulWidget {
  final double width;
  final double height;
  final ComicsBaseModel comics;
  final bool isDetail;
  final bool isHome;

  const ComicsCell({
    super.key,
    this.width = 119,
    this.height = 162,
    this.isDetail = false,
    this.isHome = false,
    required this.comics,
  });

  @override
  State<StatefulWidget> createState() => _ComicsCell();
}

class _ComicsCell extends State<ComicsCell> {

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // if (widget.isHome) {
        //   showComicsDetail();
        //   return;
        // }
        Navigator.push(
            context,
            MaterialPageRoute(
                builder: (context) => ComicsDetails(
                      comicsId: widget.comics.comicsId ?? 0,
                    )));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: EdgeInsets.only(bottom: 8.w),
            width: widget.width.w,
            height: widget.height.w,
            clipBehavior: Clip.hardEdge,
            decoration: BoxDecoration(
                borderRadius: Styles.borderRadius.s,
                border: Border.all(color: const Color(0xff979797))),
            child: Stack(
              children: [
                Positioned.fill(
                    child: ImageView(
                  src: widget.comics.coverImg ?? "",
                      borderRadius: Styles.borderRadius.s,
                  vertical: true,
                )),
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 24.w,
                      padding: EdgeInsets.symmetric(
                        horizontal: 4.w,
                      ),
                      decoration: BoxDecoration(
                          gradient: const LinearGradient(
                              colors: [Colors.transparent, Color(0x97000000)],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter),
                          borderRadius: BorderRadius.vertical(
                              bottom: Radius.circular(6.w))),
                      child: Row(
                        children: [
                          TextView(
                            text: widget.comics.getUpdateString2,
                            color: Colors.white,
                            fontSize: 10.w,
                          ),
                          const Spacer(),
                          Image.asset(
                            AppImagePath.short_like,
                            width: 10.w,
                            height: 10.w,
                            color: Colors.white,
                          ),
                          2.horizontalSpace,
                          TextView(
                            text: Utils.numFmt(widget.comics.fakeLikes ?? 0),
                            color: Colors.white,
                            fontSize: 10.w,
                          ),
                        ],
                      ),
                    ))
              ],
            ),
          ),
          SizedBox(
            width: widget.width.w,
            child: Text(
              maxLines: 1,
              widget.comics.comicsTitle ?? "",
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: COLOR.hexColor('#fff'), fontSize: 14.w),
            ),
          )
        ],
      ),
    );
  }
}
