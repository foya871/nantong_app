/*
 * @Author: wdz
 * @Date: 2025-06-24 18:44:38
 * @LastEditTime: 2025-06-26 09:42:03
 * @LastEditors: wdz
 * @Description: 
 * @FilePath: /nantong_app/lib/views/shi_pin/common/shi_pin_tab/shi_pin_tab_dark_web_widget.dart
 */
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../components/base_page/base_error_widget.dart';
import '../../../../components/base_page/base_loading_widget.dart';
import '../base/shi_pin_dark_web_cover_view.dart';
import 'shi_pin_tab_base_widget.dart';
import 'shi_pin_tab_dark_web_controller.dart';
import 'shi_pin_tab_stations_widget.dart';
import 'shi_pin_tab_videos_widget.dart';

class ShiPinTabDarkWebWidget extends ShiPinTabBaseWidget {
  const ShiPinTabDarkWebWidget({required super.controllerTag, super.key});

  Widget _buildContent(ShiPinTabDarkWebController _) => switch (_.showMode) {
        ShiPinTabDarkWebShowMode.stations =>
          ShiPinTabStationsWidget(controllerTag: controllerTag),
        ShiPinTabDarkWebShowMode.videos =>
          ShiPinTabVideosWidget(controllerTag: controllerTag)
      };

  Widget _buildBackground(ShiPinTabDarkWebController _) => _.obx(
        (s) => _buildContent(_),
        onLoading: const BaseLoadingWidget(),
        onError: (error) => BaseErrorWidget(onTap: _.initShowMode),
      );

  Widget _buildForeground(ShiPinTabDarkWebController _) => Obx(
        () => _.isAvaiable
            ? const SizedBox.shrink()
            : const ShiPinDarkWebCoverView(),
      );

  @override
  Widget build(BuildContext context) {
    final _ = Get.find<ShiPinTabDarkWebController>(tag: controllerTag);
    return VisibilityDetector(
      key: const Key('dark_web'),
      child: Stack(
        children: [
          _buildBackground(_),
          _buildForeground(_),
        ],
      ),
      onVisibilityChanged: (info) {
        if (info.visibleFraction == 1.0) {
          Get.find<UserService>().updateAPIUserInfo();
        }
      },
    );
  }
}
