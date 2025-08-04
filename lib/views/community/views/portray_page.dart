import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/modules/picture_list/binding.dart';
import 'package:nantong_app/modules/picture_list/params_filters.dart';
import 'package:nantong_app/modules/picture_list/view.dart';

class PortrayPage extends StatefulWidget {
  const PortrayPage({super.key});

  @override
  State createState() => _PortrayPageState();
}

class _PortrayPageState extends State<PortrayPage> {
  @override
  void initState() {
    super.initState();
    PictureListBindings().dependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            ViewedParams(),
            SortTypeParams(),
          ],
        ).marginOnly(
          left: 14.w,
          right: 14.w,
        ),
        SizedBox(height: 9.w),
        // .marginOnly(left: 14.w, top: 20.w, right: 14.w, bottom: 20.w),
        const Expanded(
          child: PictureListView(),
        ),
      ],
    );
  }
}
