import 'package:get/get.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/community/blogger_model.dart';
import 'package:nantong_app/model/community/community_classify_model.dart';
import 'package:nantong_app/model/community/community_model.dart';
import 'package:nantong_app/zservices/user_service.dart';

class CommunityMainPageController extends GetxController {
  var tabs = <CommunityClassifyModel>[].obs;
  var communityList = <CommunityModel>[].obs;
  var bloggers = <BloggerModel>[].obs;
  final us = Get.find<UserService>();

  @override
  void onInit() {
    getCommunityClassify();
    getBloggerList();
    super.onInit();
  }

  Future getCommunityClassify() async {
    final result = await Api.getCommunityClassify();

    tabs.add(CommunityClassifyModel.add(getCurrentMonthAbbreviation(), 0));
    if (result != null) {
      tabs.addAll(result);
    }
    for (int i = 0; i < tabs.length; i++) {
      if (tabs[i].type == 5) {
        getDynamicList(tabs[i].classifyId ?? 0);
      }
    }
  }

  String getCurrentMonthAbbreviation() {
    int month = DateTime.now().month;
    List<String> monthAbbreviations = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return monthAbbreviations[month - 1];
  }

  Future getDynamicList(int classifyId) async {
    var result = await Api.getDynamicList(
      classifyId: classifyId,
      page: 1,
      pageSize: 20,
    );

    if (result != null) {
      communityList.value = result;
    }
  }

  Future getBloggerList() async {
    var result = await Api.getHotBloggerList(
      page: 1,
      pageSize: 100,
    );

    if (result != null) {
      bloggers.value = result;
    }
  }
}
