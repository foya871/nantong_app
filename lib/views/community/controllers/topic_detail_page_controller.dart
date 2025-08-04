import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/community_classify_model.dart';
import 'package:nantong_app/model/community/community_topic_model.dart';

class TopicDetailPageController extends GetxController
    with GetSingleTickerProviderStateMixin {
  var communityTopic = CommunityTopicModel.fromJson({}).obs;
  var id = ''.obs;
  var tabs = <CommunityClassifyModel>[].obs;
  bool _requesting = false;

  @override
  void onInit() {
    if (Get.parameters.isNotEmpty) {
      id.value = Get.parameters['id'] ?? '';
      getTopicInfo(id.value);
    }
    super.onInit();
    getTabs();
  }

  Future getTopicInfo(String id) async {
    final result = await Api.getTopicInfo(id: id);

    if (result != null) {
      communityTopic.value = result;
    }
  }

  Future subscribe() async {
    if (_requesting) {
      return;
    }
    _requesting = true;

    final result = await Api.topicSubscribe(
      id: communityTopic.value.id ?? '',
      isSubscribe: communityTopic.value.participated ?? false,
    );
    _requesting = false;
    if (result) {
      bool participated = communityTopic.value.participated!;
      communityTopic.update((topic) {
        topic?.participated = !participated;
      });
      communityTopic.refresh();
    }
  }

  Future getTabs() async {
    tabs.add(CommunityClassifyModel.addTab('最新', 1));
    tabs.add(CommunityClassifyModel.addTab('最热', 2));
    tabs.add(CommunityClassifyModel.addTab('视频', 3));
  }
}
