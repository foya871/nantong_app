/*
 * @Author: wangdazhuang
 * @Date: 2024-10-14 14:08:36
 * @LastEditTime: 2025-02-20 10:23:00
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/views/community/controllers/add_lite_video_controller.dart
 */
import 'dart:async';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/http/service/http_service.dart';
import 'package:collection/collection.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import '../../../http/service/api_service.dart';
import '../../../model/image_upload_resp_model.dart';
import '../../../model/tag/tags_model.dart';
import '../../../utils/logger.dart';
import '../../../utils/utils.dart';

class AddLiteVideoController extends GetxController {
  String cover = '';
  bool agree = true;
  String localFilePath = '';
  int seconds = 0;
  final controller = TextEditingController();
  final node = FocusNode();

  final priceController = TextEditingController();
  final priceNode = FocusNode();

  List<List<Uint8List>> segments = List<List<Uint8List>>.of([]);
  int segmentNum = 0;

  List<CancelToken> tokenList = List<CancelToken>.of([]);
  int count = 0;
  String taskId = '';
  String id = '';
  String videoUri = '';
  // ignore: constant_identifier_names
  static const PERM = 1.5;
  // ignore: constant_identifier_names
  static const PERSIZE = 1.5 * 1024 * 1024;
// ignore: constant_identifier_names 最大并发数
  static const MAXASYNCNUM = 3;
  int nnn = 0;

  VideoController? playerVC;
  Player? player;
  StreamSubscription<Duration>? _durationSubs;

  Future uploadCover(Uint8List bytes) async {
    SmartDialog.showLoading(msg: "正在上传中...", alignment: Alignment.center);
    try {
      ImageUploadRspModel? resp =
          await httpInstance.uploadImage(bytes, (int count, int total) {
        logger.d("$count/$total");
      });
      SmartDialog.dismiss();
      if (resp != null) {
        cover = resp.fileName!;
        update();
      }
      SmartDialog.showToast("上传成功", alignment: Alignment.center);
    } catch (_) {
      SmartDialog.showToast("上传失败", alignment: Alignment.center);
    }
  }

  @override
  void onClose() {
    if (SmartDialog.checkExist()) {
      SmartDialog.dismiss();
    }
    if (tokenList.isNotEmpty) {
      for (var i = 0; i < tokenList.length; i++) {
        final token = tokenList[i];
        token.cancel("exit page and cancel the request");
      }
    }
    _durationSubs?.cancel();
    super.onClose();
  }

//更新本地视路径
  void updateLocalVideo(String filepath) async {
    localFilePath = filepath;
    seconds = 0;
    if (filepath.isNotEmpty) {
      const config = PlayerConfiguration(
        muted: false, //web下静音可以实现自动播放
        title: '',
        osc: true,
      );
      player = Player(configuration: config);
      playerVC = VideoController(player!,
          configuration: const VideoControllerConfiguration(
              androidAttachSurfaceAfterVideoParameters: true));
      final localMedia = await Media.memory(File(filepath).readAsBytesSync());
      player!.open(localMedia);

      ///时长
      _durationSubs = player!.stream.duration.listen((event) {
        seconds = event.inSeconds;
      });
    }
    update();
  }

  /// 上传视频
  Future addVideo() async {
    if (controller.text.isEmpty) {
      SmartDialog.showToast("请填写标题!", alignment: Alignment.center);
      return;
    }
    if (cover.isEmpty) {
      SmartDialog.showToast("请完善封面!", alignment: Alignment.center);
      return;
    }

    if (taskId.isEmpty) {
      SmartDialog.showToast("请添加视频!", alignment: Alignment.center);
      return;
    }
    if (selectedTags.isEmpty) {
      SmartDialog.showToast("请添加至少一个标签!", alignment: Alignment.center);
      return;
    }
    if (priceController.text.isNotEmpty) {
      final txt = int.tryParse(priceController.text);
      if (txt == null) {
        SmartDialog.showToast("请设置正确金额!", alignment: Alignment.center);
        return;
      }
      if (txt < 0) {
        SmartDialog.showToast("请设置正确金额!", alignment: Alignment.center);
        return;
      }
    }
    if (agree == false) {
      SmartDialog.showToast("请同意上传须知!", alignment: Alignment.center);
      return;
    }

    SmartDialog.showLoading(msg: "上传中...", alignment: Alignment.center);
    final r = await Api.addVideo(
      checkSum: taskId,
      coverImg: [cover],
      id: id,
      price: int.tryParse(priceController.text),
      playTime: seconds,
      tagTitles: selectedTags.map((v) => v.tagsTitle ?? '').toList(),
      title: controller.text,
      videoUrl: videoUri,
    );
    SmartDialog.dismiss();
    if (r == true) {
      SmartDialog.showToast("恭喜您!,上传成功!", alignment: Alignment.center);
      Get.back();
    }
  }

  void resizeVideoData(Uint8List bytes, String title, {String? videoName}) {
    nnn = 0;
    final m = bytes.length / 1024 / 1024;
    logger.d('file size:${m}MB');
    const M = AddLiteVideoController.PERM;
    final ccc = m % M == 0;
    if (ccc) {
      nnn = (m / M).toInt();
    } else {
      nnn = (m / M).toInt() + 1;
    }
    List<Uint8List> bytesList = [];
// ignore: non_constant_identifier_names
    final BYTESPER = AddLiteVideoController.PERSIZE.toInt();
    for (int i = 0; i < nnn; i++) {
      final start = i * BYTESPER;
      final end = i < nnn - 1
          ? (i + 1) * BYTESPER
          : ccc
              ? (i + 1) * BYTESPER
              : bytes.length;
      final item = bytes.sublist(start, end);
      bytesList.add(item);
    }
    count = bytesList.length;
    String name = videoName?.split(".").first ?? '';
    taskId = Utils.md5String(name);

    /// 分片上传
    upload2ServerAction(bytesList, title, videoName: videoName);
  }

  void uploadFailure() {
    SmartDialog.dismiss();
    SmartDialog.showToast("失败，请重试!", alignment: Alignment.center);
  }

  /// 构建任务
  Future taskBuilder(
      {required Uint8List bytes,
      required CancelToken token,
      required int pos,
      required String taskId}) {
    return httpInstance.multiPartFormPost(
      url: "upload/video",
      isVideo: true,
      token: token,
      file: bytes,
      body: {
        "pos": pos,
        "taskId": taskId,
      },
    );
  }

  ///合成视频
  Future videoOk({required String title}) async {
    assert(id.isNotEmpty && title.isNotEmpty && taskId.isNotEmpty,
        "videoOk required paramters not found");
    try {
      await httpInstance.post(url: "upload/videoOk", isFile: true, body: {
        "checkSum": taskId,
        "id": id,
        "title": title,
        "type": 1,
      });
      SmartDialog.dismiss();
      SmartDialog.showToast("上传成功!", alignment: Alignment.center);
    } catch (_) {
      uploadFailure();
    }
  }

  void _setUriAndId(dynamic resp) {
    if (resp is Map && resp["id"] != null) {
      id = resp["id"];
      videoUri = resp["videoUri"];
    }
  }

  ///每N个开条线程处理一次
  Future<bool?> _uploadSegmentsAction(int index) async {
    final bytesList = segments[index];
    final tasks = bytesList.map(
      (e) {
        final token = CancelToken();
        tokenList.add(token);
        final iii = bytesList.indexOf(e);
        final pos = index * AddLiteVideoController.MAXASYNCNUM + iii;
        return taskBuilder(bytes: e, token: token, pos: pos, taskId: taskId);
      },
    ).toList();
    try {
      final resp = await Future.wait(tasks);
      if (resp.isEmpty) {
        return false;
      }
      if (id.isEmpty) {
        _setUriAndId(resp[0]);
      }
      final success = resp.every((e) {
        final s =
            e != null && e is Map && e.keys.contains("id") && e["id"] != null;
        return s;
      });

      if (success == false) {
        uploadFailure();
      }
      return success;
    } catch (_) {
      uploadFailure();
      return false;
    }
  }

  void upload2ServerAction(List<Uint8List> bytesList, String title,
      {String? videoName}) async {
    const N = AddLiteVideoController.MAXASYNCNUM;
    final arr = bytesList.slices(N).toList();
    segments = arr;
    segmentNum = arr.length;
    uploadVideoData(title: title);
  }

  ///每N个开一条线程去上传
  Future uploadVideoData({required String title}) async {
    final current = segments.length - segmentNum;
    final total = segments.length;
    final percent = ((current / total) * 100).toDouble().toStringAsFixed(2);
    SmartDialog.showLoading(msg: "$percent%", alignment: Alignment.center);
    if (segmentNum >= 1) {
      final index = segments.length - segmentNum;
      final resp = await _uploadSegmentsAction(index);
      if (resp != true) {
        uploadFailure();
        return;
      }
      if (segmentNum == 1) {
        videoOk(title: title);
        return;
      }
      segmentNum--;
      uploadVideoData(title: title);
    } else {
      videoOk(title: title);
    }
  }

  @override
  void onInit() {
    fetchAllTags();
    super.onInit();
  }

  List<TagsModel> tags = [];
  List<TagsModel> selectedTags = [];

  Future fetchAllTags() async {
    final r = await Api.fetchAllVideoTags();
    if (r != null) {
      tags = r;
    }
  }
}
