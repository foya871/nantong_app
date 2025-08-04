import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/common_permission_alert.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/user/user_info_model.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/views/community_release_page.dart';

import '../../../model/community/community_topic_model.dart';

class CommunityReleaseView extends StatefulWidget {
  final int? type;
  final CommunityTopicModel? selectedTopicModel;
  const CommunityReleaseView(
      {super.key, this.selectedTopicModel, this.type = 1});

  @override
  State createState() => _CommunityReleaseViewState();
}

class _CommunityReleaseViewState extends State<CommunityReleaseView> {
  final us = Get.find<UserService>();

  UserInfo get user => us.user;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: 0,
      right: 0,
      bottom: widget.type == 1 ? 20.w : 70.w,
      child: Image.asset(
        AppImagePath.community_release,
        width: 140.w,
        height: 40.w,
      ).onOpaqueTap(() {
        showModalBottomSheet(
            context: context,
            builder: (BuildContext context) {
              return Container(
                width: double.infinity,
                height: 169.w,
                decoration: BoxDecoration(
                  color: COLOR.color_111,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(0.w),
                    topRight: Radius.circular(0.w),
                  ),
                ),
                child: Column(
                  children: <Widget>[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: <Widget>[
                        Padding(
                          padding: EdgeInsets.all(14.w),
                          child: SizedBox(width: 14.w),
                        ),
                        Padding(
                          padding: EdgeInsets.all(20.w),
                          child: Image.asset(
                            AppImagePath.community_dialog_close,
                            width: 16.w,
                            height: 16.w,
                          ),
                        ).onOpaqueTap(() {
                          Navigator.pop(context);
                        }),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: <Widget>[
                        Column(
                          children: <Widget>[
                            Image.asset(
                              AppImagePath.community_release_image,
                              width: 50.w,
                              height: 50.w,
                            ),
                            Text(
                              '图文帖子',
                              style: TextStyle(
                                color: COLOR.white,
                                fontSize: 16.w,
                              ),
                            ).marginOnly(top: 12.w),
                          ],
                        ).onOpaqueTap(() {
                          var userId = Get.find<UserService>().user.userId ?? 0;
                          // if (Get.find<UserService>().isVIP == false) {
                          //   permission_alert(
                          //     Get.context!,
                          //     desc: "VIP用户才可以发布哦!",
                          //   );
                          //   return;
                          // }
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CommunityReleasePage(
                                      dataType: 1,
                                      selectedTopicModel:
                                          widget.selectedTopicModel,
                                    )),
                          );
                        }),
                        Column(
                          children: <Widget>[
                            Image.asset(
                              AppImagePath.community_release_video,
                              width: 50.w,
                              height: 50.w,
                            ),
                            Text(
                              '视频帖子',
                              style: TextStyle(
                                color: COLOR.white,
                                fontSize: 16.w,
                                fontWeight: FontWeight.w400,
                              ),
                            ).marginOnly(top: 12.w),
                          ],
                        ).onOpaqueTap(() {
                          // if (Get.find<UserService>().isVIP == false) {
                          //   permission_alert(
                          //     Get.context!,
                          //     desc: "VIP用户才可以发布哦!",
                          //   );
                          //   return;
                          // }
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => CommunityReleasePage(
                                      dataType: 2,
                                      selectedTopicModel:
                                          widget.selectedTopicModel,
                                    )),
                          );
                        }),
                      ],
                    ).marginOnly(left: 70.w, right: 70.w),
                  ],
                ),
              );
            });
      }),
    );
  }
}
