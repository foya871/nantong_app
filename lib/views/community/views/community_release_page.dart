import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_upload/image_upload.dart';
import 'package:nantong_app/components/video_upload/video_upload.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/community_release_page_controller.dart';
import 'package:nantong_app/views/community/views/community_topic_list_page.dart';

class CommunityReleasePage extends StatefulWidget {
  final CommunityTopicModel? selectedTopicModel;

  const CommunityReleasePage({
    super.key,
    required this.dataType,
    this.selectedTopicModel,
  });

  final int dataType;

  @override
  State createState() => _CommunityReleasePageState();
}

class _CommunityReleasePageState extends State<CommunityReleasePage> {
  final controller = Get.put(CommunityReleasePageController());
  var names = <String>[].obs;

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

  @override
  void initState() {
    if (widget.selectedTopicModel != null) {
      controller.topics.value = [widget.selectedTopicModel!];
    }
    super.initState();
  }

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      backgroundColor: COLOR.transparent,
      title: Text(
        widget.dataType == 1 ? '图文帖' : '视频帖',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      centerTitle: true,
    );
  }

  Widget _buildTopic() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '选择话题',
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
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ),
        Container(
          width: 372.w,
          height: 41.w,
          decoration: BoxDecoration(
            color: COLOR.color_60262736,
            borderRadius: BorderRadius.circular(5.w),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Obx(() => Wrap(
                  spacing: 5.w,
                  children: names.asMap().entries.map((e) {
                    return Text(
                      '#${e.value}',
                      style: TextStyle(
                        color: COLOR.color_B940FF,
                        fontSize: 12.w,
                      ),
                    );
                  }).toList())).marginOnly(left: 12.w),
              Row(
                children: <Widget>[
                  Text(
                    '选择话题圈',
                    style: TextStyle(
                      color: COLOR.color_808080,
                      fontSize: 12.w,
                    ),
                  ).marginOnly(right: 5.w),
                  Image.asset(
                    AppImagePath.topic_label_more,
                    width: 13.w,
                    height: 13.w,
                  ),
                ],
              ).marginOnly(right: 12.w),
            ],
          ),
        ).marginOnly(top: 12.w),
      ],
    ).marginOnly(top: 10.w).onOpaqueTap(() {
      Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) =>
                CommunityTopicListPage(selectedTopicModels: names)),
      ).then((value) {
        if (value != null && value.isNotEmpty) {
          names.value = value;
          controller.communityRelease.value.topicNames = value;
        }
      });
    });
  }

  Widget _buildPrice() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          '设置金币',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 16.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        Container(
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
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            inputFormatters: [
              controller.moneyInputFormatter,
              LengthLimitingTextInputFormatter(1),
            ],
            style: TextStyle(
              color: COLOR.color_B940FF,
              fontSize: 12.w,
            ),
            decoration: InputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(vertical: 14.w, horizontal: 12.w),
              hintText: '请输入1～9金币 1金币=1元，要切合实际，不填写则免费',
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
        ).marginOnly(top: 15.w),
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
              '填写标题',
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
                fontSize: 12.w,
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

  Widget _buildReleaseImageView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '上传图片',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '最多9张图片，最大每张1M以内',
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
        ).marginOnly(top: 7.w),
      ],
    ).marginOnly(top: 20.w);
  }

  Widget _buildReleaseVideoView() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '上传视频',
              style: TextStyle(
                color: COLOR.white,
                fontSize: 16.w,
                fontWeight: FontWeight.w500,
              ),
            ),
            Text(
              '*必选 600M以内',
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
        ).marginOnly(top: 7.w),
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
              '*必选 封面横版比例16:9 ',
              style: TextStyle(
                color: COLOR.color_B940FF,
                fontSize: 12.w,
              ),
            ).marginOnly(left: 7.w),
          ],
        ).marginOnly(top: 20.w),
        ImageUpload(
          success: (v) {
            success(v);
          },
        ).marginOnly(top: 7.w),
      ],
    ).marginOnly(top: 20.w);
  }

  @override
  Widget build(BuildContext context) {
    controller.communityRelease.value.dynamicType = widget.dataType;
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
                  _buildTopic().sliver,
                  _buildPrice().sliver,
                  _buildTitle().sliver,
                  if (widget.dataType == 1) _buildReleaseImageView().sliver,
                  if (widget.dataType == 2) _buildReleaseVideoView().sliver,
                ],
              ).marginOnly(left: 14.w, right: 14.w),
            ),
            Image.asset(
              AppImagePath.community_release_big,
              width: double.infinity,
              height: 41.w,
            )
                .marginOnly(
                    left: 20.w, bottom: kIsWeb ? 25.w : 5.w, right: 20.w)
                .onOpaqueTap(
              () async {
                await controller.release();
              },
            ),
          ],
        ),
      ).onOpaqueTap(() {
        FocusManager.instance.primaryFocus?.unfocus();
      }),
    );
  }
}
