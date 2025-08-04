import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/message/private_message_model.dart';
import 'package:nantong_app/model/message/service_message_model.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:nantong_app/utils/timer_utils.dart';

class MessagePageController extends BaseRefreshController
    with BaseRefreshPageCounter {
  final userService = Get.find<UserService>();

  final String taskId = 'message_list';
  RxList<ServiceMessageModel> serviceMessageList = <ServiceMessageModel>[].obs;
  Rx<ServiceMessageModel> serviceMessage = ServiceMessageModel().obs;
  RxList<PrivateMessageModel> privateMessageList = <PrivateMessageModel>[].obs;

  startTimer() {
    TimerUtils.instance.startTimer(
        taskId: taskId,
        intervalSeconds: 10,
        startImmediately: true,
        resetIfExists: true,
        onTimerTick: (int elapsedSeconds) {
          getPrivateMessageList(isRefresh: true);
        });
  }

  stopTimer() {
    TimerUtils.instance.cancelTimer(taskId);
  }

  Future<IndicatorResult> initDatas() async {
    if (!userService.isChatVIP) {
      userService.updateAPIUserInfo();
    }
    getServiceMessageList();
    return await getPrivateMessageList(isRefresh: true);
  }

  @override
  Future<IndicatorResult> onRefresh() async {
    return await initDatas();
  }

  @override
  Future<IndicatorResult> onLoad() async {
    return await getPrivateMessageList(isRefresh: false);
  }

  ///获取客服消息列表
  getServiceMessageList() async {
    serviceMessageList.clear();
    final response = await Api.getServiceMessageList(
      page: 1,
    );
    if (response.isNotEmpty) {
      serviceMessageList.addAll(response);
      serviceMessage.value = serviceMessageList.first;
    }
  }

  ///获取私聊消息列表
  Future<IndicatorResult> getPrivateMessageList(
      {required bool isRefresh}) async {
    if (isRefresh) {
      resetPage();
    } else {
      incPage();
    }
    final response = await Api.getPrivateMessageList(
      page: page,
    );
    if (response.isNotEmpty) {
      if (isRefresh) {
        privateMessageList.assignAll(response);
      } else {
        privateMessageList.addAll(response);
      }
      return IndicatorResult.success;
    } else {
      if (!isRefresh) {
        return IndicatorResult.noMore;
      }
    }
    return IndicatorResult.success;
  }

  ///清空私聊消息列表
  clearPrivateMessageList() async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await Api.clearPrivateMessageList();
          privateMessageList.clear();
          await getPrivateMessageList(isRefresh: true);
        });
  }

  ///删除私聊消息
  deletePrivateMessage({required int toUserId}) async {
    LoadingView.singleton.wrap(
        context: Get.context!,
        asyncFunction: () async {
          await Api.deletePrivateMessage(toUserId: toUserId);
          privateMessageList
              .removeWhere((element) => element.userId == toUserId);
        });
  }

  @override
  void onClose() {
    stopTimer();
    super.onClose();
  }
}
