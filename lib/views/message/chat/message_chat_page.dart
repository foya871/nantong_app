import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/message/chat/chat_item_view.dart';

import 'message_chat_page_controller.dart';

///聊天页面
class MessageChatPage extends GetView<MessageChatPageController> {
  const MessageChatPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _builBodyView(),
    );
  }

  _buildAppBar() {
    return AppBar(
      elevation: 0,
      titleSpacing: 0,
      title: Obx(() => TextView(
            text: controller.userNickName.value,
            color: COLOR.white,
            fontSize: 16.w,
          )),
      centerTitle: false,
      actions: [
        Obx(() => controller.userService.isChatVIP
            ? const SizedBox.shrink()
            : AppBgView(
                height: 22.w,
                backgroundColor: COLOR.color_FF5C5C,
                padding: EdgeInsets.symmetric(horizontal: 7.w),
                radius: 11.w,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Obx(() => TextView(
                          text:
                              "可用消息数量:${controller.privateMessageDetail.value.chatMsgNum ?? 0}",
                          color: COLOR.white,
                          fontSize: 12.w,
                        )),
                    2.horizontalSpace,
                    Icon(
                      Icons.add_circle_outlined,
                      color: COLOR.white,
                      size: 15.w,
                    ),
                  ],
                ),
                onTap: () {
                  Get.bottomSheet(
                    _buildBottomSheetView(),
                    isScrollControlled: true,
                  );
                },
              )),
        14.horizontalSpace,
      ],
      bottom: PreferredSize(
        preferredSize: Size.fromHeight(17.w),
        child: Padding(
          padding: EdgeInsets.zero,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              const SizedBox(width: 60),
              Obx(() => TextView(
                text: (controller.privateMessageDetail.value.distance ??
                    -9999) ==
                    -9999
                    ? "保密"
                    : "${controller.privateMessageDetail.value.distance ?? 0}km",
                color: COLOR.white,
                fontSize: 12.w,
                textAlign: TextAlign.start,
              ))
            ],
          ),
        ),
      ),
    );
  }

  _builBodyView() {
    return Column(
      children: [
        Expanded(
            child: EasyRefresh(
                controller: controller.refreshController,
                onRefresh: null,
                onLoad: () =>
                    controller.getMessageList(lastId: controller.mLastId),
                child: SingleChildScrollView(
                  controller: controller.scrollController,
                  reverse: true,
                  child: Column(
                    children: [
                      20.verticalSpace,
                      _buildHintView(),
                      30.verticalSpace,
                      Obx(() => ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            reverse: true,
                            itemCount: controller.messageList.length,
                            padding: EdgeInsets.symmetric(horizontal: 14.w),
                            itemBuilder: (BuildContext context, int index) {
                              final item = controller.messageList[index];
                              return ChatItemView(
                                  model: item,
                                  userId:
                                      controller.userService.user.userId ?? 0,
                                  keyCallback: (itemKey) {
                                    controller.itemKeys = itemKey;
                                  });
                            },
                          )),
                    ],
                  ),
                ))),

        ///底部输入框
        _buildInputView(),
      ],
    );
  }

  ///平台提示
  _buildHintView() {
    return AppBgView(
      width: double.infinity,
      backgroundColor: COLOR.color_1E1E1E,
      margin: EdgeInsets.symmetric(horizontal: 14.w),
      padding: EdgeInsets.symmetric(vertical: 10.w),
      radius: 6.w,
      child: Column(
        children: [
          TextView(
            text: "平台提示",
            color: COLOR.white,
            fontSize: 12.w,
          ),
          4.verticalSpace,
          TextView(
            text: "男孩子在外面也要保护好自己，谨防私下交易上当受骗，"
                "\n请保护好自己的健康和钱财～同志不易，请真诚交友！",
            color: COLOR.color_8D9198,
            fontSize: 11.w,
          )
        ],
      ),
    );
  }

  ///底部输入框
  _buildInputView() {
    return AppBgView(
      height: 88.w,
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      decoration: BoxDecoration(
        color: COLOR.color_111,
        borderRadius: BorderRadius.circular(6.w),
        border: Border(top: BorderSide(color: COLOR.color_1B1B1B, width: 1.w)),
      ),
      alignment: Alignment.center,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
              child: AppBgView(
            width: double.infinity,
            height: 40.w,
            radius: 20.w,
            backgroundColor: COLOR.color_222222,
            padding: EdgeInsets.symmetric(horizontal: 17.w),
            alignment: Alignment.center,
            child: TextField(
              controller: controller.chatEditingController,
              style: TextStyle(color: COLOR.white, fontSize: 14.w),
              decoration: InputDecoration(
                hintText: "爱情就在一瞬间，来爱我",
                hintStyle: TextStyle(color: COLOR.color_9C9AA9, fontSize: 14.w),
                border: InputBorder.none,
                isCollapsed: true,
              ),
            ),
          )),
          10.horizontalSpace,
          AppBgView(
            height: 40.w,
            backgroundColor: COLOR.color_B93FFF,
            radius: 20.w,
            padding: EdgeInsets.symmetric(horizontal: 17.w),
            text: "发送",
            textColor: COLOR.white,
            textSize: 14.w,
            onTap: () {
              controller.sendMessage();
            },
          ),
        ],
      ),
    );
  }

  ///底部弹窗
  _buildBottomSheetView() {
    var currcentIndex = 0.obs;
    return Wrap(
      children: [
        AppBgView(
          width: double.infinity,
          backgroundColor: COLOR.color_111,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(15.w),
            topRight: Radius.circular(15.w),
          ),
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              20.verticalSpace,

              ///title
              SizedBox(
                width: double.infinity,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    TextView(
                      text: "购买聊天次数",
                      color: COLOR.white,
                      fontSize: 16.w,
                      fontWeight: FontWeight.w700,
                    ),
                    Positioned(
                        top: 0,
                        right: 0,
                        child: Icon(
                          Icons.close,
                          color: COLOR.white,
                          size: 20.w,
                        ).onTap(() => Get.back())),
                  ],
                ),
              ),
              20.verticalSpace,
              Obx(() => ListView.separated(
                    shrinkWrap: true,
                    itemCount: controller.products.length,
                    itemBuilder: (BuildContext context, int index) {
                      final item = controller.products[index];
                      return Obx(() => GestureDetector(
                            onTap: () {
                              currcentIndex.value = index;
                            },
                            child: _buildBuyItemView(
                              "${item.price ?? 0}金币/${item.msgNum}条",
                              currcentIndex.value == index,
                            ),
                          ));
                    },
                    separatorBuilder: (BuildContext context, int index) {
                      return 15.verticalSpace;
                    },
                  )),
              20.verticalSpace,
              AppBgView(
                width: double.infinity,
                height: 35.w,
                radius: 18.w,
                imagePath: AppImagePath.btn_bg_2,
                text: "确认支付",
                textColor: COLOR.white,
                textSize: 16.w,
                onTap: () async {
                  await controller.buyChatNumber(
                      productId:
                          controller.products[currcentIndex.value].productId ??
                              0);
                  Get.back();
                },
              ),
              30.verticalSpace,
            ],
          ),
        ),
      ],
    );
  }

  _buildBuyItemView(String text, bool isChecked) {
    return Stack(
      children: [
        AppBgView(
          width: double.infinity,
          height: 35.w,
          decoration: BoxDecoration(
              color: COLOR.color_1D1D1D,
              borderRadius: BorderRadius.circular(6.w),
              border: Border.all(
                color: isChecked ? COLOR.color_B93FFF : Colors.transparent,
                width: 1.w,
              )),
          text: text,
          textSize: 12.w,
          textColor: COLOR.white,
        ),
      ],
    );
  }
}
