import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/ad_banner/insert_ad.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/model/message/message_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/logger.dart';
import 'package:nantong_app/utils/utils.dart';

import '../../../generate/app_image_path.dart';

class ChatItemView extends StatelessWidget {
  final MessageModel model;
  final int userId;
  final Function(Key key) keyCallback;

  const ChatItemView({
    Key? key,
    required this.model,
    required this.userId,
    required this.keyCallback,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textWidth = Utils.calculateTextWidth(
        model.content ?? "", TextStyle(fontSize: 12.w), 260.w);
    // 通过 userLogo 判断是否是自己发送的
    final isSelf = model.sendUserId == userId;
    final key = GlobalKey();
    keyCallback(key);
    return SizedBox(
      key: key,
      child: Column(
        key: Key(model.msgId.toString()), // 使用 msgId 作为唯一标识，避免在更新时影响性能
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildDataTimeView(model.createdAt ?? ""),
          18.verticalSpace,
          Row(
            mainAxisAlignment:
                isSelf ? MainAxisAlignment.end : MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (!isSelf)
                ImageView(
                  src: model.sendLogo ?? AppImagePath.avatar,
                  width: 45.w,
                  height: 45.w,
                  borderRadius: BorderRadius.circular(23.w),
                  defaultPlace: AppImagePath.avatar,
                ).onTap(() {
                  Get.toBloggerDetail(userId: model.sendUserId ?? 0);
                }),
              if (!isSelf) 10.horizontalSpace,
              Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  AppBgView(
                    width: textWidth >= 260.w ? 260.w : null,
                    text: model.content,
                    backgroundColor: COLOR.color_1E1E1E,
                    radius: 6.w,
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 11.w),
                    textSize: 12.w,
                    textColor: COLOR.white,
                    textAlign: TextAlign.start,
                  ),
                  if (isSelf) 6.verticalSpace,
                  // Optional read text
                  // if (isSelf)
                  //   TextView(
                  //     text: "已读",
                  //     color: COLOR.color_8D9198,
                  //     fontSize: 10.w,
                  //   ),
                ],
              ),
              if (isSelf) 10.horizontalSpace,
              if (isSelf)
                ImageView(
                  src: model.sendLogo ?? "",
                  width: 45.w,
                  height: 45.w,
                  borderRadius: BorderRadius.circular(23.w),
                  defaultPlace: AppImagePath.avatar,
                ),
            ],
          ),
          30.verticalSpace,
        ],
      ),
    );
  }

  _buildDataTimeView(String dataTime) {
    String date = Utils.dateFmt(
            dataTime, ['yyyy', '-', 'mm', '-', 'dd', ' ', 'HH', ':']) +
        dataTime.substring(14, 16);
    return TextView(
      text: date,
      color: COLOR.color_8D9198,
      fontSize: 10.w,
    );
  }
}
