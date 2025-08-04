import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

class CommunityBottomCell extends StatefulWidget {
  const CommunityBottomCell({
    super.key,
    required this.data,
  });

  final CommunityModel data;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityBottomCell> {
  Future communityPraise(int dynamicId, bool isLike) async {
    final resp = await Api.communityPraise(
      dynamicId: dynamicId,
      isLike: isLike,
    );
    if (resp) {
      setState(() {
        widget.data.isLike = !isLike;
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
            Image.asset(
              widget.data.isLike == true
                  ? AppImagePath.community_praise_selected
                  : AppImagePath.community_praise_unselected,
              width: 25.w,
              height: 21.w,
            ),
            Text(
              '赞 ${Utils.numFmt(widget.data.realLikes ?? 0)}',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ).onOpaqueTap(() {
          communityPraise(widget.data.dynamicId ?? 0, widget.data.isLike!);
        }),
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_comment,
              width: 22.w,
              height: 22.w,
            ),
            Text(
              '评论 ${Utils.numFmt(widget.data.commentNum ?? 0)}',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ),
        Container(
          width: 105.w,
          height: 27.w,
          decoration: BoxDecoration(
            color: COLOR.color_30423765,
            borderRadius: BorderRadius.circular(13.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Image.asset(
                AppImagePath.community_share02,
                width: 18.w,
                height: 18.w,
              ),
              Text(
                '分享得会员',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 12.w,
                ),
              ).marginOnly(left: 5.w),
            ],
          ),
        ).onOpaqueTap(() {
          Get.toShare();
        }),
      ],
    );
  }
}
