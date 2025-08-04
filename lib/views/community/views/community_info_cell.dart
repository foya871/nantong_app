import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/env/environment_service.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_info_model.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/mine/game/dialog.dart';

class CommunityInfoCell extends StatelessWidget {
  CommunityInfoCell({
    super.key,
    required this.data,
    required this.community,
    required this.pictures,
    this.isBlack = false,
    this.image,
  });

  final CommunityInfoModel data;
  final CommunityModel community;
  final List<String> pictures;
  final bool? isBlack;
  final String? image;
  var coverImg = '';

  @override
  Widget build(BuildContext context) {
    if (data.dataType == 2) {
      coverImg = data.video?.coverImg ?? '';
    }
    return Container(
      child: data.dataType == 0
          ? Text(
              data.text ?? '',
              style: TextStyle(
                color: isBlack == true ? COLOR.white : COLOR.color_333333,
                fontSize: 14.w,
                height: 1.5,
              ),
            ).marginOnly(bottom: 20.w)
          : data.dataType == 1
              ? ImageView(
                  src: data.image ?? '',
                  fit: BoxFit.contain,
                  borderRadius: BorderRadius.circular((6.w)),
                  clipWidth: 480,
                ).marginOnly(bottom: 20.w).onOpaqueTap(() {
                  Get.toImageViewer(pictures, currentIndex: data.index);
                })
              : Stack(
                  children: <Widget>[
                    ImageView(
                      src: coverImg.isNotEmpty
                          ? coverImg
                          : image == null
                              ? community.coverImg == null
                                  ? ''
                                  : community.coverImg!.isEmpty
                                      ? ""
                                      : community.coverImg![0]
                              : image!,
                      width: double.infinity,
                      height: 218.w,
                      borderRadius: Styles.borderRadius.s,
                    ),
                    Positioned(
                      left: 0,
                      top: 0,
                      right: 0,
                      bottom: 0,
                      child: Center(
                        child: Image.asset(
                          AppImagePath.community_video_play,
                          width: 50.w,
                          height: 50.w,
                        ),
                      ),
                    ),
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Text(
                        Utils.secondsToTime(data.video!.playTime ?? 0),
                        style: TextStyle(
                          fontSize: 12.w,
                          color: COLOR.white,
                        ),
                      ).marginOnly(right: 5.w, bottom: 5.w),
                    ),
                  ],
                ).marginOnly(bottom: 20.w).onOpaqueTap(() {
                  if (data.video == null) return;
                  final video = data.video!;
                  if (video.cdnRes == null) {
                    showToast("视频地址非法！");
                    return;
                  }
                  final id = video.cdnRes!.id ?? '';
                  if (id.isEmpty) {
                    showToast("视频地址非法！");
                    return;
                  }
                  final ww = video.width ?? 0;
                  final w = ww == 0 ? Get.width : ww;

                  final hh = video.height ?? 0;
                  final h = hh == 0 ? Get.height : hh;
                  final asp = w / h;
                  final playPath = Environment.buildAuthPlayUrlString(
                      videoUrl: video.videoUrl, authKey: video.authKey, id: id);
                  Get.toComonVideoPlay(url: playPath, asp: asp);
                }),
    ).marginOnly(left: 14.w, right: 14.w);
  }
}
