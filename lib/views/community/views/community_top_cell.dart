import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/community/views/community_vip_view.dart';

class CommunityTopCell extends StatefulWidget {
  const CommunityTopCell({
    super.key,
    required this.data,
    this.isAttention = false,
  });

  final CommunityModel data;
  final bool? isAttention;

  @override
  State createState() => _CommunityTopCellState();
}

class _CommunityTopCellState extends State<CommunityTopCell> {
  Future communityAttention(int toUserId, bool attention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: attention,
    );
    if (resp) {
      setState(() {
        widget.data.attention = !attention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Row(
          children: <Widget>[
            CircleImage.network(
              widget.data.logo ?? '',
              size: 40.w,
            ).onOpaqueTap(() {
              Get.toBloggerDetail(userId: widget.data.userId ?? 0);
            }),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Text(
                      widget.data.nickName ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    CommunityVipView(
                      vipType: widget.data.vipType ?? 0,
                    ),
                  ],
                ),
                Row(
                  children: <Widget>[
                    if (widget.data.checkAt != null)
                      Text(
                        Utils.dateAgo(widget.data.checkAt ?? ''),
                        style: TextStyle(
                          color: COLOR.color_8D9198,
                          fontSize: 11.w,
                        ),
                      ).marginOnly(right: 10.w),
                    Text(
                      '${Utils.numFmtCh(widget.data.fakeWatchTimes ?? 0)}次浏览',
                      style: TextStyle(
                        color: COLOR.color_8D9198,
                        fontSize: 11.w,
                      ),
                    ),
                  ],
                ).marginOnly(top: 3.w),
              ],
            ).marginOnly(left: 7.w),
          ],
        ),
        Image.asset(
          AppImagePath.community_chat,
          width: 64.w,
          height: 27.w,
        ).onOpaqueTap(() {
          Get.toChat(
              userId: widget.data.userId ?? 0,
              userNickName: widget.data.nickName ?? '');
        }),
      ],
    );
  }
}
