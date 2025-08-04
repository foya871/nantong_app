/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 09:46:01
 * @LastEditTime: 2025-01-15 11:30:12
 * @LastEditors: ziqi jhzq12345678
 * @Description: 
 * @FilePath: /nantong_app/lib/src/views/player/views/player_tab_widget.dart
 */
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/easy_button.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/player/views/av_change_line_pop.dart';
import 'package:nantong_app/views/player/views/comment_list.dart';
import 'package:nantong_app/views/player/views/player_related_videos.dart';
import 'package:nantong_app/views/player/controllers/video_play_controller.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../components/tab_bar_indicator/easy_fixed_indicator.dart';

class AvplayerTabWidget extends StatelessWidget {
  final VideoPlayController vc;
  const AvplayerTabWidget({super.key, required this.vc});

  _buildTabBoxs(List<String> titles) {
    return Expanded(
      child: TabBarView(
        children: titles
            .map((_) => Container(
                child: _ == "简介"
                    ? PlayerRelatedVideosWidget(vc: vc)
                    : vc.currentVideo.videoId == null
                        ? const SizedBox.shrink()
                        : PlayCommentList(
                            videoId: vc.currentVideo.videoId!,
                            type: CommentTypeEnumValue.player,
                          )))
            .toList(),
      ),
    );
  }

  _buildTabHeaders(List<String> titles) {
    final tabsss = titles.map((e) {
      if (e == '简介') {
        return Tab(text: e);
      }
      return Tab(text: '$e${vc.currentVideo.commentNum}');
    }).toList();

    Widget buildVipImage() {
      var isVip = Get.find<UserService>().isVIP;
      if (isVip || vc.discountModel != null) return const SizedBox.shrink();
      return SizedBox(
        width: 400.w,
        height: 44.w,
        child: Image.asset(AppImagePath.play_vip),
      ).onTap(() {
        Get.toNamed(Routes.vip);
      });
    }

    return Column(
      children: [
        buildVipImage(),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TabBar(
              tabs: tabsss,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
              indicatorSize: TabBarIndicatorSize.label,
              labelPadding: EdgeInsets.only(left: 0, right: 20.w),
              indicator: EasyFixedIndicator(
                  borderRadius: Styles.borderRadius.m,
                  color: COLOR.hexColor("#ffffff"),
                  width: 20.w,
                  height: 4.w),
              labelStyle: TextStyle(
                  color: COLOR.hexColor("#ffffff"),
                  fontSize: 16.w,
                  fontWeight: FontWeight.bold),
              unselectedLabelStyle:
                  TextStyle(color: COLOR.hexColor("#A4A4B2"), fontSize: 16.w),
              indicatorPadding: EdgeInsets.only(bottom: 8.w),
              dividerColor: Colors.black,
            ).paddingLeft(14.w),
            const Expanded(child: SizedBox()),
            EasyButton.child(Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  vc.currentVideo.cdnRes?.line ?? '切换线路',
                  style: kTextStyle(
                    COLOR.hexColor("#fff"),
                    fontsize: 12.w,
                    weight: FontWeight.w500,
                  ),
                ),
                SizedBox(width: 6.w),
                Image.asset(
                  AppImagePath.line,
                  width: 11.w,
                  height: 11.w,
                )
              ],
            )).onOpaqueTap(() {
              Get.bottomSheet(const AvChangeLinePop());
            })
          ],
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // final videoH = 1 / VideoPlayController.aspRatio * Get.width;
    final titles = ["简介", "评价"];
    return Expanded(
      child: DefaultTabController(
        length: titles.length,
        child: Column(
          children: [
            _buildTabHeaders(titles),
            _buildTabBoxs(titles),
          ],
        ),
      ),
    );
  }
}
