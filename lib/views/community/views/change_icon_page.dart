import 'package:android_dynamic_icon/android_dynamic_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/ad_banner/insert_ad.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';

class ChangeIconPage extends StatefulWidget {
  const ChangeIconPage({super.key});

  @override
  State createState() => _ChangeIconPageState();
}

class _ChangeIconPageState extends State<ChangeIconPage> {
  final _androidDynamicIconPlugin = AndroidDynamicIcon();

  @override
  void initState() {
    AndroidDynamicIcon.initialize(
        classNames: ['MainActivity', 'IconOne', 'IconTwo']);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dynamic App Icon'),
      ),
      body: Column(
        children: <Widget>[
          TextView(
            text: 'IconOne',
            color: COLOR.hexColor('#333333'),
            fontSize: 14.w,
          ).onOpaqueTap(() async {
            await _androidDynamicIconPlugin
                .changeIcon(classNames: ['IconOne', '']);
          }),
        ],
      ),
    );
  }
}
