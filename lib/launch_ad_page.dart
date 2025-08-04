import 'dart:async';
import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/safe_state.dart';
import 'package:nantong_app/env/environment_service.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'assets/styles.dart';
import 'components/easy_button.dart';
import 'generate/app_image_path.dart';
import 'model/advertisements/ad_resp_model.dart';
import 'utils/color.dart';

class LaunchAdPage extends StatefulWidget {
  const LaunchAdPage({super.key});
  @override
  State<StatefulWidget> createState() {
    return LaunchAdPageState();
  }
}

class LaunchAdPageState extends SafeState<LaunchAdPage> {
  late Timer _timer;
  int _currentTimer = 5;

  List<AdvertisementInfos> ads = [];

  @override
  void initState() {
    ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.START);
    setState(() {});
    _timer = Timer.periodic(
      const Duration(milliseconds: 1000),
      (timer) {
        if (_currentTimer > 0) {
          setState(() {
            _currentTimer -= 1;
          });
        } else {
          jum2Home.call();
        }
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  Widget _buildAds() {
    if (ads.isEmpty) {
      return Positioned.fill(
        child: Image.asset(
          AppImagePath.splash,
          width: Get.width,
          height: Get.height,
          fit: BoxFit.fill,
        ),
      );
    }
    var itemH = Get.height;
    final adLength = ads.length;
    if (adLength > 1) itemH = (Get.height - 5.w * (adLength - 1)) / adLength;
    final placeHolder =
        adLength == 1 ? AppImagePath.splash : AppImagePath.placeholder;
    return Positioned.fill(
        child: Column(
      children: ads
          .mapIndexed(
            (index, e) => ImageView(
              width: Get.width,
              height: itemH,
              src: ads[index].adImage ?? '',
              fit: BoxFit.fill,
              defaultPlace: placeHolder,
            )
                .onTap(() => kAdjump(ads[index], ads[index].adId))
                .marginBottom(index == adLength - 1 ? 0 : 5.w),
          )
          .toList(),
    ));
  }

  void jum2Home() => Get.offHome();

  Widget _buildBtn() {
    final lineFail = !GetPlatform.isWeb && Environment.androidiOSAPI.isEmpty;
    if (lineFail) return const SizedBox.shrink();
    final txt = _currentTimer > 0 ? '跳过广告($_currentTimer)' : '跳过';
    return Positioned(
      right: 15.w,
      top: kIsWeb ? 25.w : 60.w,
      child: EasyButton(
        txt,
        textStyle: kTextStyle(
          Colors.white,
          fontsize: 16.w,
          weight: FontWeight.bold,
        ),
        height: 35.w,
        borderRadius: BorderRadius.circular(17.5.w),
        backgroundColor: COLOR.transparent.withValues(alpha: 0.6),
        padding: EdgeInsets.symmetric(horizontal: 10.w),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: Get.width,
        height: Get.height,
        child: Stack(
          children: [
            _buildAds(),
            _buildBtn(),
          ],
        ),
      ),
    );
  }
}
