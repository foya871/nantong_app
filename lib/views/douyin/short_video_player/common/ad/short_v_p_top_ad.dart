import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../components/ad_banner/rect_ad.dart';
import '../../../../../components/safe_state.dart';
import '../../../../../generate/app_image_path.dart';
import '../../../../../model/advertisements/ad_resp_model.dart';
import '../../../../../utils/enum.dart';
import '../../../../../utils/extension.dart';
import '../../../../../utils/initAdvertisementInfo.dart';

class ShortVPTopAd extends StatefulWidget {
  final double maxHeight;
  const ShortVPTopAd({required this.maxHeight, super.key});
  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<ShortVPTopAd> {
  late final List<AdvertisementInfos> ads;
  static bool _adClosed = false; // 全局
  @override
  void initState() {
    super.initState();
    ads = initSequenceAdvertisementInfo(AdPlaceNameEnum.CORNER_LEVITATE);
  }

  void _onTapClose() => setState(() => _adClosed = true);

  Widget _buildClose() =>
      Image.asset(AppImagePath.short_close_ad, width: 20.w, height: 20.w)
          .onTap(_onTapClose);

  Widget _buildAds() => Container(
        constraints: BoxConstraints(maxHeight: widget.maxHeight),
        child: Wrap(
          spacing: 14.w,
          runSpacing: 14.w,
          children:
              ads.map((e) => RectAd(e, width: 82.w, height: 82.w)).toList(),
        ),
      );

  @override
  Widget build(BuildContext context) => (!_adClosed && ads.isNotEmpty)
      ? Container(
          width: 1.sw,
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 20.w,
            children: [
              _buildClose().centerRight,
              _buildAds(),
            ],
          ),
        )
      : const SizedBox.shrink();
}
