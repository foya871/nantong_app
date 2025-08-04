import 'package:flutter/services.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/generate/app_image_path.dart';

abstract class AppUtils {
  ///复制到粘贴板
  static Future<bool> copyToClipboard(String content) async {
    try {
      if (content.isNotEmpty) {
        await Clipboard.setData(ClipboardData(text: content));
        showToast("复制成功");
        return true;
      }
    } catch (e) {
      return false;
    }
    return false;
  }

  ///获取粘贴板的内容
  static Future<String> paste() async {
    var clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
    return clipboardData?.text ?? '';
  }

  static String getVipTypeToImagePath(int vipType) {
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
    } else if (vipType == 17) {
      imagePath = AppImagePath.mine_vip_anwang;
    }
    return imagePath;
  }

  static String getVipTypeToVipName(int vipType) {
    String vipName = '';
    if (vipType == 1) {
      vipName = "体验卡";
    } else if (vipType == 3) {
      vipName = "周卡会员";
    } else if (vipType == 5) {
      vipName = "月卡会员";
    } else if (vipType == 7) {
      vipName = "年卡会员";
    } else if (vipType == 9) {
      vipName = "永久会员";
    } else if (vipType == 12) {
      vipName = "王者会员";
    } else if (vipType == 15) {
      vipName = "ai游戏会员";
    } else if (vipType == 17) {
      vipName = "暗网会员";
    }
    return vipName;
  }
}
