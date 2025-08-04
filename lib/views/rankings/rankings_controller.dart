import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tuple/tuple.dart';

import 'package:nantong_app/components/diolog/loading/loading_view.dart';
import 'package:nantong_app/http/api/api.dart';
import 'package:nantong_app/model/rankings/video_tag.dart';
import 'package:nantong_app/model/video_base_model.dart';
import 'package:nantong_app/utils/color.dart';

class RankingsController extends GetxController
    with GetSingleTickerProviderStateMixin {
  final List<String> tabs = ["热度榜", "喜欢榜", "收藏榜"];
  late PageController pageController;
  late TabController tabController;

  // 每个标签页的状态
  // Map<标签页索引, Tuple3<当前页码, 是否正在加载, 视频列表>>
  final videoListStates =
      <int, Rx<Tuple3<int, bool, List<VideoBaseModel>>>>{}.obs;
  // Map<标签页索引, Tuple2<当前页码, 标签列表>>
  final tagListStates = <int, Rx<Tuple2<int, List<VideoTag>>>>{}.obs;
  // Map<标签页索引, 当前选中的标签索引>
  final selectedTagIndices = <int, RxInt>{}.obs;

  @override
  void onInit() {
    super.onInit();
    pageController = PageController();
    tabController = TabController(length: tabs.length, vsync: this);
    tabController.addListener(() {
      if (!tabController.indexIsChanging) {
        onTabChanged(tabController.index);
      }
    });

    // 初始化每个标签页的状态和刷新控制器
    for (var i = 0; i < tabs.length; i++) {
      videoListStates[i] = Rx<Tuple3<int, bool, List<VideoBaseModel>>>(
          const Tuple3(1, false, []));
      tagListStates[i] = Rx<Tuple2<int, List<VideoTag>>>(const Tuple2(1, []));
      selectedTagIndices[i] = 0.obs;
    }

    // 先加载标签列表，然后加载视频列表
    _initFirstTabData();
  }

  Future<void> _initFirstTabData() async {
    await fetchVideoTags(0);
    await fetchVideoList(0);
  }

  void onTabChanged(int index) async {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 100),
      curve: Curves.ease,
    );
    // 如果这个标签页还没有加载过标签数据，就先加载标签
    if (tagListStates[index]?.value.item2.isEmpty ?? true) {
      await fetchVideoTags(index);
    }
    // 标签加载完成后，再加载视频列表
    if (videoListStates[index]?.value.item3.isEmpty ?? true) {
      await fetchVideoList(index);
    }
  }

  void onTagSelected(int index) {
    final currentTabIndex = tabController.index;
    selectedTagIndices[currentTabIndex]?.value = index;
    videoListStates[currentTabIndex]?.value = const Tuple3(1, false, []);
    fetchVideoList(currentTabIndex);
  }

  Future<void> fetchVideoList(int tabIndex) async {
    final currentState = videoListStates[tabIndex]?.value;
    if (currentState == null) return; // 如果正在加载，直接返回

    Future fetch() async {
      final resp = await Api.fetchVideosByTag(
          page: currentState.item1,
          pageSize: 20,
          sortType: tabIndex + 1,
          tagsTitle: tagListStates[tabIndex]?.value.item2.isNotEmpty ?? false
              ? tagListStates[tabIndex]!
                      .value
                      .item2[selectedTagIndices[tabIndex]?.value ?? 0]
                      .tagsTitle ??
                  ""
              : "",
          videoMark: 1);

      if (resp != null) {
        videoListStates[tabIndex]?.value = Tuple3(currentState.item1, false,
            currentState.item1 == 1 ? resp : [...currentState.item3, ...resp]);
      } else {
        videoListStates[tabIndex]?.value =
            Tuple3(currentState.item1, false, currentState.item3);
      }
    }

    LoadingView.singleton.wrap(
      context: Get.context!,
      color: COLOR.white,
      asyncFunction: () async {
        return await fetch();
      },
    );
  }

  Future<void> fetchVideoTags(int tabIndex) async {
    final resp = await Api.fetchVideoTags(
        page: tagListStates[tabIndex]?.value.item1 ?? 1,
        pageSize: 100,
        orderType: tabIndex + 1);

    if (resp != null) {
      tagListStates[tabIndex]?.value =
          Tuple2(tagListStates[tabIndex]?.value.item1 ?? 1, resp);
    }
  }

  void onRefresh() {
    final currentTabIndex = tabController.index;
    final currentState = videoListStates[currentTabIndex]?.value;
    if (currentState != null) {
      videoListStates[currentTabIndex]?.value =
          Tuple3(1, true, currentState.item3);
      fetchVideoList(currentTabIndex);
    }
  }

  void onLoadMore() {
    final currentTabIndex = tabController.index;
    final currentState = videoListStates[currentTabIndex]?.value;
    if (currentState != null) {
      videoListStates[currentTabIndex]?.value =
          Tuple3(currentState.item1 + 1, false, currentState.item3);
      fetchVideoList(currentTabIndex);
    }
  }

  @override
  void onClose() {
    pageController.dispose();
    tabController.dispose();
    super.onClose();
  }
}
