import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/styles.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';
import 'package:nantong_app/views/community/controllers/topic_detail_page_controller.dart';
import 'package:nantong_app/views/community/views/community_list_page.dart';
import 'package:nantong_app/views/community/views/community_release_view.dart';

class TopicDetailPage extends StatelessWidget {
  TopicDetailPage({super.key});

  final controller = Get.put(TopicDetailPageController());

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        titleSpacing: 0,
      );

  Widget _buildHead() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            children: <Widget>[
              ImageView(
                src: controller.communityTopic.value.logo ?? '',
                width: 70.w,
                height: 70.w,
                borderRadius: Styles.borderRadius.s,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      controller.communityTopic.value.name ?? '',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 15.w,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Row(
                      children: <Widget>[
                        Image.asset(
                          AppImagePath.topic_subscribe_person,
                          width: 11.w,
                          height: 11.w,
                        ),
                        Text(
                          '${Utils.numFmtCh(controller.communityTopic.value.participate ?? 0)}成员',
                          style: TextStyle(
                            fontSize: 12.w,
                            color: COLOR.white,
                          ),
                        ).marginOnly(top: 2.w, left: 3.w),
                      ],
                    ).marginOnly(top: 10.w),
                  ],
                ).marginOnly(left: 8.w, right: 8.w),
              ),
              Image.asset(
                controller.communityTopic.value.participated == true
                    ? AppImagePath.topic_attention_selected
                    : AppImagePath.topic_attention_unselected,
                width: 64.w,
                height: 27.w,
              ).onOpaqueTap(() {
                controller.subscribe();
              }),
            ],
          ),
          Text(
            '简介:${controller.communityTopic.value.introduction}',
            style: TextStyle(
              fontSize: 12.w,
              height: 1.5,
              color: COLOR.white,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ).marginOnly(top: 12.w),
        ],
      ).marginOnly(top: 22.w, left: 14.w, right: 14.w);
    });
  }

  Widget _buildTabBar() {
    var selectedColor = COLOR.color_B93FFF;
    var unselectedColor = COLOR.color_808080;
    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 14.w,
      fontWeight: FontWeight.w600,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 14.w,
    );
    final tabs = controller.tabs
        .map((e) => Tab(
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(e.name ?? ''),
              ),
            ))
        .toList();
    return Column(
      children: <Widget>[
        Container(
          height: 46.w,
          decoration: BoxDecoration(
            color: COLOR.themColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(15.w),
              topRight: Radius.circular(15.w),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              TabBar(
                tabAlignment: TabAlignment.start,
                indicator: EasyFixedIndicator(
                  color: COLOR.color_B93FFF,
                  width: 10.w,
                  height: 3.w,
                ),
                labelStyle: selectedStyle,
                unselectedLabelStyle: unselectedStyle,
                isScrollable: true,
                dividerHeight: 0,
                labelPadding: EdgeInsets.symmetric(horizontal: 30.w),
                indicatorPadding: EdgeInsets.symmetric(vertical: 4.w),
                tabs: tabs,
              ),
            ],
          ),
        ),
        Divider(
          color: COLOR.color_292A31,
          height: 1.w,
        ),
      ],
    );
  }

  Widget _buildTabBarView() {
    return Obx(() {
      return Container(
        color: COLOR.themColor,
        child: TabBarView(
          children: <Widget>[
            CommunityListPage(
              dataType: 2,
              topicId: controller.id.value ?? '',
            ).marginOnly(top: 20.w),
            CommunityListPage(
              dataType: 3,
              topicId: controller.id.value ?? '',
            ).marginOnly(top: 20.w),
             CommunityListPage(
              dataType: 4,
              topicId: controller.id.value ?? '',
            ).marginOnly(top: 20.w),
          ],
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildAppBar(),
      body: Stack(
        children: <Widget>[
          Obx(() {
            return ImageView(
              src: controller.communityTopic.value.logo ?? '',
              width: double.infinity,
              height: 270.w,
            );
          }),
          ClipRRect(
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 10.0, sigmaY: 10.0),
              child: SizedBox(
                width: double.infinity,
                height: 270.w,
              ),
            ),
          ),
          Container(
            color: COLOR.hexColor("#803C3C3C"),
            width: double.maxFinite,
            height: 270.w,
          ),
          NestedScrollView(
            headerSliverBuilder:
                (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[
                _buildHead().sliver,
              ];
            },
            body: DefaultTabController(
              length: controller.tabs.length,
              child: Column(
                children: <Widget>[
                  _buildTabBar(),
                  Expanded(
                    child: _buildTabBarView(),
                  ),
                ],
              ),
            ).marginOnly(top: 10.w),
          ).marginOnly(top: 80.w),
          Obx(() => CommunityReleaseView(
              selectedTopicModel: controller.communityTopic.value)),
        ],
      ),
    );
  }
}
