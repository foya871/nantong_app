import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import '../../../assets/styles.dart';
import '../../../utils/color.dart';
import '../frontpage/controller/edit_userinfo_controller.dart';
import 'edit_user_head_page.dart';

///编辑资料
class EditUserInfoPage extends GetView<EditUserInfoController> {
  const EditUserInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Styles.color.bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text("编辑个人资料",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: COLOR.hexColor('#ffffff'),
              fontSize: 16.sp,
              fontWeight: FontWeight.w500,
            )),
        centerTitle: true,
        actions: [
          Container(
            padding: EdgeInsets.only(right: 16.w),
            child: Text("确认",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w600,
                )).onTap(() => controller.onClick("确认")),
          ),
        ],
      ),
      body: _buildContent(),
    );
  }

  _buildContent() {
    return SingleChildScrollView(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 30.w),
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const EditUserHeadPage(),
            SizedBox(height: 20.w),
            InkWell(
              highlightColor: Styles.color.bgColor,
              splashColor: Styles.color.bgColor,
              onTap: () => controller.onClick("昵称"),
              child: _buldChildContent(
                  "昵称", "${controller.userInfo.nickName}", "#9E9CAB"),
            ),
            SizedBox(height: 20.w),
            InkWell(
              highlightColor: Styles.color.bgColor,
              splashColor: Styles.color.bgColor,
              onTap: () => controller.onClick("签名"),
              child: _buldChildContent(
                  "签名",
                  controller.userInfo.personSign.isEmpty
                      ? "请输入30个字内的签名…"
                      : controller.userInfo.personSign,
                  "#9E9CAB"),
            ),
            SizedBox(height: 120.w),
            // Container(
            //   width: double.infinity,
            //   height: 40.w,
            //   color: COLOR.color_1E1E1E,
            //   alignment: Alignment.centerLeft,
            //   padding: EdgeInsets.only(left: 20.w),
            //   child: TextView(
            //     text: "基本情况",
            //     fontSize: 14.w,
            //     color: Colors.white,
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("城市"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "城市",
            //         controller.currentCity.value.isEmpty
            //             ? controller.userInfo.cityName.isEmpty
            //                 ? "保密"
            //                 : controller.userInfo.cityName
            //             : controller.currentCity.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("出生日期"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "出生日期",
            //         controller.currentDate.value.isEmpty
            //             ? controller.userInfo.birthday.isEmpty
            //                 ? "保密"
            //                 : Utils.dateFmtWith(controller.userInfo.birthday)
            //             : controller.currentDate.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("身高体重"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "身高体重",
            //         controller.userInfo.height == 0
            //             ? controller.userInfo.weight == 0
            //                 ? controller.currentHeight.value.isEmpty
            //                     ? controller.currentWeight.value.isEmpty
            //                         ? "保密"
            //                         : '${controller.userInfo.height}/${controller.userInfo.weight}'
            //                     : '${controller.currentHeight.value}/${controller.currentWeight.value}'
            //                 : '${controller.currentHeight.value}/${controller.currentWeight.value}'
            //             : '${controller.currentHeight.value}/${controller.currentWeight.value}',
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("我是"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "我是",
            //         controller.currentPrefer.value.isEmpty
            //             ? controller.userInfo.prefer.isEmpty
            //                 ? "保密"
            //                 : controller.userInfo.prefer
            //             : controller.currentPrefer.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("体型"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "体型",
            //         controller.currentBodyType.value.isEmpty
            //             ? controller.userInfo.bodyShape.isEmpty
            //                 ? "保密"
            //                 : controller.userInfo.bodyShape
            //             : controller.currentBodyType.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("感情状况"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "感情状况",
            //         controller.currentEmotion.value.isEmpty
            //             ? controller.userInfo.emotion.isEmpty
            //                 ? "保密"
            //                 : controller.userInfo.emotion
            //             : controller.currentEmotion.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 20.w),
            // InkWell(
            //   highlightColor: Styles.color.bgColor,
            //   splashColor: Styles.color.bgColor,
            //   onTap: () => controller.onClick("交友目的"),
            //   child: Obx(
            //     () => _buldChildContent(
            //         "交友目的",
            //         controller.currentFriendShip.value.isEmpty
            //             ? controller.userInfo.intention.isEmpty
            //                 ? "保密"
            //                 : controller.userInfo.intention
            //             : controller.currentFriendShip.value,
            //         "#9E9CAB"),
            //   ),
            // ),
            // SizedBox(height: 50.w),
            InkWell(
              onTap: () => controller.onClick("切换账号"),
              highlightColor: Styles.color.bgColor,
              splashColor: Styles.color.bgColor,
              child: AppBgView(
                margin: EdgeInsets.symmetric(horizontal: 20.w),
                width: double.maxFinite,
                height: 40.w,
                imagePath: AppImagePath.img_exchange_vip_bg,
                fit: BoxFit.fill,
                child: Flex(
                  direction: Axis.horizontal,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "切换账号",
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buldChildContent(String title, String content, String colorTxt) {
    return Flex(
      direction: Axis.horizontal,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Expanded(
          child: Flex(
            direction: Axis.horizontal,
            children: [
              SizedBox(width: 20.w),
              SizedBox(
                width: 60.w,
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14.sp,
                    color: COLOR.hexColor('#ffffff'),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  content,
                  textAlign: TextAlign.right,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 14.w,
                    color: COLOR.hexColor(colorTxt),
                  ),
                ),
              ),
            ],
          ),
        ),
        SizedBox(width: 10.w),
        Image.asset(
          "assets/mine/img_hide_apps_more.png",
          width: 7.w,
          height: 12.w,
        ),
        SizedBox(width: 20.w),
      ],
    );
  }
}
