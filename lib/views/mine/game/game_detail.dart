import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../../components/app_bar/extend_transparent_app_bar.dart';
import '../../../components/base_page/base_loading_widget.dart';
import '../../../components/image_view.dart';
import '../../../utils/color.dart';
import '../../../utils/enum.dart';
import 'game_detail_controller.dart';

class GameDetailPage extends GetView<GameDetailController> {
  const GameDetailPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: COLOR.color_111,
        extendBodyBehindAppBar: true,
        appBar: ExtendTransparentAppBar(
          backColor: COLOR.white,
          // iconSize: 16.w,
        ),
        body: Obx(() {
          if (controller.loading.value) {
            return const BaseLoadingWidget();
          }
          return Column(
            children: [
              Stack(
                children: [
                  ImageView(
                    src: controller.detail.value.coverPicture ?? '',
                    width: 1.sw,
                    height: 220.w,
                  ),
                  // // 高斯模糊 + 半透明遮罩
                  // Positioned.fill(
                  //   child: BackdropFilter(
                  //     filter: ImageFilter.blur(sigmaX: 2, sigmaY: 0),
                  //     child: Container(color: Colors.transparent),
                  //   ),
                  // ),
                  Positioned(
                      right: 10,
                      bottom: 10,
                      child: Container(
                        width: 80.w,
                        height: 34.w,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: COLOR.color_B940FF,
                            borderRadius: BorderRadius.circular(20.w)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(AppImagePath.comics_fav, width: 22.w,),
                            TextView(
                              text: controller.detail.value.isLike == false
                                  ? "收藏"
                                  : "已收藏",
                              color: Colors.white,
                              fontSize: 14.w,
                            )
                          ],
                        ),
                      ).onTap(()=> controller.submitLike()))
                ],
              ),
              14.verticalSpace,
              Expanded(
                child: SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTitle(),
                      10.verticalSpace,
                      _buildImageList(),
                    ],
                  ).paddingHorizontal(14.w),
                ),
              ),
              15.verticalSpace,
              SizedBox(
                height: 60.w,
                width: double.infinity,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: controller.detail.value.isLock == false
                      ? [..._buildUnlockedBottom()]
                      : [..._buildLockBottom()],
                  // children: [
                  //   _buyGameButton(controller.game),
                  //   // controller.game. _buyCodeButton
                  // ],
                ),
              ),
              15.verticalSpace
            ],
          );
        }));
  }

  _buildTitle() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextView(
          text: controller.detail.value.gameName ?? "",
          fontSize: 18.w,
          color: COLOR.white,
          fontWeight: FontWeight.w500,
        ),
        18.verticalSpaceFromWidth,
        Row(
          children: [
            Container(
              width: 4.w,
              height: 17.w,
              color: COLOR.color_B940FF,
            ),
            5.horizontalSpace,
            TextView(
              text: '游戏简介',
              fontSize: 18.w,
              color: COLOR.white,
              fontWeight: FontWeight.w500,
            ),
            10.horizontalSpace,
            TextView(
              text:
                  '${controller.detail.value.gameLastVersion}版本  ${GameHostType.fromTitle(controller.detail.value.hostType).title}',
              style: TextStyle( fontSize: 12.w, color: COLOR.color_B940FF),
            ),
          ],
        ),
        6.verticalSpace,
        TextView(
          text: controller.detail.value.gameIntroduction ?? "",
          fontSize: 13.w,
          color: COLOR.color_999999,
          fontWeight: FontWeight.w500,
        ),
      ],
    );
  }

  _buildImageList() {
    final list = controller.detail.value.publicityList ?? [];
    return Column(
      children: List.generate(list.length, (index) {
        final item = list[index];
        return ImageView(
          src: item,
          // height: 195.w,
          width: 1.sw,
        );
      }),
    );
  }

  List<Widget> _buildLockBottom() {
    return [
      Container(
        height: 42.w,
        width: 372.w,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: COLOR.color_B940FF,
          borderRadius: BorderRadius.circular(21.w),
        ),
        child: TextView(
          text: controller.buttonText,
          fontWeight: FontWeight.w500,
          fontSize: 14.w,
          color: COLOR.white,
        ),
      ).onOpaqueTap(controller.unlockGame),
      10.verticalSpaceFromWidth,
      // TextView(
      //   text: '查看作弊码',
      //   fontSize: 16.w,
      //   color: COLOR.color_B940FF,
      //   fontWeight: FontWeight.w500,
      //   decoration: TextDecoration.underline,
      //   decorationColor: COLOR.color_B940FF,
      // ).onTap(() {}),
    ];
  }

  List<Widget> _buildUnlockedBottom() {
    return [
      Row(
        children: [
          14.horizontalSpace,
          if (controller.detail.value.hostType == 0 ||
              controller.detail.value.hostType == 1)
            Container(
              width: 180.w,
              height: 42.w,
              decoration: BoxDecoration(
                  color: COLOR.color_B940FF,
                  borderRadius: BorderRadius.circular(22.w)),
              alignment: Alignment.center,
              child: TextView(
                text: "安卓链接",
                fontWeight: FontWeight.w500,
                fontSize: 14.w,
                color: COLOR.white,
              ),
            ).onTap(() {
              Clipboard.setData(
                  ClipboardData(text: controller.detail.value.androidUrl));
              SmartDialog.showToast('复制成功', alignment: Alignment.center);
            }),
          if (controller.detail.value.hostType == 0) const Spacer(),
          if (controller.detail.value.hostType == 0 ||
              controller.detail.value.hostType == 2)
            Container(
              width: 180.w,
              height: 42.w,
              decoration: BoxDecoration(
                  color: COLOR.color_B940FF,
                  borderRadius: BorderRadius.circular(22.w)),
              alignment: Alignment.center,
              child: TextView(
                text: "PC链接",
                fontWeight: FontWeight.w500,
                fontSize: 14.w,
                color: COLOR.white,
              ),
            ).onTap(() {
              Clipboard.setData(
                  ClipboardData(text: controller.detail.value.pcUrl));
              SmartDialog.showToast('复制成功', alignment: Alignment.center);
            }),
          14.horizontalSpace
        ],
      ),
      // _viewGameCode()
    ];
  }
}
