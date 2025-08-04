import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_widget.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/message/message_item_view.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'message_page_controller.dart';

class MessagePage extends GetView<MessagePageController> {
  const MessagePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: _buildBodyView(),
    );
  }

  _buildAppBar() {
    return AppBar(
      // leadingWidth: 100.w,
      // leading: TextView(
      //   text: "   聊天",
      //   color: COLOR.white,
      //   fontSize: 22.w,
      // ),
      actions: [
        Obx(
          () => controller.userService.isChatVIP
              ? const SizedBox.shrink()
              : Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                          text: '今日剩余主动私信次数：',
                          style: TextStyle(
                              color: COLOR.color_8D9198, fontSize: 12.sp)),
                      TextSpan(
                        text: "${controller.userService.user.chatMsgNum ?? 0}",
                        style: TextStyle(
                            color: COLOR.color_B93FFF, fontSize: 12.sp),
                      ),
                      // TextSpan(
                      //   text: '/1',
                      //   style: TextStyle(color: COLOR.color_8D9198, fontSize: 12.sp),
                      // ),
                    ],
                  ),
                ),
        ),
        IconButton(
            onPressed: () {
              showAlertDialog(
                Get.context!,
                title: '温馨提示',
                message: '确定清空最近聊过天的对话列表吗？',
                onRightButton: () {
                  controller.clearPrivateMessageList();
                },
              );
            },
            icon: Image.asset(
              AppImagePath.message_delete,
              width: 13.w,
              height: 13.w,
            )),
      ],
      // bottom: PreferredSize(
      //     preferredSize: Size.fromHeight(30.w), child: _buildSearchView()),
    );
  }

  ///搜索
  _buildSearchView() {
    return VisibilityDetector(
      key: const ValueKey("message_page"),
      onVisibilityChanged: (info) {
        if (info.visibleFraction > 0) {
          controller.startTimer();
        } else {
          controller.stopTimer();
        }
      },
      child: AppBgView(
        height: 30.w,
        backgroundColor: COLOR.color_1D1D1D,
        radius: 15.w,
        margin: EdgeInsets.symmetric(horizontal: 14.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.search,
              size: 20.w,
              color: COLOR.color_898A8E,
            ),
            9.horizontalSpace,
            TextView(
              text: "请输入搜索内容",
              color: COLOR.color_898A8E,
              fontSize: 12.w,
            ),
          ],
        ),
        onTap: () => Get.toNamed(Routes.message_search),
      ),
    );
  }

  _buildBodyView() {
    return Container(
      padding: EdgeInsets.only(left: 19.w, right: 14.w),
      child: BaseRefreshWidget(
        controller,
        child: Column(
          children: [
            ///服务消息
            20.verticalSpace,
            Obx(() => MessageItemView(
                  imagePath: controller.serviceMessage.value.logo ?? "",
                  title: "服务消息",
                  content: controller.serviceMessage.value.title ?? "",
                  dateTime: controller.serviceMessage.value.createdAt ?? "",
                  unReadCount: 0,
                ).onOpaqueTap(() => Get.toNamed(Routes.message_service))),

            ///消息列表
            Expanded(
              child: Obx(() => ListView.builder(
                    itemCount: controller.privateMessageList.length,
                    itemBuilder: (BuildContext context, int index) {
                      var item = controller.privateMessageList[index];
                      return GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        child: MessageItemView(
                          imagePath: item.logo ?? AppImagePath.avatar,
                          title: item.nickName ?? "",
                          content: item.newMessage ?? "",
                          dateTime: item.newMessageDate ?? "",
                          unReadCount: item.noReadNum ?? 0,
                        ),
                        onTap: () => Get.toChat(
                            userId: item.userId ?? 0,
                            userNickName: item.nickName ?? ""),
                        onLongPress: () {
                          showAlertDialog(
                            Get.context!,
                            title: '温馨提示',
                            message: '确定删除该条聊天记录吗？',
                            onRightButton: () {
                              controller.deletePrivateMessage(
                                  toUserId: item.userId ?? 0);
                            },
                          );
                        },
                      );
                    },
                  )),
            ),
          ],
        ),
      ),
    );
  }
}
