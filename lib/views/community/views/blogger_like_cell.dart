import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/circle_image.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/blogger_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class BloggerLikeCell extends StatefulWidget {
  const BloggerLikeCell({
    super.key,
    required this.data,
  });

  final BloggerModel data;

  @override
  State createState() {
    return _BloggerLikeCellState();
  }
}

class _BloggerLikeCellState extends State<BloggerLikeCell> {
  Future communityAttention(int toUserId, bool isAttention) async {
    final resp = await Api.communityAttention(
      toUserId: toUserId,
      isAttention: isAttention,
    );
    if (resp) {
      setState(() {
        widget.data.isAttention = !isAttention;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Expanded(
          child: Row(
            children: <Widget>[
              CircleImage.network(
                widget.data.logo ?? '',
                size: 44.w,
              ).onOpaqueTap(() {
                Get.toBloggerDetail(userId: widget.data.userId ?? 0);
              }),
              Expanded(
                child: Text(
                  widget.data.nickName ?? '',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 12.w,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).marginOnly(left: 8.w),
              ),
            ],
          ),
        ),
        Image.asset(
          widget.data.isAttention == true
              ? AppImagePath.blogger_attention
              : AppImagePath.blogger_attention_no,
          width: 64.w,
          height: 27.w,
        ).onOpaqueTap(() {
          communityAttention(widget.data.userId ?? 0, widget.data.isAttention!);
        }),
      ],
    ).marginOnly(bottom: 15.w);
  }
}
