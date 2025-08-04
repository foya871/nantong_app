/*
 * @Author: ziqi jhzq12345678
 * @Date: 2024-08-28 10:02:57
 * @LastEditors: wdz
 * @LastEditTime: 2025-06-24 19:46:11
 * @FilePath: /nantong_app/lib/components/announcement/announcement.dart
 * @Description: 这是默认设置,请设置`customMade`, 打开koroFileHeader查看配置 进行设置: https://github.com/OBKoro1/koro1FileHeader/wiki/%E9%85%8D%E7%BD%AE
 */

import 'dart:ui';

import 'package:collection/collection.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';
import '../../http/api/api.dart';
import '../../http/service/api_service.dart';
import '../../http/service/http_service.dart';
import '../../model/advertisements/ad_resp_model.dart';
import '../../model/advertisements/app_update.dart';
import '../../model/announcement/announcement.dart';
import '../../utils/enum.dart';
import '../../utils/logger.dart';
import 'notice_box.dart';
import 'open_screen_ads.dart';
import 'version_update_box.dart';
import 'vertical_group_ads.dart';

///作为安卓更新用的
Future<String?> fetchLandMarkURL() async {
  try {
    final result = await Api.getShareLink();
    if (result != null && result.url?.isNotEmpty == true) {
      return result.url!;
    }
    return "";
  } catch (e) {
    logger.d('$e');
    return null;
  }
}

void showAllEntranceAds(
    {bool? justBullet = false, VoidCallback? dismissAction}) async {
  ValueNotifier<int> acitveIdx = ValueNotifier(0);
  List<Widget> _toastList = [];

  ///下一个或者直接消失
  // ignore: no_leading_underscores_for_local_identifiers
  void _dismissOrNextAction() {
    if (acitveIdx.value == _toastList.length - 1) {
      SmartDialog.dismiss();
      if (justBullet == true) {
        dismissAction?.call();
      }
    } else {
      acitveIdx.value += 1;
    }
  }

  AppUpdateModel? versionModel;

  String? androidApkURL;
  if (!kIsWeb && justBullet == false) {
    androidApkURL = await fetchLandMarkURL();
  }

  ///系统更新
  if (!kIsWeb && justBullet == false) {
    versionModel = await Api.checkVersion();
    // versionModel = AppUpdateModel.test();
    logger.d('update:${versionModel != null}');
    if (versionModel != null && versionModel.hasNewVersion == false) {
      _toastList.add(VersionUpdateBox(
        model: versionModel,
        androidApkURL: androidApkURL,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///公告
  if (justBullet == false) {
    final ann = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (ann != null && ann is AnnouncementModel) {
      _toastList.add(NoticeBox(
        model: ann,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  ///开屏广告
  if (justBullet == false) {
    final models =
        initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEX_POP_ICON);
    if (models.isNotEmpty) {
      _toastList.add(OpenScreenAds(
        models: models,
        dismiss: _dismissOrNextAction,
      ));
    }
  }

  /// 弹窗广告
  //活动 +弹窗广告
  final models = initSequenceAdvertisementInfo(AdPlaceNameEnum.INDEXBANNER);
  if (models.isNotEmpty) {
    final items = models.slices(3);
    if (items.isNotEmpty) {
      for (List<AdvertisementInfos> arr in items) {
        _toastList.add(VerticalGroupAds(
          models: arr,
          dismiss: _dismissOrNextAction,
        ));
      }
    }
  }

  showAllAds({
    bool clickMaskDismiss = false,
    double width = double.infinity,
    double height = double.infinity,
  }) async {
    final filter = ImageFilter.blur(sigmaX: 10, sigmaY: 10.0);
    SmartDialog.show(
        maskColor: const Color.fromRGBO(0, 0, 0, 0.5),
        builder: (_) {
          return BackdropFilter(
              filter: filter,
              child: ValueListenableBuilder(
                  valueListenable: acitveIdx,
                  builder: (context, value, child) {
                    return _toastList[value];
                  }));
        },
        clickMaskDismiss: clickMaskDismiss,
        onMask: () {
          if ((GetPlatform.isAndroid &&
              versionModel != null &&
              versionModel.hasNewVersion == true &&
              versionModel.isForceUpdate == true)) {
            return;
          }
          _dismissOrNextAction();
        });
  }

  if (_toastList.isEmpty) {
    if (justBullet == true) {
      dismissAction?.call();
    }
  } else {
    await showAllAds();
  }
}
