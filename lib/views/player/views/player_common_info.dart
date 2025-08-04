import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/ad_banner/insert_ad.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/components/easy_button.dart';
import 'package:nantong_app/components/expandable_label.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/player/controllers/video_play_controller.dart';
import 'package:nantong_app/views/player/views/video_progress_download_button.dart';
import 'package:nantong_app/views/videotag/tag_videos.dart';

import '../../../components/short_widget/video_base_cell.dart';
import '../../../generate/app_image_path.dart';
import '../../../utils/utils.dart';
import 'related_video_cell.dart';
import 'serial_bottom_sheet.dart';

class PlayerCommonInfoWidget extends StatelessWidget {
  final VideoPlayController vc;
  const PlayerCommonInfoWidget({super.key, required this.vc});

  _buildVideoTitle() {
    return Text(
      vc.currentVideo.title ?? '',
      textAlign: TextAlign.left,
      style: TextStyle(
        color: Colors.white,
        fontSize: 15.w,
        fontWeight: FontWeight.w500,
      ),
    ).paddingOnly(top: 13.w, left: 14.w, right: 14.w);
  }

  _buildType() {
    var text = vc.currentVideo.videoType == 1
        ? 'VIP'
        : vc.currentVideo.videoType == 2
            ? '${vc.currentVideo.price!.truncate()}金币'
            : '';
    if (text.isEmpty) return const SizedBox.shrink();
    return Container(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2.w),
          border: Border.all(color: COLOR.hexColor('#FEE041'))),
      padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
      child: Text(text,
          style: kTextStyle(COLOR.hexColor("#FEE041"), fontsize: 12)),
    );
  }

  _buildTags() {
    var tags = vc.currentVideo.tagTitles ?? [];
    if (vc.currentVideo.videoSerial == true &&
        vc.serialModel?.tagTitles?.isNotEmpty == true) {
      tags = vc.serialModel?.tagTitles ?? [];
    }
    final mark = vc.currentVideo.mark ?? 1;
    return tags.isEmpty
        ? const SizedBox.shrink()
        : Wrap(
            spacing: 10.w,
            runSpacing: 10.w,
            children: [
              _buildType(),
              ...tags.map(
                (e) => Container(
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.w),
                      border: Border.all(color: COLOR.hexColor('#ACABB1'))),
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.w),
                  child: Text(e,
                      style:
                          kTextStyle(COLOR.hexColor("#CCCBCE"), fontsize: 12)),
                ).onTap(() {
                  Navigator.push(
                    Get.context!,
                    MaterialPageRoute(
                      builder: (BuildContext context) {
                        return TagVideos(
                            mark: mark, tagsTitle: e, videoMark: 1);
                      },
                    ),
                  );
                }),
              )
            ],
          ).marginOnly(top: 10.w, left: 14.w, right: 14.w);
  }

  _buildLogo() {
    return vc.currentVideo.videoId == null
        ? const SizedBox.shrink()
        : Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            height: 40.w,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CircleImage.network(
                  vc.currentVideo.logo!,
                  size: 40.w,
                  onTap: () {
                    Get.toBloggerDetail(userId: vc.currentVideo.userId!);
                  },
                ),
                Expanded(
                    child: SizedBox(
                  height: 40.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(vc.currentVideo.nickName!,
                          style: kTextStyle(COLOR.hexColor("#fff"),
                              fontsize: 14.w, weight: FontWeight.w600)),
                      Text(
                          "${Utils.numFmtCh(vc.currentVideo.fakeWatchNum!)}次播放  ${Utils.dateFmt(vc.currentVideo.createdAt!)}发布",
                          style: kTextStyle(COLOR.hexColor("#A4A4B2"),
                              fontsize: 9.w)),
                    ],
                  ),
                ).paddingOnly(left: 12.w)),
                SizedBox(
                    width: 68.w,
                    height: 26.w,
                    child: Image.asset(
                      vc.currentVideo.attention == true
                          ? AppImagePath.focus_y
                          : AppImagePath.focus,
                    )).onTap(() {
                  vc.focusVideo();
                })
              ],
            ),
          ).marginOnly(top: 15.w);
  }

  _buildOneBtn(
    String title,
    String assname, {
    VoidCallback? tap,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(assname, width: 20.w),
        5.horizontalSpace,
        Text(title, style: kTextStyle(Colors.white, fontsize: 12.w))
      ],
    ).onTap(tap);
  }

  _buildBtns() {
    return Container(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildOneBtn(
              '${vc.currentVideo.fakeFavorites}',
              (vc.currentVideo.favorite ?? false)
                  ? AppImagePath.collect_y
                  : AppImagePath.collect,
              tap: () => vc.favVideo()),
          _buildOneBtn(
              '${vc.currentVideo.fakeLikes}',
              (vc.currentVideo.like ?? false)
                  ? AppImagePath.like_y
                  : AppImagePath.like,
              tap: () => vc.likeVideo()),
          VideoProgressDownloadButton(detail: vc.currentVideo, vc: vc),
          _buildOneBtn("分享领VIP", AppImagePath.share, tap: () => Get.toShare())
        ],
      ).marginHorizontal(15.w).marginTop(10.w),
    );
  }

  _buildAds() {
    return InsertAd(
      adress: AdPlaceNameEnum.PLAY_PAGE,
      height: 120.w,
      margin: EdgeInsets.only(left: 14.w),
    );
  }

  _buildLine() {
    return Container(
      height: 1.w,
      color: COLOR.hexColor("#292A31"),
    ).paddingOnly(top: 10.w);
  }

  ///合集
  _buildOringal() {
    if (vc.currentVideo.videoCollectionList!.isEmpty) {
      return const SizedBox.shrink();
    }
    final videos = vc.currentVideo.videoCollectionList;
    return Column(
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 7.w, vertical: 4.w),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5.w),
                  color: const Color.fromRGBO(66, 55, 101, 0.6)),
              child: Text(
                '合集',
                style:
                    TextStyle(color: COLOR.hexColor('#B940FF'), fontSize: 12.w),
              ),
            ),
            SizedBox(
              width: 8.w,
            ),
            Expanded(
                child: Text(
              '${vc.currentVideo.collectionName}',
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 18.w,
                  fontWeight: FontWeight.w600),
            )),
            Row(
              children: [
                Text(
                  '${vc.currentVideo.videoCollectionNum}个视频',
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
            ).onTap(() {
              //more
              Get.toBloggerCollectionDetail(vc.currentVideo.collectionId!);
            })
          ],
        ).paddingHorizontal(14.w),
        Container(
          height: 130.w,
          margin: EdgeInsets.only(
            top: 16.w,
          ),
          child: ListView.builder(
              itemCount: videos!.length,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 14.w),
              itemBuilder: (context, idx) {
                return Column(
                  children: [
                    Container(
                      width: 165.w,
                      height: 94.w,
                      clipBehavior: Clip.hardEdge,
                      margin: EdgeInsets.only(bottom: 10.w),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.w)),
                      child: ImageView(src: videos[idx].coverImg![0]),
                    ),
                    SizedBox(
                      width: 165.w,
                      child: Text(
                        '${videos[idx].title}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(fontSize: 14.w),
                      ),
                    )
                  ],
                ).marginRight(8.w).onOpaqueTap(() {
                  vc.fetchVideoDetailByVideoId(videos[idx].videoId!);
                });
              }),
        ),
        Container(
          height: 38.w,
          margin: EdgeInsets.only(top: 10.w, left: 14.w),
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.w),
              color: const Color.fromRGBO(57, 57, 57, 0.6)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                vc.currentVideo.favoriteCollection!
                    ? AppImagePath.collect_y
                    : AppImagePath.collect,
                width: 19.w,
              ),
              SizedBox(width: 8.w),
              Text(
                '${vc.currentVideo.favoriteCollection! ? '已' : ''}收藏',
                style: TextStyle(color: Colors.white, fontSize: 14.w),
              )
            ],
          ),
        ).onOpaqueTap(() {
          vc.favCollection(vc.currentVideo.collectionId!);
        })
      ],
    );
  }

  _buildRelatedWorkItems() {
    if (vc.representWorks.isEmpty) {
      return const SizedBox.shrink();
    }
    final isdm = vc.currentVideo.mark != null && vc.currentVideo.mark == 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              isdm ? '相关剧集' : "相关作品",
              textAlign: TextAlign.left,
              style: kTextStyle(COLOR.hexColor("#333"),
                  fontsize: 16.w, weight: FontWeight.w600),
            ),
            isdm
                ? Text("${vc.representWorks.length}部影片",
                    style: kTextStyle(COLOR.color_999999, fontsize: 11.w))
                : Icon(
                    Icons.arrow_forward_ios_outlined,
                    size: 15.w,
                    color: COLOR.hexColor("#999"),
                  )
          ],
        ).onTap(() {
          if (isdm) {
            return;
          }
          Get.toBloggerDetail(userId: vc.currentVideo.userId!);
        }),
        SizedBox(height: 10.w),
        SizedBox(
          height: 145.w,
          child: GridView.builder(
            itemCount: vc.representWorks.length,
            scrollDirection: Axis.horizontal,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 1,
                mainAxisSpacing: 8.w,
                crossAxisSpacing: 0,
                childAspectRatio: 145 / 182),
            itemBuilder: (context, index) {
              final item = vc.representWorks[index];
              return RelatecVideoCell(
                model: item,
                width: 182.w,
                height: 145.w,
              ).onTap(() {
                vc.fetchVideoDetailByVideoId(item.videoId!);
              });
            },
          ),
        ),
      ],
    ).marginOnly(top: 14.w, bottom: 15.w);
  }

  _buildTips() {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.symmetric(vertical: 10.w),
      child: Text.rich(TextSpan(children: [
        TextSpan(
            text: '*部分地区若遇视频无法播放，请尝试切换',
            style: TextStyle(color: Colors.white, fontSize: 12.w)),
        TextSpan(
            text: '移动网络或开VPN',
            style: TextStyle(color: COLOR.hexColor('#B93FFF'), fontSize: 12.w)),
      ])),
    );
  }

  ///剧集
  Widget _buildSerials() {
    final isSerial = vc.currentVideo.videoSerial ?? false;
    if (!isSerial) return const SizedBox.shrink();
    var videos = vc.serialModel?.videos ?? [];
    if (videos.isEmpty) return const SizedBox.shrink();
    // if (videos.length >= 2) videos = videos.sublist(0, 2);
    return Column(
      children: [
        Row(
          children: [
            EasyButton(
              '剧集',
              width: 38.w,
              height: 25.w,
              borderRadius: BorderRadius.circular(4.w),
              backgroundColor: const Color(0xff423765).withValues(alpha: 0.6),
              textStyle: kTextStyle(const Color(0xffb940ff), fontsize: 12.w),
            ),
            10.horizontalSpace,
            Expanded(
                child: TextView(
              text: vc.serialModel?.name ?? '',
              color: Colors.white,
              fontSize: 16.w,
            )),
            5.horizontalSpace,
            TextView(
              text: '${vc.serialModel?.videoNum ?? 0}集',
              color: const Color(0xff808080),
              fontSize: 12.w,
            ),
            3.horizontalSpace,
            Image.asset(AppImagePath.collect_more, width: 13.w)
          ],
        ).baseMarginHorizontal.onTap(() => Get.bottomSheet(SerialBottomSheet(
              model: vc.serialModel!,
              tap: (videoId) {
                ///
                vc.fetchVideoDetailByVideoId(videoId);
              },
            ))),
        10.verticalSpace,
        SizedBox(
          height: 134.w,
          child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 182.w,
                  height: 134.w,
                  child: VideoBaseCell.small(
                    video: videos[index],
                    showBottomBanner: true,
                    isVideoDetailSerial: true,
                    onTap: () {
                      vc.fetchVideoDetailByVideoId(videos[index].videoId!);
                    },
                  ),
                );
              },
              separatorBuilder: (context, index) => 8.horizontalSpace,
              itemCount: videos.length),
        ),
      ],
    );
  }

  bool get _hasSerial => vc.currentVideo.videoSerial ?? false;
  bool get _hasCollection =>
      vc.currentVideo.videoCollectionList?.isNotEmpty ?? false;

  _buildSerilDesc(String intro) {
    final desc = '简介:$intro';
    return LayoutBuilder(
      builder: (context, constraints) {
        return ExpandableLabel(
          text: desc,
          maxWidth: constraints.maxWidth - 28.w,
          textStyle: TextStyle(
            color: const Color(0xff999999),
            fontSize: 13.w,
            height: 1.5,
          ),
        );
      },
    ).paddingHorizontal(14.w);
  }

  bool get _hasDesc =>
      vc.currentVideo.videoSerial == true ||
      vc.currentVideo.desc?.isNotEmpty == true;
  String get _desc {
    if (vc.currentVideo.videoSerial == true) return vc.serialModel?.desc ?? '';
    return vc.currentVideo.desc ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildLogo(),
          _buildVideoTitle(),
          _buildTags(),
          if (_hasDesc) 10.verticalSpace,
          if (_hasDesc) _buildSerilDesc(_desc),
          10.verticalSpace,
          _buildBtns(),
          15.verticalSpace,
          _buildLine(),
          _buildTips(),
          _buildAds(),
          if (_hasSerial) 10.verticalSpace,
          if (_hasSerial) _buildSerials(),
          if (_hasCollection) 10.verticalSpace,
          _buildOringal(),
          _buildRelatedWorkItems(),
        ],
      ),
    );
  }
}
