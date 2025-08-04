import 'dart:async';

import 'package:collection/collection.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:nantong_app/model/classify/class_tab_model.dart';
import 'package:nantong_app/model/comics/comics_base.dart';
import 'package:tuple/tuple.dart';

import '../../../components/base_refresh/base_refresh_share_tab_controller.dart';
import '../../../components/base_refresh/base_refresh_tab_key.dart';
import '../../../http/api/api.dart';
import '../../../utils/enum.dart';
import '../../../utils/extension.dart';
import '../../model/classify/tag_list_model.dart';
import '../../utils/events.dart';

const _pageSize = 60;
const _useObs = true;
const _comicsTypeUpdate = 2;
const _comicsTypeFinish = 1;
const _timesFav = 3;
const _timesNew = 1;
const _timesOld = 4;

class _DataKeeper
    extends BaseRefreshDataKeeperWithScrollOffset<ComicsBaseModel> {
  final int? topClassId;
  final List<int>? tagsId;
  final int? comicsClassify;
  final int? isEnd;
  final int? orderType;

  _DataKeeper({
    required this.topClassId,
    required this.tagsId,
    required this.comicsClassify,
    required this.isEnd,
    required this.orderType,
  });

  @override
  bool get useObs => _useObs;

  @override
  Future<List<ComicsBaseModel>?> dataFetcher(int page,
      {required bool isRefresh}) {
    return Api.fetchComicsClassifyList(
      page: page,
      pageSize: _pageSize,
      topClassId: topClassId,
      tagList: tagsId,
      isEnd: isEnd,
      orderType: orderType,
      classId: comicsClassify,
    );
  }

  @override
  bool noMoreChecker(List resp) => resp.length < _pageSize;
}

class ComicsClassifyPageController extends BaseRefreshShareTabController
    with StateMixin, GetTickerProviderStateMixin {
  ComicsClassifyPageController() : super(enableJump: false);

  final markTabs = <ClassTabModel>[];

  int? getSortMarkByIndex(int index) => markTabs[index].classId;

  static const comicsTypeTabs = <Tuple2<String, int?>>[
    Tuple2('全部', null),
    Tuple2('连载中', _comicsTypeUpdate),
    Tuple2('完结', _comicsTypeFinish),
  ];

  static int? getComicsTypeByIndex(int index) => comicsTypeTabs[index].item2;

  final comicsClassifyTabs = <ClassTabModel>[];

  int? getComicsClassifyByIndex(int index) => comicsClassifyTabs[index].classId;
  static const comicsTimesTabs = <Tuple2<String, int?>>[
    Tuple2('全部', null),
    Tuple2('收藏', _timesFav),
    Tuple2('最新', _timesNew),
    Tuple2('最旧', _timesOld),
  ];

  static int? getComicsTimesByIndex(int index) => comicsTimesTabs[index].item2;

  final orgTagTabs = <TagListModel>[]; // 原始数据， 包含全部tag
  /// 默认=orgTagTabs， 过滤筛选后=selectTagList， 重置后=orgTagTabs
  RxList<TagListModel> showTagList = <TagListModel>[].obs; // 弹窗显示数据， 包含全部tag
  /// 弹窗中切换的数据，点击筛选后 把他赋值给showTagList
  var selectTagList = <TagListModel>[]; // 选中后改变顺序的数据， 包含全部tag

  StreamSubscription? subscription;
  int? eventSelectTagId;

  final layout = VideoLayout.small.obs;

  TabController? markTabController;

  // TabController? tagsTabController;
  TabController? comicsClassifyTabController;
  late final TabController comicsTypeTabController;
  late final TabController comicsTimesTabController;
  final horScrollCtr = ScrollController();
  var itemKeys = [];

  List<int> selectTags = [];

  bool hasInit = false;

  @override
  bool get useObs => _useObs;

  final scrollC = ScrollController();

  @override
  BaseRefreshDataKeeperWithScrollOffset initDataKeeper(
      BaseRefreshTabKey tabKey) {
    final key = tabKey as BaseRefreshTabIndex5Key;
    debugPrint("lifecycle,initDataKeeper ");
    return _DataKeeper(
      topClassId: getSortMarkByIndex(key.index1),
      tagsId: selectTags,
      comicsClassify: getComicsClassifyByIndex(key.index3),
      isEnd: getComicsTypeByIndex(key.index4),
      orderType: getComicsTimesByIndex(key.index5),
    );
  }

  void resetAndAddTagId(int tagId) {
    eventSelectTagId = tagId;
    if (eventSelectTagId != null) {
      int index = showTagList.indexWhere((e) => e.tagId == eventSelectTagId);
      debugPrint("eventBus,resetAndAddTagId  id=$tagId,index =$index");
      selectTags.clear();
      if (index >= 0) {
        resetTag(index);
        selectTags.add(tagId);
      }
      if (hasInit) {
        if (markTabController != null) {
          markTabController?.animateTo(0);
        }
      }
    }
  }

  void resetTag(int index) {
    selectTags.clear();
    for (var e in showTagList) {
      if (!selectTags.contains(e.tagId) && !e.isAll) {
        e.rankNum = 0;
      }
      if (e.title == '全部') {
        e.rankNum = 99999;
      }
    }

    showTagList[index].rankNum = 1;
    showTagList.value = sortedList;
    update();
  }

  List<TagListModel> get sortedList => showTagList.sorted((a, b) {
        int compareRank = b.rankNum.compareTo(a.rankNum); // field1倒序
        if (compareRank != 0) return compareRank;
        return a.sortNum!.compareTo(b.sortNum!); // field2正序
      });

  void onTapLayout() => layout.value =
      layout.value == VideoLayout.big ? VideoLayout.small : VideoLayout.big;

  void _onMarkTabIndexChange(int index1) {
    final index2 = selectTags.join(",");
    final index3 = comicsClassifyTabController!.index;
    final index4 = comicsTypeTabController.index;
    final index5 = comicsTimesTabController.index;
    changeClassifyTab(index1);
    onTabChange(
        BaseRefreshTabIndex5Key(index1, index2, index3, index4, index5));
  }

  void onTagsTabIndexChange(List<int> index2) {
    debugPrint("lifecycle,onTagsTabIndexChange ");
    final index1 = markTabController!.index;
    final index3 = comicsClassifyTabController!.index;
    final index4 = comicsTypeTabController.index;
    final index5 = comicsTimesTabController.index;
    onTabChange(BaseRefreshTabIndex5Key(
        index1, index2.join(","), index3, index4, index5));
  }

  void _onComicsClassifyTabIndexChange(int index3) {
    final index1 = markTabController!.index;
    final index2 = selectTags.join(",");
    final index4 = comicsTypeTabController.index;
    final index5 = comicsTimesTabController.index;
    onTabChange(
        BaseRefreshTabIndex5Key(index1, index2, index3, index4, index5));
  }

  void _onComicsTabIndexChange(int index4) {
    final index1 = markTabController!.index;
    final index2 = selectTags.join(",");
    final index3 = comicsClassifyTabController!.index;
    final index5 = comicsTimesTabController.index;
    onTabChange(
        BaseRefreshTabIndex5Key(index1, index2, index3, index4, index5));
  }

  void _onComicsTimesIndexChange(int index5) {
    final index1 = markTabController!.index;
    final index2 = selectTags.join(",");
    final index3 = comicsClassifyTabController!.index;
    final index4 = comicsTypeTabController.index;
    onTabChange(
        BaseRefreshTabIndex5Key(index1, index2, index3, index4, index5));
  }

  void initClassify() {
    debugPrint("lifecycle,onClose ");
    fetchTopClassify();
    // fetchTags();
    fetchClassify();
  }

  Future<void> fetchTags() async {
    debugPrint("lifecycle,fetchTags ");
    change(null, status: RxStatus.loading());
    final r = await Api.fetchClassifyTagsList();
    if (r == null) {
      change(null, status: RxStatus.error());
    } else {
      TagListModel all = TagListModel.all(title: "全部");
      orgTagTabs.add(all);
      orgTagTabs.addAll(r);
      // itemKeys = List.generate(tagTabs.length, (index) => GlobalKey());
      showTagList.addAll(orgTagTabs);
      if (eventSelectTagId != null) {
        int index = showTagList.indexWhere((e) => e.tagId == eventSelectTagId);
        resetTag(index);
        selectTags.add(eventSelectTagId!);
        onTagsTabIndexChange(selectTags);
      }
      change(null, status: RxStatus.success());
    }
  }

  Future<void> fetchTopClassify() async {
    change(null, status: RxStatus.loading());
    List<ClassTabModel>? r = await Api.fetchClassifyTopList();
    if (r == null) {
      change(null, status: RxStatus.error());
    } else {
      markTabs.add(ClassTabModel(title: "全部"));
      markTabs.addAll(r);

      markTabController?.dispose();
      markTabController = TabController(length: markTabs.length, vsync: this)
        ..addListener(
            () => _onMarkTabIndexChange(markTabController?.index ?? 0));

      addAllTagList(r);
      // itemKeys = List.generate(tagTabs.length, (index) => GlobalKey());
      showTagList.addAll(orgTagTabs);
      if (eventSelectTagId != null) {
        int index = showTagList.indexWhere((e) => e.tagId == eventSelectTagId);
        resetTag(index);
        selectTags.add(eventSelectTagId!);
        onTagsTabIndexChange(selectTags);
      }
      change(null, status: RxStatus.success());
    }
  }

  void addAllTagList(List<ClassTabModel> list) {
    orgTagTabs.clear();
    TagListModel all = TagListModel.all(title: "全部");
    orgTagTabs.add(all);
    List<TagListModel> temp = [];
    for (var item in list) {
      temp.addAll(item.tagList ?? []);
    }
    // 去重
    orgTagTabs.addAll(temp.toSet().toList());
  }

  void changeClassifyTab(int index) {
    selectTags.clear();
    if (index == 0) {
      showTagList.value = orgTagTabs;
    } else {
      showTagList.clear();
      showTagList.addAll(markTabs[index].tagList ?? []);
      showTagList.insert(0, TagListModel.all(title: "全部"));
    }
  }

  Future<void> fetchClassify() async {
    change(null, status: RxStatus.loading());
    final r = await Api.fetchClassifyList();
    if (r == null) {
      change(null, status: RxStatus.error());
    } else {
      comicsClassifyTabs.add(ClassTabModel(title: "全部"));
      comicsClassifyTabs.addAll(r);

      comicsClassifyTabController?.dispose();
      comicsClassifyTabController =
          TabController(length: comicsClassifyTabs.length, vsync: this)
            ..addListener(() => _onComicsClassifyTabIndexChange(
                comicsClassifyTabController?.index ?? 0));
      change(null, status: RxStatus.success());
    }
  }

  @override
  void onInit() {
    comicsTypeTabController =
        TabController(length: comicsTypeTabs.length, vsync: this)
          ..addListener(
              () => _onComicsTabIndexChange(comicsTypeTabController.index));
    comicsTimesTabController =
        TabController(length: comicsTimesTabs.length, vsync: this)
          ..addListener(
              () => _onComicsTimesIndexChange(comicsTimesTabController.index));
    currentTabKey = BaseRefreshTabIndex5Key(0, selectTags.join(","), 0, 0, 0);
    initClassify();
    super.onInit();
    hasInit = true;
    subscription = eventBus.on<JumpComicsClassifyTagEvent>().listen((event) {
      resetAndAddTagId(event.selectTagId);
    });
  }

  @override
  void onClose() {
    markTabController?.dispose();
    comicsTypeTabController.dispose();
    comicsTimesTabController.dispose();
    comicsClassifyTabController?.dispose();
    scrollC.dispose();
    // tagsTabController?.dispose();
  }
}
