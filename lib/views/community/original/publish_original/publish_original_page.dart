import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_upload/image_upload.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/rich_text_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/components/video_upload/video_upload.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_video_model.dart';
import 'package:nantong_app/utils/color.dart';

import 'publish_original_page_controller.dart';

///发布原味
class PublishOriginalPage extends GetView<PublishOriginalPageController> {
  const PublishOriginalPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const TextView(text: "发布原味", color: COLOR.white),
      ),
      body: _buildBodyView(),
    );
  }

  Widget _buildBodyView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ///
            20.verticalSpace,
            RichTextView(
              text: "原味描述 *必选，最多40字",
              style: TextStyle(color: COLOR.white, fontSize: 16.w),
              highlightStyle:
                  TextStyle(color: COLOR.color_B940FF, fontSize: 14.w),
              specifyTexts: const ['*必选，最多40字'],
            ),

            ///
            15.verticalSpace,
            AppBgView(
              height: 90.w,
              backgroundColor: COLOR.color_60262736,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              alignment: Alignment.center,
              radius: 6.w,
              child: TextField(
                controller: controller.descriptionController,
                maxLines: 3,
                style: TextStyle(color: COLOR.white, fontSize: 12.w),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(40),
                ],
                decoration: InputDecoration(
                  hintText: ' 标题务必吸睛，有内涵，才能吸引用户，点击输入…',
                  hintStyle: TextStyle(
                    color: COLOR.color_A4A4B2,
                    fontSize: 11.w,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),

            20.verticalSpace,
            TextView(text: "设置金币", color: COLOR.white, fontSize: 16.w),
            15.verticalSpace,
            AppBgView(
              height: 40.w,
              backgroundColor: COLOR.color_60262736,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              alignment: Alignment.center,
              radius: 6.w,
              child: TextField(
                controller: controller.goldPriceController,
                maxLines: 1,
                style: TextStyle(color: COLOR.color_B940FF, fontSize: 12.w),
                inputFormatters: [
                  LengthLimitingTextInputFormatter(5),
                  FilteringTextInputFormatter.digitsOnly
                ],
                decoration: InputDecoration(
                  hintText: '请输入你的意向售价 1金币=1元，要切合实际，不可乱设置价格',
                  hintStyle: TextStyle(
                    color: COLOR.color_A4A4B2,
                    fontSize: 11.w,
                  ),
                  border: InputBorder.none,
                ),
              ),
            ),

            ///是否原创
            20.verticalSpace,
            Row(
              children: [
                TextView(
                    text: "是否原创", color: COLOR.color_B940FF, fontSize: 16.w),
                5.horizontalSpace,
                TextView(
                    text: "请看上传必读第8条",
                    color: COLOR.color_A4A4B2,
                    fontSize: 12.w),
                const Spacer(),
                Obx(() => GestureDetector(
                      onTap: () => controller.isOriginal.value =
                          !controller.isOriginal.value,
                      child: ImageView(
                        src: controller.isOriginal.value
                            ? AppImagePath.switch_open
                            : AppImagePath.switch_close,
                        width: 52.w,
                        height: 20.w,
                        fit: BoxFit.fitHeight,
                      ),
                    )),
              ],
            ),

            ///上传图片
            30.verticalSpace,
            TextView(text: "上传图片", color: COLOR.white, fontSize: 16.w),
            15.verticalSpace,
            ImageUpload(
              success: (images) {
                controller.images = images;
              },
            ),

            ///上传视频
            20.verticalSpace,
            TextView(text: "上传视频", color: COLOR.white, fontSize: 16.w),
            15.verticalSpace,
            VideoUpload(
              success: (map) {
                controller.certVideo = {
                  'fileId': map["id"],
                  'playTime': map["playTime"],
                  'url': map["uri"],
                };
              },
            ),

            ///上传必读
            20.verticalSpace,
            TextView(text: "上传必读", color: COLOR.color_B940FF, fontSize: 16.w),
            11.verticalSpace,
            TextView(
                text: "1、发布原味的用户需为本平台视频会员"
                    "\n2、发布的原味收益将和平台分成。分成比例（用户6）：（平台4）"
                    "\n3、卖家要包邮给买家，邮费由卖家承担"
                    "\n4、买家付款后，可与卖家沟通具体的原味需求（内裤、袜子或者其他）"
                    "\n5、由于商品特殊，售出后该不退换"
                    "\n6、为保护用户权益，卖家收到货之后，金币才会到账买家钱包"
                    "\n7、请勿私下交易，被骗造成财产损失平台概不负责"
                    "\n8、原创认证;拍照或者视频旁请放置他他视频的标志（可A4纸手写“他他”等字样）"
                    "\n9、卖家余额满500可联系官方提现",
                color: COLOR.white,
                fontSize: 11.w),
            48.verticalSpace,
            Center(
              child: TextView(
                text: "客服将在48小时内为您审核上架商品",
                color: COLOR.color_B940FF,
                fontSize: 12.w,
              ),
            ),
            13.verticalSpace,
            AppBgView(
              width: double.infinity,
              imagePath: AppImagePath.btn_bg_2,
              height: 40.w,
              text: "确定",
              textColor: COLOR.white,
              textSize: 18.w,
              radius: 20.w,
              onTap: () {
                controller.startRelease();
              },
            ),
            50.verticalSpace,
          ],
        ),
      ),
    );
  }

  ///上传图片
  _buildUploadImageView() {
    return ImageUpload(
      success: (v) {
        // success(v);
      },
    );
  }

  _buildUploadImageItemView() {
    return Container();
  }

  ///上传视频
  _buildUploadVideoView() {
    return Container();
  }
}
