import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/topic_classify_model.dart';

class TopicClassifyPageController extends GetxController {
  var topicClassify = <TopicClassifyModel>[].obs;
  var classifyId = 0.obs;

  @override
  void onInit() {
    getTopicClassify();
    super.onInit();
  }

  Future getTopicClassify() async {
    final result = await Api.getTopicClassify();

    if (result != null) {
      topicClassify.value = result;
      if (topicClassify.isNotEmpty) {
        topicClassify[0].isSelect = true;
        classifyId.value = topicClassify[0].classifyId ?? 0;
      }
    }
  }

  Future notifyDataSetChanged(int position) async {
    for (int i = 0; i < topicClassify.length; i++) {
      topicClassify[i].isSelect = false;
    }
    topicClassify[position].isSelect = true;
    classifyId.value = topicClassify[position].classifyId ?? 0;
    topicClassify.refresh();
  }
}
