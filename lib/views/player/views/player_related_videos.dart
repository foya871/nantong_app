/*
 * @Author: wangdazhuang
 * @Date: 2024-08-21 10:02:47
 * @LastEditTime: 2025-06-10 09:39:54
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/player/views/player_related_videos.dart
 */

import 'package:nantong_app/components/grid_view/heighted_grid_view.dart';
import 'package:nantong_app/components/play_list_cell/play_list_cell.dart';
import 'package:nantong_app/components/short_widget/video_base_cell.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/views/player/all_play_list.dart';

import 'package:nantong_app/views/player/views/player_common_info.dart';
import 'package:nantong_app/views/player/controllers/video_play_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/extension.dart';

class PlayerRelatedVideosWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerRelatedVideosWidget({super.key, required this.vc});

  _buildTitle(String txt) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: 4.w,
          height: 17.w,
          color: COLOR.hexColor('#B940FF'),
        ),
        SizedBox(
          width: 6.w,
        ),
        Text(
          txt,
          style: TextStyle(
              color: COLOR.hexColor("#fff"),
              fontSize: 18.w,
              fontWeight: FontWeight.w600),
        )
      ],
    ).padding(EdgeInsets.only(top: 20.w, left: 14.w));
  }

  Widget _buildPlayListTitle(context) {
    return vc.collects.isEmpty
        ? const SizedBox.shrink()
        : Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _buildTitle('TA的其他合集'),
              Row(
                children: [
                  Text(
                    '${vc.collects.length}个合集',
                    style: TextStyle(
                        color: COLOR.hexColor('#808080'), fontSize: 12.w),
                  ),
                  SizedBox(
                    width: 4.w,
                  ),
                  Image.asset(
                    AppImagePath.collect_more,
                    width: 13.w,
                  )
                ],
              ).onOpaqueTap(() {
                Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => AllPlayList(
                              userId: vc.currentVideo.userId!,
                            )));
                ;
              }).padding(EdgeInsets.only(right: 14.w, top: 18.w)),
            ],
          );
  }

  Widget _buildListView() {
    return SliverToBoxAdapter(
      child: vc.collects.isEmpty
          ? const SizedBox.shrink()
          : Container(
              margin: EdgeInsets.only(top: 15.w, left: 14.w, bottom: 10.w),
              height: 140.w,
              child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: vc.collects.length,
                  itemBuilder: (_, idx) {
                    return PlayListCell(
                      model: vc.collects[idx],
                      haveBg: true,
                    ).marginRight(12.w);
                  })),
    );
  }

  _buildGuessLikes() {
    return SliverPadding(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.w),
        sliver: HeightedGridView.sliver(
            crossAxisCount: 2,
            itemCount: vc.guessLikeItems.length,
            itemBuilder: (_, index) {
              final item = vc.guessLikeItems[index];
              return SizedBox(
                child: VideoBaseCell.small(
                  video: item,
                  onTap: () {
                    vc.fetchVideoDetailByVideoId(item.videoId!);
                  },
                ),
              );
            },
            rowSepratorBuilder: (context, index) => SizedBox(height: 10.w)));
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        PlayerCommonInfoWidget(vc: vc),
        _buildPlayListTitle(context).sliver,
        _buildListView(),
        SliverToBoxAdapter(
          child: _buildTitle("猜你喜欢"),
        ),
        _buildGuessLikes(),
      ],
    );
  }
}
