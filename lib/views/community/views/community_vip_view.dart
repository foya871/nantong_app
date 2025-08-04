/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-10-21 16:35:16
 * @LastEditors: ziqi jhzq12345678
 * @LastEditTime: 2024-11-02 17:59:53
 * @FilePath: /nantong_app/lib/src/views/community/views/community_vip_view.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/enum.dart';

class CommunityVipView extends StatelessWidget {
  final int vipType;

  const CommunityVipView({super.key, required this.vipType});

  @override
  Widget build(BuildContext context) {
    return Visibility(
      maintainSize: false,
      maintainAnimation: true,
      maintainState: true,
      maintainInteractivity: false,
      visible: vipType > 0,
      child: getVipTypeToImagePath().isNotEmpty
          ? Image.asset(getVipTypeToImagePath(), width: 66.w, height: 17.w)
              .marginOnly(left: 5.w)
          : const SizedBox.shrink(),
    );
  }

  String getVipTypeToImagePath() {
    String imagePath = '';
    if (vipType == 3) {
      imagePath = AppImagePath.mine_vip_week;
    } else if (vipType == 5) {
      imagePath = AppImagePath.mine_vip_month;
    } else if (vipType == 7) {
      imagePath = AppImagePath.mine_vip_year;
    } else if (vipType == 9) {
      imagePath = AppImagePath.mine_vip_perpetual;
    } else if (vipType == 12) {
      imagePath = AppImagePath.mine_vip_king;
    }
    return imagePath;
  }
}
