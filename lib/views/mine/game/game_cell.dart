import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/comics/comics_station.dart';
import 'package:nantong_app/routes/routes.dart';

import '../../../components/image_view.dart';
import '../../../components/text_view.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import '../../../utils/utils.dart';

class GameCell extends StatelessWidget {
  const GameCell({super.key, required this.game});

  final GameResList game;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 372.w,
      height: 240.w,
      child: GestureDetector(
        onTap: () {
          Get.toGameDetail(game.gameId ?? 0);
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Expanded(
                child: ImageView(
              src: game.coverPicture ?? '',
              borderRadius: BorderRadius.circular(8.w),
            )),
            9.verticalSpace,
            TextView(
              text: game.gameName ?? '',
              fontSize: 14.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
              overflow: TextOverflow.ellipsis,
            ),
            4.verticalSpace,
            Row(
              children: [
                TextView(
                  text: "${GameHostType.fromTitle(game.hostType).title} ",
                  fontSize: 12.w,
                  color: COLOR.color_B940FF,
                  overflow: TextOverflow.ellipsis,
                ),
                6.horizontalSpace,
                TextView(
                  text: "${Utils.numFmt(game.buyNum ?? 0)}收藏",
                  fontSize: 12.w,
                  color: COLOR.color_999999,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
