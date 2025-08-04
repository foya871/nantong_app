import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_date_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

class CommunityDateBottomCell extends StatefulWidget {
  const CommunityDateBottomCell({super.key, required this.data});

  final CommunityDateModel data;

  @override
  State createState() => _CommunityBottomCellState();
}

class _CommunityBottomCellState extends State<CommunityDateBottomCell> {
  Future communityFavorite(int dynamicId, bool isFavorite) async {
    final resp = await Api.communityFavorite(
      dynamicId: dynamicId,
      isFavorite: isFavorite,
    );
    if (resp) {
      setState(() {
        widget.data.isFavorite = !isFavorite;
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
              widget.data.isFavorite == true
                  ? AppImagePath.community_collect_selected
                  : AppImagePath.community_collect_unselected,
              width: 22.w,
              height: 22.w,
            ),
            Text(
              '赞 ${Utils.numFmt(widget.data.realLikes ?? 0)}',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.sp,
              ),
            ).marginOnly(left: 5.w),
          ],
        ).onOpaqueTap(() {
          communityFavorite(
              widget.data.dynamicId ?? 0, widget.data.isFavorite!);
        }),
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_comment,
              width: 22.w,
              height: 22.w,
            ),
            Text(
              '评论',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ),
        Row(
          children: <Widget>[
            Image.asset(
              AppImagePath.community_share,
              width: 22.w,
              height: 22.w,
            ),
            Text(
              '分享',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 5.w),
          ],
        ).onOpaqueTap(() {
          Get.toShare();
        }),
      ],
    ).marginOnly(left: 40.w, top: 15.w, right: 40.w);
  }
}
