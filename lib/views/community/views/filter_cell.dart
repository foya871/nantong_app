import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/community/filter_model.dart';
import 'package:nantong_app/utils/color.dart';

class FilterCell extends StatelessWidget {
  const FilterCell({
    super.key,
    required this.data,
  });

  final FilterModel data;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Text(
          data.name ?? '',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 12.w,
          ),
        ).marginOnly(top: 12.w, bottom: 12.w),
      ],
    );
  }
}
