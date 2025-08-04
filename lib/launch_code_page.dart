import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/zservices/app_service.dart';
import 'package:qr_flutter/qr_flutter.dart';

class LaunchCodePage extends StatelessWidget {
  final VoidCallback tap;
  const LaunchCodePage({
    super.key,
    required this.tap,
  });

  String get _url => Get.find<AppService>().landUrl;

  Widget _buildTip({required String desc}) {
    return SizedBox(
      width: 372.w,
      child: Row(
        children: [
          Container(
            width: 9.w,
            height: 9.w,
            decoration: BoxDecoration(
                color: const Color(0xffb940ff),
                borderRadius: BorderRadius.circular(4.5.w)),
          ),
          2.horizontalSpace,
          Expanded(
              child: TextView(
            text: desc,
            fontSize: 16.w,
            color: Colors.white,
          )),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(color: COLOR.scaffoldBg),
      alignment: Alignment.center,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 372.w,
            height: 346.w,
            decoration: BoxDecoration(
                color: const Color(0xff1a1a1a),
                borderRadius: BorderRadius.circular(8.w)),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                TextView(
                    text: '截图保存二维码，永不丢失软件!',
                    color: Colors.white,
                    fontSize: 18.w),
                22.verticalSpaceFromWidth,
                QrImageView(
                  data: _url,
                  size: 162.w,
                  backgroundColor: Colors.white,
                ),
                20.verticalSpaceFromWidth,
                Container(
                  width: 302.w,
                  height: 53.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                        image: AssetImage(
                      AppImagePath.btn_bg,
                    )),
                  ),
                  alignment: Alignment.center,
                  child: TextView(
                    text: '最新地址：$_url',
                    color: Colors.white,
                    fontSize: 13.w,
                    textAlign: TextAlign.center,
                    fontWeight: FontWeight.bold,
                  ),
                ).onTap(() => jumpExternalAddress(_url, null)),
              ],
            ),
          ),
          20.verticalSpaceFromWidth,
          _buildTip(desc: '近日风控政策严重，保存二维码即可随时找到本产品官网地址'),
          20.verticalSpaceFromWidth,
          _buildTip(desc: '如安装后遇到无法开启软件，请卸载后重新安装'),
          50.verticalSpaceFromWidth,
          Image.asset(AppImagePath.shoot, width: 216.w, height: 96.w).onTap(tap)
        ],
      ),
    );
  }
}
