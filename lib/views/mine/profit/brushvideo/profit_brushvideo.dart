import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/mine/profit/announcement.dart';
import 'package:nantong_app/views/mine/profit/brushvideo/profit_brushvideo_list.dart';
import 'package:nantong_app/views/mine/profit/dynamic/profit_dynamic_list.dart';

import 'package:nantong_app/views/mine/profit/profit_header.dart';

class ProfitBrushVideo extends StatelessWidget {
  const ProfitBrushVideo({super.key});

  @override
  Widget build(Object context) {
    return CustomScrollView(slivers: [
      const Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          ProfitHeader(),
          ProfitAnnouncement(),
        ],
      ).marginBottom(15.w).sliver,
      const ProfitBrushVideoList(),
    ]);
  }
}
