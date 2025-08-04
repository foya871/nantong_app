import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/activity_cell/activity_cell.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/views/message/message_item_view.dart';

import 'message_search_page_controller.dart';

///聊天记录搜索
class MessageSearchPage extends GetView<MessageSearchPageController> {
  const MessageSearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBarView(),
      body: _builBodyView(),
    );
  }

  _buildAppBarView() {
    return AppBar(
      titleSpacing: 0,
      title: AppBgView(
        width: double.infinity,
        height: 30.w,
        radius: 15.w,
        backgroundColor: COLOR.transparent,
        border: Border.all(color: COLOR.white),
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              Icons.search_outlined,
              color: COLOR.white,
              size: 20.w,
            ),
            8.horizontalSpace,
            Expanded(
              child: TextField(
                controller: controller.searchEditingController,
                style: TextStyle(color: COLOR.white, fontSize: 14.w),
                decoration: InputDecoration(
                  hintText: "请输入你需要搜索的内容",
                  hintStyle:
                      TextStyle(color: COLOR.color_9C9AA9, fontSize: 14.w),
                  border: InputBorder.none,
                ),
              ),
            ),
          ],
        ),
      ),
      actions: [
        20.horizontalSpace,
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () {
            controller.startSearch();
          },
          child: TextView(
            text: "搜索",
            color: COLOR.color_B93FFF,
            fontSize: 15.w,
            fontWeight: FontWeight.w700,
          ),
        ),
        15.horizontalSpace,
      ],
    );
  }

  _builBodyView() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpace,
          TextView(
            text: "聊天记录",
            color: COLOR.white,
            fontSize: 14.w,
            fontWeight: FontWeight.w500,
          ),
          20.verticalSpace,
          Expanded(
            child: Obx(() => ListView.builder(
                  itemCount: controller.chatHistorys.length,
                  padding: EdgeInsets.zero,
                  itemBuilder: (BuildContext context, int index) {
                    final item = controller.chatHistorys[index];
                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        Get.toChat(
                          userId: item.toUserId ?? 0,
                          userNickName: item.toNickName ?? "",
                          messageId: item.msgId ?? -1,
                        );
                      },
                      child: MessageItemView(
                        imagePath: item.sendLogo ?? AppImagePath.avatar,
                        title: item.sendNickName ?? "",
                        content: item.content ?? "",
                        keywords: controller.searchContent,
                        dateTime: item.createdAt ?? "",
                        unReadCount: 0,
                      ),
                    );
                  },
                )),
          ),
        ],
      ),
    );
  }
}
