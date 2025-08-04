import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/video_label_model.dart';

class UploadLabelPageController extends GetxController {
  var videoLabels = <VideoLabelModel>[].obs;
  var isChecked = false.obs;
  var checkedTag = <VideoLabelModel>[].obs;

  @override
  void onInit() {
    getTopicInfo();
    super.onInit();
  }

  Future getTopicInfo() async {
    final result = await Api.getVideoLabelList();
    if (result != null) {
      videoLabels.value = result;
    }
  }

  setChecked(VideoLabelModel model) {
    final isSelect = model.isSelect ?? false;
    model.isSelect = !isSelect;
    if (checkedTag.contains(model)) {
      checkedTag.remove(model);
    } else {
      checkedTag.add(model);
    }
  }
}
