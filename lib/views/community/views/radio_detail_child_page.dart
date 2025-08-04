/*
 * @Author: wdz
 * @Date: 2025-01-21 09:23:04
 * @LastEditTime: 2025-06-26 14:50:14
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/community/views/radio_detail_child_page.dart
 */
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_utils/src/extensions/widget_extensions.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

import '../../../model/community/community_content_model.dart';

class RadioDetailChildPage extends StatelessWidget {
  final CommunityModel data;

  const RadioDetailChildPage({
    super.key,
    required this.data,
  });

  List<CommunityContentModel> get _contents {
    if (data.contents == null) return [];
    if (data.contents?.isEmpty == true) return [];
    return data.contents!;
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          data.title ?? '',
          style: TextStyle(
            color: COLOR.color_333333,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        Row(
          children: <Widget>[
            Text(
              Utils.dateFmt(
                  data.checkAt ?? '', ['yyyy', '年', 'mm', '月', 'dd', '日']),
              style: TextStyle(
                color: COLOR.color_8D9198,
                fontSize: 10.w,
              ),
            ),
            Text(
              '${data.fakeWatchTimes ?? 0}次浏览',
              style: TextStyle(
                color: COLOR.color_8D9198,
                fontSize: 10.w,
              ),
            ).marginOnly(left: 10.w),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: <Widget>[
        _buildTitle().sliver,
        20.verticalSpace.sliver,
        SliverList.builder(
          itemCount: _contents.length,
          itemBuilder: (context, index) {
            final model = _contents[index];
            if (model.type == 0) {
              ///文本
              return TextView(
                      text: model.text ?? '',
                      color: Colors.black,
                      fontSize: 15.w)
                  .marginBottom(10.w);
            } else if (model.type == 3) {
              ///
              if (model.audio != null) {
                return ImageView(
                  src: model.audio!.coverImg ?? '',
                  borderRadius: BorderRadius.circular(10.w),
                ).marginBottom(10.w);
              }
            } else if (model.type == 1) {
              ///
              if (model.images?.isNotEmpty == true) {
                return ImageView(
                  src: model.images!.first,
                  borderRadius: BorderRadius.circular(10.w),
                ).marginBottom(10.w);
              }
            }
          },
        ),
      ],
    ).marginOnly(left: 14.w, right: 14.w);
  }
}
