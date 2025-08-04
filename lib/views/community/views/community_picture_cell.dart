import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/model/community/community_video_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class CommunityPictureCell extends StatelessWidget {
  CommunityPictureCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;
  late CommunityVideoModel videoBean = CommunityVideoModel.fromJson({});
  late List<String> images = [];
  late int totalNum = 0;
  late int lastNum = 0;
  late bool hasVideo = false;

  void setPicture() {
    if (data.dynamicType == 2) {
      if (data.contents != null) {
        for (int i = 0; i < data.contents!.length; i++) {
          switch (data.contents![i].type) {
            case 2:
              videoBean = data.contents![i].video!;
              hasVideo = true;
              if (videoBean.coverImg != null && videoBean.coverImg != '') {
                images.add(videoBean.coverImg ?? '');
              } else {
                if (data.coverImg != null && data.coverImg!.isNotEmpty) {
                  images.add(data.coverImg![0]);
                }
              }
              break;
          }
        }
      }
    } else {
      data.coverImg ??= [];
      if (data.coverImg != null) {
        images.addAll(data.coverImg!);
        if (images.length > 9) {
          totalNum = images.length;
          lastNum = totalNum - 9;
          images = images.sublist(0, 9);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    setPicture();
    return images.isNotEmpty
        ? images.length == 1
            ? Stack(
                children: <Widget>[
                  ImageView(
                    src: images[0] ?? '',
                    fit: BoxFit.contain,
                    borderRadius: BorderRadius.circular((6.w)),
                  ),
                  if (hasVideo)
                    Positioned(
                        top: 0,
                        left: 0,
                        bottom: 0,
                        right: 0,
                        child: Center(
                          child: Image.asset(
                            AppImagePath.community_video_play,
                            width: 50.w,
                            height: 50.w,
                          ),
                        )),
                ],
              ).paddingBottom(10.w)
            : images.length == 2
                ? Wrap(
                    spacing: 8.w,
                    children: images.asMap().entries.map((e) {
                      return ImageView(
                        src: e.value,
                        width: 182.w,
                        height: 182.w,
                        borderRadius: BorderRadius.circular((6.w)),
                      );
                    }).toList())
                : images.length == 3
                    ? Wrap(
                        spacing: 8.w,
                        children: images.asMap().entries.map((e) {
                          return ImageView(
                            src: e.value,
                            width: 118.w,
                            height: 118.w,
                            borderRadius: BorderRadius.circular((6.w)),
                          );
                        }).toList())
                    : images.length == 4
                        ? Wrap(
                            spacing: 8.w,
                            runSpacing: 8.w,
                            children: images.asMap().entries.map((e) {
                              return ImageView(
                                src: e.value,
                                width: 182.w,
                                height: 182.w,
                                borderRadius: BorderRadius.circular((6.w)),
                              );
                            }).toList())
                        : Wrap(
                                spacing: 8.w,
                                runSpacing: 8.w,
                                children: images.asMap().entries.map((e) {
                                  return e.key == images.length - 1
                                      ? Stack(
                                          children: <Widget>[
                                            ImageView(
                                              src: e.value,
                                              width: 118.w,
                                              height: 118.w,
                                              borderRadius:
                                                  BorderRadius.circular((6.w)),
                                            ),
                                            lastNum > 0
                                                ? Positioned(
                                                    bottom: 5,
                                                    right: 5,
                                                    child: Container(
                                                      width: 45.w,
                                                      height: 20.w,
                                                      decoration: BoxDecoration(
                                                        color: COLOR.hexColor(
                                                            '#4D000000'),
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(
                                                                    (15.w)),
                                                      ),
                                                      child: Center(
                                                        child: TextView(
                                                          text: '+$lastNum',
                                                          color: Colors.white,
                                                          fontSize: 12.w,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                : const SizedBox.shrink(),
                                          ],
                                        )
                                      : ImageView(
                                          src: e.value,
                                          width: 118.w,
                                          height: 118.w,
                                          borderRadius:
                                              BorderRadius.circular((6.w)),
                                        );
                                }).toList())
                            .paddingBottom(10.w)
        : const SizedBox.shrink();
  }
}
