import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/unbox/unbox_info_page_controller.dart';

import '../../components/diolog/dialog.dart';

class UnboxSearchResultPage extends StatelessWidget {
  UnboxSearchResultPage({super.key});

  final UnboxInfoPageController controller =
      Get.find<UnboxInfoPageController>();

  _buildDefault() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_search,
          width: 70.w,
          height: 70.w,
        ),
        Text(
          '未进行查询',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 14.w,
          ),
        ).marginOnly(top: 23.w),
      ],
    );
  }

  _buildEmpty() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        Image.asset(
          AppImagePath.unbox_empty,
          width: 70.w,
          height: 70.w,
        ),
        Text(
          '本次未查询到相关信息，消耗',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 13.w,
          ),
        ).marginOnly(top: 23.w),
        Text(
          '金币/次数已返回',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 13.w,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: double.infinity,
            height: 367.w,
            decoration: BoxDecoration(
              color: COLOR.color_222222,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6.w),
                topRight: Radius.circular(6.w),
              ),
            ),
            child: Obx(() {
              return controller.success.value != true
                  ? Center(child: _buildDefault())
                  : (controller.success.value == true &&
                          controller.archive.value.info!.isNotEmpty)
                      ? SingleChildScrollView(
                          child: Text(
                            controller.archive.value.info ?? '',
                            style: TextStyle(
                              color: COLOR.white,
                              fontSize: 14.w,
                            ),
                          ),
                        ).marginAll(10.w)
                      : Center(child: _buildEmpty());
            }),
          ),
          Container(
            width: double.infinity,
            height: 55.w,
            decoration: BoxDecoration(
              color: COLOR.color_323232,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(6.w),
                bottomRight: Radius.circular(6.w),
              ),
            ),
            child: Center(
              child: Image.asset(
                AppImagePath.unbox_copy,
                width: 140.w,
                height: 37.w,
              ).onOpaqueTap(() async {
                if (controller.archive.value.info!.isEmpty) {
                  showToast('暂无查询结果');
                  return;
                }
                await Clipboard.setData(
                    ClipboardData(text: controller.archive.value.info ?? ''));
                showToast('复制成功');
              }),
            ),
          ),
        ],
      ).marginOnly(left: 15.w, right: 15.w),
    );
  }
}
