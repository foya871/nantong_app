import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/adult_game_model/game_list_info_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../assets/styles.dart';
import '../../utils/color.dart';
import '../image_view.dart';

class GameCell extends StatelessWidget {
  final GameListInfoModel _game;
  static final smallWidth = 182.w;
  static final smallImageHeight = 104.w;
  static final bigWidth = 372.w;
  static final bigImageHeight = 186.w;

  final BorderRadius? borderRadius;
  final double imageHeight;
  final double? width;
  final bool isHot;
  final VoidCallback? onTap;

  //横版 一行两个，图片高度104，宽度182
  GameCell.small({
    super.key,
    required GameListInfoModel game,
    this.onTap,
    this.isHot = false,
  })  : _game = game,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = smallImageHeight,
        width = smallWidth;

  // 图片高度180 圆角，不显示操作行
  GameCell.big({
    super.key,
    required GameListInfoModel game,
    this.onTap,
    this.isHot = false,
  })  : _game = game,
        borderRadius = Styles.borderRaidus.m,
        imageHeight = bigImageHeight,
        width = bigWidth;

  Widget _buildCover() => ImageView(
        src: _game.coverPicture ?? '',
        width: width,
        height: imageHeight,
        fit: BoxFit.cover,
        borderRadius: borderRadius,
      );

  Widget _buildHot() => Container(
        height: 22.w,
        padding: EdgeInsets.only(left: 8.w, right: 8.w),
        decoration: BoxDecoration(
          color: COLOR.hexColor("#f52443"),
          borderRadius: BorderRadius.circular(22.w),
        ),
        child: Row(
          children: [
            ImageView(
              src: AppImagePath.hot,
              width: 10.w,
              height: 13.w,
            ),
            SizedBox(width: 4.w),
            TextView(
              text: "${_game.buyNum} 人解锁",
              fontSize: 11.w,
              color: Colors.white,
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    final List<Widget> stack = [];
    stack.add(_buildCover());
    if (isHot) {
      stack.add(Positioned(
        top: 4.w,
        left: 4.w,
        child: _buildHot(),
      ));
    }

    return SizedBox(
      width: width,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: stack,
          ),
          SizedBox(height: 10.w),
          TextView(
            text: _game.gameName ?? '',
            fontSize: 14.w,
            maxLines: 2,
            fontWeight: FontWeight.w500,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 4.w),
          TextView(
            text: _game.hostType == 0
                ? "Android_Pc"
                : _game.hostType == 1
                    ? "Android"
                    : "PC",
            fontSize: 12.w,
            maxLines: 1,
            color: COLOR.hexColor("#b940ff"),
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ).onTap(() => Get.toGameDetail(_game.gameId ?? 0));
  }
}
