import 'package:flutter/widgets.dart';
import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/message/message_model.dart';

class MessageSearchPageController extends GetxController {
  TextEditingController searchEditingController = TextEditingController();
  RxList<MessageModel> chatHistorys = <MessageModel>[].obs;
  var searchContent = "";

  @override
  void onInit() {
    super.onInit();
  }

  startSearch() {
    searchContent = searchEditingController.text.trim();
    if (searchContent.isEmpty) {
      return;
    }
    chatHistorys.clear();
    getMessageSearchList(content: searchContent);
  }

  ///获取搜索消息列表
  getMessageSearchList({
    required String content,
  }) async {
    final response = await Api.getMessageSearchList(content: content);
    if (response.isNotEmpty) {
      chatHistorys.addAll(response);
    }
  }
}
