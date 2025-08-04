import 'package:easy_refresh/easy_refresh.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/message/message_model.dart';
import 'package:nantong_app/model/message/private_message_detail_model.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/logger.dart';
import 'package:nantong_app/utils/timer_utils.dart';

class MessageChatPageController extends GetxController {
  final userService = Get.find<UserService>();
  final String taskId = 'message_chat_list';

  var userId = 0;
  var userNickName = "昵称".obs;

  TextEditingController chatEditingController = TextEditingController();
  Rx<PrivateMessageDetailModel> privateMessageDetail =
      PrivateMessageDetailModel().obs;
  RxList<Products> products = <Products>[].obs;
  RxList<MessageModel> messageList = <MessageModel>[].obs;
  int mLastId = 0;
  final refreshController = EasyRefreshController();
  ScrollController scrollController = ScrollController();
  var itemKeys;

  @override
  void onInit() {
    super.onInit();
    initData();
  }

  initData() async {
    userId = Get.arguments['userId'] ?? 0;
    userNickName.value = Get.arguments['userNickName'] ?? "";
    int messageId = Get.arguments['messageId'] ?? -1;
    getPrivateMessageCount();
    if (messageId == -1) {
      startTimer();
    } else {
      checkForMessage(messageId);
    }
  }

  startTimer() {
    TimerUtils.instance.startTimer(
        taskId: taskId,
        intervalSeconds: 10,
        startImmediately: true,
        onTimerTick: (int elapsedSeconds) {
          getMessageList();
        });
  }

  stopTimer() {
    TimerUtils.instance.cancelTimer(taskId);
  }

  getPrivateMessageCount() async {
    final response = await Api.getPrivateMessageCount(toUserId: userId);
    if (response != null) {
      privateMessageDetail.value = response;
      products.assignAll(privateMessageDetail.value.products ?? []);
    }
  }

  ///获取消息列表
  getMessageList({int lastId = 0}) async {
    final response = await Api.getMessageList(
      lastId: lastId,
      toUserId: userId,
      pageSize: mLastId == 0
          ? 50
          : lastId == 0
              ? 20
              : 50,
    );

    if (response.isNotEmpty) {
      if (lastId == 0) {
        final existingMessageIds =
            Set<int>.from(messageList.map((msg) => msg.msgId));
        List<MessageModel> list = [];
        for (var item in response) {
          if (!existingMessageIds.contains(item.msgId)) {
            list.add(item);
          }
        }
        messageList.insertAll(0, list);
      } else {
        messageList.addAll(response);
      }
      mLastId = messageList.last.msgId ?? 0;
    }
  }

  checkForMessage(int messageId) async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          bool messageFound = false;
          List<MessageModel> list = [];
          while (!messageFound) {
            final response = await Api.getMessageList(
              lastId: mLastId,
              toUserId: userId,
              pageSize: 100,
            );
            if (response.isNotEmpty) {
              if (mLastId == 0) {
                messageList.addAll(response);
              }
              list.addAll(response);
              final existingMessageIds =
                  Set<int>.from(response.map((msg) => msg.msgId));
              if (existingMessageIds.contains(messageId)) {
                messageFound = true;
                break;
              }
              mLastId = response.last.msgId ?? 0;
            }
          }
          messageList.assignAll(list);
          //延迟3秒
          await Future.delayed(const Duration(seconds: 3));
        });

    ///将listView定位到这条消息
    int targetIndex = messageList.indexWhere((msg) => msg.msgId == messageId);
    final renderBox = itemKeys.currentContext!.findRenderObject() as RenderBox;
    final itemHeight = renderBox.size.height;
    double offset = targetIndex * itemHeight; // 计算目标位置
    scrollController.jumpTo(offset); // 滚动到目标位置
    startTimer();
  }

  ///发送消息
  sendMessage() async {
    String text = chatEditingController.text;
    if (text.isEmpty) {
      showToast("请输入内容");
      return;
    }
    if (!userService.isChatVIP &&
        (privateMessageDetail.value.chatMsgNum ?? 0) <= 0) {
      showToast("消息数量不足");
      return;
    }
    final response = await Api.sendMessage(
      toUserId: userId,
      content: chatEditingController.text,
    );
    chatEditingController.clear();
    if (response) {
      getMessageList();
      if (!userService.isChatVIP) {
        getPrivateMessageCount();
      }
    }
  }

  ///购买聊天次数
  buyChatNumber({required int productId}) async {
    await LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          final response = await Api.buyChatNumber(productId: productId);
          if (response) {
            getPrivateMessageCount();
          }
        });
  }

  @override
  void onClose() {
    refreshController.dispose();
    stopTimer();
    super.onClose();
  }
}
