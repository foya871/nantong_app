import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:nantong_app/model/comment/comment_send_model.dart';
import 'package:nantong_app/model/community/community_info_model.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/model/community/community_video_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

import '../../../components/diolog/dialog.dart';
import '../../../http/service/api_service.dart';

class CommunityDetailNewPageController extends GetxController {
  var dynamicId = 0.obs;
  var community = CommunityModel.fromJson({}).obs;
  var communityInfoList = <CommunityInfoModel>[].obs;
  var communityInfoList01 = <CommunityInfoModel>[].obs;
  var pictures = <String>[].obs;
  final us = Get.find<UserService>().user;
  var video = CommunityVideoModel.fromJson({});
  var coverImg = ''.obs;
  var image = ''.obs;
  var canWatch = false.obs;

  TextEditingController commTextController = TextEditingController();
  FocusNode focusNode = FocusNode();
  ValueNotifier<bool> showComm = ValueNotifier(false);
  ValueNotifier<String> defaultText = ValueNotifier('受不了了，快掏出来填满我…');
  var params = CommentSendModel.fromJson({
    'parentId': 0,
    'topId': 0,
  }).obs;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      dynamicId.value = int.tryParse(Get.parameters['dynamicId'] ?? '') ?? 0;
      getDynamicInfo(dynamicId.value);
    }
    super.onInit();
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        showComm.value = true;
      } else {
        showComm.value = false;
      }
    });
  }

  @override
  void onClose() {
    focusNode.dispose();
    super.onClose();
  }

  Future getDynamicInfo(int dynamicId) async {
    final result = await Api.getDynamicInfo(
      dynamicId: dynamicId,
    );

    if (result != null) {
      community.value = result;
      canWatch.value = result.canWatch ?? false;

      var texts = <String>[].obs;
      var images2 = <String>[].obs;
      if (community.value.contents != null) {
        if (community.value.classifyType == 1) {
          for (int i = 0; i < community.value.contents!.length; i++) {
            switch (community.value.contents![i].type) {
              case 0:
                communityInfoList.add(CommunityInfoModel.addText(
                    0, community.value.contents![i].text ?? ''));
                texts.add(community.value.contents![i].text ?? '');
                break;

              case 1:
                if (community.value.contents![i].images != null) {
                  var images = community.value.contents![i].images;
                  for (int i = 0; i < images!.length; i++) {
                    images2.add(images[i] ?? '');
                    communityInfoList
                        .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
                  }
                  pictures.value = images2;
                }
                break;

              case 2:
                communityInfoList.add(CommunityInfoModel.addVideo(
                    2, community.value.contents![i].video!));
                video = community.value.contents![i].video!;
                break;
            }
          }
        } else {
          for (int i = 0; i < community.value.contents!.length; i++) {
            switch (community.value.contents![i].type) {
              case 0:
                communityInfoList.add(CommunityInfoModel.addText(
                    0, community.value.contents![i].text ?? ''));
                texts.add(community.value.contents![i].text ?? '');
                break;

              case 1:
                if (community.value.contents![i].images != null) {
                  var images = community.value.contents![i].images;
                  for (int i = 0; i < images!.length; i++) {
                    communityInfoList
                        .add(CommunityInfoModel.addImage(1, images[i] ?? ''));
                    images2.add(images[i] ?? '');
                  }
                  pictures.value = images;
                }
                break;

              case 2:
                communityInfoList.add(CommunityInfoModel.addVideo(
                    2, community.value.contents![i].video!));
                video = community.value.contents![i].video!;
                break;
            }
          }
        }
      }

      if (pictures.isNotEmpty) {
        for (int i = 0; i < pictures.length; i++) {
          for (int j = 0; j < communityInfoList.length; j++) {
            if (communityInfoList[j].dataType == 1) {
              if (pictures[i] == communityInfoList[j].image) {
                communityInfoList[j].index = i;
              }
            }
          }
        }
      }

      coverImg.value = video.coverImg ?? '';

      if (community.value.coverImg != null &&
          community.value.coverImg!.isNotEmpty) {
        image.value = community.value.coverImg![0];
      }

      if (community.value.canWatch != true) {
        if (community.value.dynamicType == 2) {
          communityInfoList01.add(CommunityInfoModel.addVideo(2, video));
        } else {
          if (images2.isNotEmpty) {
            communityInfoList01
                .add(CommunityInfoModel.addImage(1, images2[0] ?? ''));
          }
        }
        if (texts.isNotEmpty) {
          communityInfoList01
              .add(CommunityInfoModel.addText(0, texts[0] ?? ''));
        }
      }
    }
  }

  Future<bool> buyCommunity(int dynamicId) async {
    final result = await Api.buyCommunity(
      dynamicId: dynamicId,
    );

    return result;
  }

  Future handleComment() async {
    params.value.dynamicId = community.value.dynamicId;
    params.value.content = commTextController.text;
    if (params.value.content!.isEmpty) {
      showToast('评论内容不能为空');
      return;
    }
    try {
      await httpInstance.post(
        url: 'community/dynamic/saveComment',
        body: params.toJson(),
      );
      params.value = CommentSendModel.fromJson({
        'parentId': 0,
        'topId': 0,
      });
      showToast('评论成功');
      // ignore: empty_catches
    } catch (e) {}
    commTextController.text = '';
    focusNode.unfocus();
  }

  Future notifyDataSetChanged() async {
    bool canWatch = community.value.canWatch ?? false;
    community.update((data) {
      data?.canWatch = !canWatch;
      data?.reasonType = 0;
    });
    community.refresh();
  }
}
