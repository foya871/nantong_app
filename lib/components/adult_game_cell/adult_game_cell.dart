import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/adult_game_host_type/adult_game_host_type.dart';
import 'package:nantong_app/model/adult_game_model/adult_game_model.dart';
import 'package:nantong_app/routes/routes.dart';

class AdultGameCell extends StatelessWidget {
  const AdultGameCell({super.key, required this.game});

  final AdultGameModel game;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (game.gameId != null) {
          Get.toGameDetail(game.gameId!);
        }
      },
      child: ClipRRect(
        borderRadius: const BorderRadius.all(Radius.circular(6)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 372 / 186,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned.fill(
                    child: ImageView(
                      src: game.coverPicture ?? '',
                    ),
                  ),
                  Positioned(
                    top: 0,
                    right: 0,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.only(
                          bottomLeft: Radius.circular(6)),
                      child:
                          AdultGameHostTypeView(hostTypes: game.hostType ?? []),
                    ),
                  )
                ],
              ),
            ),
            Container(
              width: double.infinity,
              color: const Color(0xfff1f1f1),
              padding: const EdgeInsets.only(
                  left: 10, right: 10, top: 10, bottom: 8),
              child: Text(
                game.gameName ?? '',
                style: TextStyle(
                    fontSize: 14.w,
                    color: const Color(0xff333333),
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.44.w),
                maxLines: 2,
                textAlign: TextAlign.left,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
