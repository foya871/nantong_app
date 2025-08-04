import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/components/image_upload/image_upload.dart';
import 'package:nantong_app/components/video_upload/video_upload.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/video_label_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/community_release_page_controller.dart';
import 'package:nantong_app/views/community/views/upload_label_page.dart';
import 'package:nantong_app/views/community/views/upload_rule_Page.dart';

class UploadVideoPage extends StatefulWidget {
  const UploadVideoPage({
    super.key,
    required this.dataType,
  });

  final int dataType;

  @override
  State createState() => _UploadVideoPageState();
}

class _UploadVideoPageState extends State<UploadVideoPage> {
  final controller = Get.put(CommunityReleasePageController());
  var isChecked = false.obs;

  @override
  void dispose() {
    Get.delete<CommunityReleasePageController>();
    super.dispose();
  }

  void success(List<String> images) {
    controller.addImages(images);
  }

  void successVideo(Map map) {
    controller.addVideo(map);
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      title: Text(
        '上传视频',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildReleaseVideoView() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        SizedBox(
          width: 210.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    '选择视频',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '*必传',
                    style: TextStyle(
                      color: COLOR.color_B940FF,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(left: 7.w),
                ],
              ),
              VideoUpload(
                success: (v) {
                  successVideo(v);
                },
                isVertical: true,
              ).marginOnly(top: 7.w),
              Text(
                '最大150mb，最低20秒，时间越长，通过率越高，宽高比例9:16到9:20，格式必须为MP4',
                style: TextStyle(
                  color: COLOR.color_A4A4B2,
                  fontSize: 10.w,
                ),
              ).marginOnly(top: 8.w),
            ],
          ),
        ),
        SizedBox(
          width: 120.w,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  Text(
                    '上传封面',
                    style: TextStyle(
                      color: COLOR.white,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    '*必传',
                    style: TextStyle(
                      color: COLOR.color_B940FF,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(left: 7.w),
                ],
              ),
              ImageUpload(
                success: (v) {
                  success(v);
                },
                isVertical: true,
                limit: 1,
              ).marginOnly(top: 7.w),
              Text(
                '直接影响点击率，务必简介，突出吸引力',
                style: TextStyle(
                  color: COLOR.color_A4A4B2,
                  fontSize: 10.w,
                ),
              ).marginOnly(top: 8.w),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPrice() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    '是否为收费视频',
                    style: TextStyle(
                      color: COLOR.color_B940FF,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    '多发免费视频引流，是一种不错的吸粉方式',
                    style: TextStyle(
                      color: COLOR.color_A4A4B2,
                      fontSize: 11.w,
                    ),
                  ).marginOnly(top: 5.w),
                ],
              ),
            ),
            Obx(() {
              return Image.asset(
                controller.isSwitch.value == true
                    ? AppImagePath.community_switch_selected
                    : AppImagePath.community_switch_unselected,
                width: 52.w,
                height: 23.w,
              ).onOpaqueTap(() {
                controller.checkSwitch();
              });
            }),
          ],
        ),
        Obx(() {
          return controller.isSwitch.value == true
              ? Container(
                  width: 372.w,
                  height: 41.w,
                  decoration: BoxDecoration(
                    color: COLOR.color_60262736,
                    borderRadius: BorderRadius.circular(5.w),
                  ),
                  child: TextField(
                    focusNode: controller.priceFocusNode,
                    controller: controller.priceEditingController,
                    maxLines: 1,
                    maxLength: 1,
                    keyboardType:
                        const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [
                      controller.moneyInputFormatter,
                      LengthLimitingTextInputFormatter(1),
                    ],
                    style: TextStyle(
                      color: COLOR.color_B940FF,
                      fontSize: 12.w,
                    ),
                    textAlign: TextAlign.center,
                    decoration: InputDecoration(
                      contentPadding: EdgeInsets.symmetric(
                          vertical: 14.w, horizontal: 12.w),
                      hintText: '请输入你的意向售价 1金币=1元',
                      counterText: '',
                      hintStyle: TextStyle(
                        color: COLOR.color_A4A4B2,
                        fontSize: 12.w,
                      ),
                      border: InputBorder.none,
                      prefixText: '¥',
                    ),
                    onChanged: (text) {
                      if (text.isNotEmpty) {
                        controller.communityRelease.value.price =
                            double.tryParse(text) ?? 0.0;
                      }
                    },
                  ),
                ).marginOnly(top: 15.w)
              : const SizedBox.shrink();
        }),
        // const CommunityReleaseView(),
      ],
    ).marginOnly(top: 20.w);
  }

  Widget _buildTitle() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '视频标题',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '*必选，最多30字',
              style: TextStyle(
                color: COLOR.color_B940FF,
                fontSize: 14.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        Container(
          width: 372.w,
          height: 86.w,
          decoration: BoxDecoration(
            color: COLOR.color_60262736,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: TextField(
            focusNode: controller.focusNode,
            controller: controller.textEditingController,
            maxLines: null,
            maxLength: controller.maxLength,
            keyboardType: TextInputType.multiline,
            style: TextStyle(
              color: COLOR.white,
              fontSize: 12.w,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 10.w, horizontal: 10.w),
              hintText: '标题务必吸睛，有内涵，才能吸引用户，点击输入…',
              counterText: '',
              hintStyle: TextStyle(
                color: COLOR.color_A4A4B2,
                fontSize: 12.w,
              ),
              border: InputBorder.none,
            ),
            onChanged: (text) {
              controller.communityRelease.value.title = text;
            },
          ),
        ).marginOnly(top: 15.w),
      ],
    ).marginOnly(top: 20.w);
  }

  Widget _buildLabel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '设置片源标签',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '*必选',
              style: TextStyle(
                color: COLOR.color_B940FF,
                fontSize: 14.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        Text(
          '标签越用心，越能精准推送到意向用户，促成消费',
          style: TextStyle(
            color: COLOR.color_A4A4B2,
            fontSize: 11.w,
            fontWeight: FontWeight.w500,
          ),
        ).marginOnly(top: 5.w),
        Image.asset(
          AppImagePath.community_label,
          width: 76.w,
          height: 26.w,
        ).marginOnly(top: 10.w).onOpaqueTap(() async {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const UploadLabelPage()),
          ).then((value) {
            if (value != null && (value is List)) {
              controller.lables.value = value as List<VideoLabelModel>;
            }
          });
        }),
        Obx(() {
          return Wrap(
                  spacing: 8.w,
                  children: controller.lables.asMap().entries.map((e) {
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
                      controller.selectLabel(e.value);
                    });
                  }).toList())
              .marginOnly(top: 12.w);
        })
      ],
    ).marginOnly(top: 20.w);
  }

  @override
  Widget build(BuildContext context) {
    controller.communityRelease.value.dynamicType = widget.dataType;
    controller.isLabel.value = true;
    controller.isUploadVideo = widget.dataType == 1;
    return Scaffold(
      appBar: _buildAppBar(),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Flex(
          direction: Axis.vertical,
          children: <Widget>[
            Expanded(
              child: CustomScrollView(
                slivers: <Widget>[
                  _buildReleaseVideoView().sliver,
                  _buildPrice().sliver,
                  _buildTitle().sliver,
                  _buildLabel().sliver,
                ],
              ).marginOnly(left: 14.w, right: 14.w),
            ),
            Column(
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: <Widget>[
                    Obx(() => Image.asset(
                          isChecked.value
                              ? AppImagePath.community_check
                              : AppImagePath.community_uncheck,
                          width: 15.w,
                          height: 15.w,
                        ).onOpaqueTap(() {
                          isChecked.value = !isChecked.value;
                        })),
                    Text(
                      '已阅读并同意',
                      style: TextStyle(
                        color: COLOR.color_B0B0B0,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).marginOnly(left: 5.w),
                    Text(
                      '《上传须知》',
                      style: TextStyle(
                        color: COLOR.color_B940FF,
                        fontSize: 13.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).paddingVertical(10.w).onOpaqueTap(() {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const UploadRulePage()),
                      );
                    }),
                  ],
                ).marginOnly(bottom: 25.w),
                Image.asset(
                  AppImagePath.community_release_big,
                  width: double.infinity,
                  height: 41.w,
                ).marginOnly(left: 20.w, bottom: 35.w, right: 20.w).onOpaqueTap(
                  () async {
                    await controller.release();
                  },
                ),
              ],
            ),
          ],
        ),
      ).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
