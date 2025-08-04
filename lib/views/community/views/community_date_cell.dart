import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_date_model.dart';
import 'package:nantong_app/model/community/community_video_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/community/views/community_date_bottom_cell.dart';
import 'package:nantong_app/views/community/views/community_tag_cell02.dart';

class CommunityDateCell extends StatelessWidget {
  CommunityDateCell({
    super.key,
    required this.data,
    this.isDate = false,
  });

  final CommunityDateModel data;
  final bool? isDate;
  var coverImg = '';
  List<String> texts = [];
  var hasVideo = false;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});

  String _getDefaultCover() {
    if (data.coverImg == null) return '';
    if (data.coverImg!.isEmpty) return '';
    return data.coverImg![0];
  }

  String getPicture() {
    ///普通类型
    if (data.dynamicType != 2) return _getDefaultCover();

    ///视频类型
    if (data.contents == null) return _getDefaultCover();
    if (data.contents!.isEmpty) return _getDefaultCover();

    ///优先取contents里的视频的封面
    final video = data.contents!.firstWhereOrNull((e) => e.type == 2);
    if (video == null || video.video == null) return _getDefaultCover();
    hasVideo = true;
    if (video.video!.coverImg == null) return _getDefaultCover();
    if (video.video!.coverImg!.isEmpty) return _getDefaultCover();
    return video.video!.coverImg!;
  }

  void getContent() {
    if (data.contents != null) {
      texts.clear();
      for (int i = 0; i < data.contents!.length; i++) {
        switch (data.contents![i].type) {
          case 0:
            texts.add(data.contents![i].text ?? '');
            break;

          case 2:
            hasVideo = true;
            break;
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    coverImg = getPicture();
    getContent();
    return data.classifyType == 1
        ? Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              CommunityTagCell02(
                data: data,
              ).marginOnly(left: 14.w, right: 14.w, bottom: 12.w),
              Stack(
                alignment: Alignment.center,
                children: [
                  if (coverImg.isNotEmpty)
                    ImageView(
                      src: coverImg,
                      width: 372.w,
                      height: 490.w,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(5.w),
                        topRight: Radius.circular(5.w),
                      ),
                    ),
                  if (hasVideo)
                    Image.asset(
                      AppImagePath.community_video_play,
                      width: 50.w,
                      height: 50.w,
                    ),
                ],
              ).marginOnly(left: 14.w, right: 14.w),
              Container(
                width: 372.w,
                decoration: BoxDecoration(
                  color: COLOR.color_1F1F1F,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(5.w),
                    bottomRight: Radius.circular(5.w),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Text(
                      Utils.dateFmt(
                          data.checkAt ?? '', ['yyyy', '/', 'mm', '/', 'dd']),
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                        letterSpacing: 1.5,
                      ),
                    ).marginOnly(top: 20.w),
                    Wrap(
                            spacing: 8.w,
                            children: texts.asMap().entries.map((e) {
                              return Text(
                                e.value,
                                style: TextStyle(
                                  color: COLOR.white,
                                  fontSize: 14.w,
                                  letterSpacing: 1.5,
                                  fontFamily: 'SourceHanSerifSC-Light',
                                ),
                              );
                            }).toList())
                        .marginOnly(
                            top: 25.w, left: 20.w, bottom: 25.w, right: 20.w),
                    Text(
                      '✨他他编辑部',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 12.w,
                        letterSpacing: 1.5,
                      ),
                    ).marginOnly(bottom: 20.w),
                  ],
                ),
              ),
              CommunityDateBottomCell(
                data: data,
              ),
              Divider(
                color: COLOR.color_181818,
                thickness: 3.w,
                height: 3.w,
              ).marginOnly(
                top: 20.w,
                bottom: 20.w,
              ),
            ],
          ).onOpaqueTap(() {
            Get.toCommunityDetailNew(dynamicId: data.dynamicId ?? 0);
          })
        : isDate == true
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '— ${data.classifyName} —',
                    style: TextStyle(
                      color: COLOR.color_999999,
                      fontSize: 12.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        data.title ?? '',
                        style: TextStyle(
                          color: COLOR.white,
                          fontSize: 16.w,
                          fontWeight: FontWeight.w600,
                        ),
                      ).marginOnly(left: 14.w, top: 15.w, right: 14.w),
                    ],
                  ),
                  Wrap(
                          spacing: 8.w,
                          children: texts.asMap().entries.map((e) {
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                e.value,
                                style: TextStyle(
                                  color: COLOR.color_999999,
                                  fontSize: 12.w,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList())
                      .marginOnly(left: 14.w, top: 13.w, right: 14.w),
                  CommunityTagCell02(
                    data: data,
                  ).marginOnly(left: 14.w, top: 15.w, right: 14.w),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      if (coverImg.isNotEmpty)
                        ImageView(
                          src: coverImg,
                          width: 372.w,
                          height: 209.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ),
                      if (hasVideo)
                        Image.asset(
                          AppImagePath.community_video_play,
                          width: 50.w,
                          height: 50.w,
                        ),
                    ],
                  ).marginOnly(left: 14.w, top: 15.w, right: 14.w),
                  CommunityDateBottomCell(
                    data: data,
                  ),
                  Divider(
                    color: COLOR.color_181818,
                    thickness: 3.w,
                    height: 3.w,
                  ).marginOnly(
                    top: 20.w,
                    bottom: 20.w,
                  ),
                ],
              ).onOpaqueTap(() {
                Get.toCommunityDetailNew(dynamicId: data.dynamicId ?? 0);
              })
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  CommunityTagCell02(
                    data: data,
                  ).marginOnly(left: 14.w, right: 14.w, bottom: 12.w),
                  Stack(
                    alignment: Alignment.center,
                    children: <Widget>[
                      if (coverImg.isNotEmpty)
                        ImageView(
                          src: coverImg,
                          width: 372.w,
                          height: 209.w,
                          borderRadius: BorderRadius.circular(5.w),
                        ),
                      if (hasVideo)
                        Image.asset(
                          AppImagePath.community_video_play,
                          width: 50.w,
                          height: 50.w,
                        ),
                    ],
                  ).marginOnly(left: 14.w, right: 14.w),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      data.title ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 16.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ).marginOnly(left: 14.w, top: 10.w, right: 14.w),
                  CommunityDateBottomCell(
                    data: data,
                  ),
                  Divider(
                    color: COLOR.color_181818,
                    thickness: 3.w,
                    height: 3.w,
                  ).marginOnly(
                    top: 20.w,
                    bottom: 20.w,
                  ),
                ],
              ).onOpaqueTap(() {
                if (data.classifyType == 6) {
                  Get.toRadioDetail(dynamicId: data.dynamicId ?? 0);
                } else {
                  Get.toCommunityDetailNew(dynamicId: data.dynamicId ?? 0);
                }
              });
  }
}
