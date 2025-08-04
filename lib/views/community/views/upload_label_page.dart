import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/components/rich_text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/upload_label_page_controller.dart';

import 'upload_notice_page.dart';

class UploadLabelPage extends StatefulWidget {
  const UploadLabelPage({super.key});

  @override
  State<UploadLabelPage> createState() => _UploadLabelPageState();
}

class _UploadLabelPageState extends State<UploadLabelPage> {
  final controller = Get.put(UploadLabelPageController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Column(
          children: [
            14.verticalSpace,
            _buildTitleHintView("选择风格标签", "最多选择4个标签"),
            14.verticalSpace,
            Expanded(
              child: _buildStyle(),
            ),
            _buildConfirm(),
          ],
        ),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      title: Text(
        '选择标签',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildStyle() {
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.vertical, // 横向滚动
        child: Wrap(
            spacing: 8.w,
            runSpacing: 12.w,
            children: controller.videoLabels.asMap().entries.map((e) {
              return Container(
                height: 27.w,
                decoration: BoxDecoration(
                  color: e.value.isSelect == true
                      ? COLOR.color_B93FFF
                      : COLOR.color_423765,
                  borderRadius: BorderRadius.circular(15.w),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      e.value.tagsTitle ?? '',
                      style: TextStyle(
                        color: e.value.isSelect == true
                            ? COLOR.white
                            : COLOR.color_B940FF,
                        fontSize: 12.w,
                      ),
                    ),
                  ],
                ).marginOnly(left: 14.w, right: 14.w),
              ).onOpaqueTap(() {
                setState(() {
                  controller.setChecked(e.value);
                });
              });
            }).toList()),
      ),
    );
  }

  _buildTitleHintView(String title, String hint) {
    return Row(
      children: [
        Text(
          title,
          style: TextStyle(
            color: COLOR.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w600,
          ),
        ),
        10.horizontalSpace,
        Text(
          hint,
          style: TextStyle(
            color: COLOR.color_A4A4B2,
            fontSize: 11.w,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  ///确认
  _buildConfirm() {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 20.w,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Obx(() => Image.asset(
                    controller.isChecked.value
                        ? AppImagePath.community_check
                        : AppImagePath.community_uncheck,
                    width: 15.w,
                    height: 15.w,
                  )).onOpaqueTap(() {
                controller.isChecked.value = !controller.isChecked.value;
              }),
              3.horizontalSpace,
              RichTextView(
                text: "已阅读并同意《上传须知》",
                style: TextStyle(color: COLOR.color_B0B0B0, fontSize: 13.w),
                specifyTexts: const ['《上传须知》'],
                highlightStyle:
                    TextStyle(color: COLOR.color_B93FFF, fontSize: 13.w),
                onTap: (value) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const UploadNoticePage()),
                  );
                },
              )
            ],
          ),
        ),
        30.verticalSpace,
        AppBgView(
          height: 40.w,
          imagePath: AppImagePath.btn_bg_2,
          radius: 20.w,
          text: "确定",
          onTap: () {
            if (!controller.isChecked.value) {
              showToast("请阅读并同意《上传须知》");
              return;
            }
            Navigator.pop(context, controller.checkedTag);
          },
        ),
        30.verticalSpace,
      ],
    ).marginTop(10.w);
  }
}
