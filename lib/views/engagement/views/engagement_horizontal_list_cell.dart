import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/model/engagement/engagement_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';

class EngagementHorizontalListCell extends StatelessWidget {
  EngagementModel data;

  EngagementHorizontalListCell({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: <Widget>[
        ImageView(
          src: data.logo ?? '',
          width: 193.w,
          height: 260.w,
          borderRadius: Styles.borderRaidus.xs,
        ),
        Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(4.r),
                bottomRight: Radius.circular(4.r),
              ),
              child: const Image(
                image:
                    AssetImage('assets/engagement/icon_engagement_shadow.png'),
              ),
            )),
        Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Padding(
              padding: EdgeInsets.all(6.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  TextView(
                    text: data.nickName ?? '',
                    color: Colors.white,
                    fontSize: 13.w,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 2.w),
                  Row(
                    children: <Widget>[
                      Image.asset(
                        'assets/engagement/icon_engagement_location.png',
                        width: 8.w,
                        height: 10.w,
                      ),
                      SizedBox(width: 1.w),
                      TextView(
                        text: data.cityName ?? '',
                        color: Colors.white,
                        fontSize: 10.w,
                      ),
                    ],
                  ),
                  SizedBox(height: 1.w),
                  TextView(
                    text: '${data.serviceTags?.join(',')}',
                    color: Colors.white,
                    fontSize: 11.w,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            )),
        Positioned(
          left: 0,
          top: 0,
          right: 0,
          bottom: 0,
          child: Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: data.videoCert == true,
              child: Center(
                child: Image.asset(
                  'assets/engagement/icon_video_play.png',
                  width: 30.w,
                  height: 30.w,
                ),
              )),
        ),
        Positioned(
          top: -2,
          right: 0,
          child: Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              maintainInteractivity: false,
              visible: data.officialCert == true,
              child: Image.asset(
                'assets/engagement/icon_official_certification.png',
                width: 68.w,
                height: 18.w,
              )),
        ),
      ],
    ).marginOnly(right: 8.w).onOpaqueTap(() {
      Get.toEngagementDetail(meetUserId: data.meetUserId ?? 0);
    });
  }
}
