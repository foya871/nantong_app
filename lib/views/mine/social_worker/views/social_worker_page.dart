import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/assets/assets.dart';
import 'package:nantong_app/components/activity_cell/activity_cell.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/app_bar/app_bar_view.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_widget.dart';
import 'package:nantong_app/components/no_more/no_data_scroll_view.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/mine/fans_follower_model.dart';
import 'package:nantong_app/model/mine/official_community_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import '../controllers/social_worker_page_controller.dart';

class SocialWorkerPage extends StatefulWidget {
  const SocialWorkerPage({super.key});

  @override
  _SocialWorkerPageState createState() => _SocialWorkerPageState();
}

class _SocialWorkerPageState extends State<SocialWorkerPage> {
  final controller = Get.find<SocialWorkerPageController>();
  List<String> listImg = [
    AppImagePath.social_work_01,
    AppImagePath.social_work_02,
    AppImagePath.social_work_03
  ];
  List<String> tabs = [
    "查询结果",
    "历史记录",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBarView(
        title: TextView(
          text: "社工查档",
          color: Colors.white,
        ),
      ),
      body: _bodyViews(),
    );
  }

  Widget _bodyViews() {
    return BaseRefreshWidget(
      controller,
      refreshOnStart: false,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 14.w),
        child: Obx(
          () {
            bool isHaveData = true;
            if (controller.title.value == "加群聊骚") {
              isHaveData = controller.ocLists.value.isNotEmpty;
            } else {
              isHaveData = controller.list.value.isNotEmpty;
            }
            isHaveData = true;
            return isHaveData ? buildBodyView() : const NoDataScrollView();
          },
        ),
      ),
    );
  }

  Widget buildBodyView() {
    return SingleChildScrollView(
      child: Column(
        children: [
          Container(
            height: 177.w,
            child: Row(
                children: listImg.map((e) {
              return Container(
                  child: ImageView(
                src: e,
                width: 116.w,
                height: 177.w,
                fit: BoxFit.cover,
                defaultPlace: AppImagePath.avatar,
                borderRadius: BorderRadius.circular(20.w),
              ).onTap(() {
                // Get.toBloggerDetail(userId: model.userId ?? 0);
              }));
            }).toList()),
          ),
          22.verticalSpace,
          Row(
            children: [
              Container(
                height: 40.w,
                width: 0.6.sw,
                decoration: BoxDecoration(
                    color: Color(0xFF222222),
                    borderRadius: BorderRadius.all(Radius.circular(12.w))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      "当前剩余免费查询次数:",
                      style:
                          TextStyle(color: Color(0xFFd4d4d4), fontSize: 12.sp),
                    ),
                    12.horizontalSpace,
                    Text(
                      "500",
                      style:
                          TextStyle(color: Color(0xFFb940ff), fontSize: 12.sp),
                    )
                  ],
                ),
              ),
              8.horizontalSpace,
              InkWell(
                onTap: () => () {},
                child: AppBgView(
                  width: 117.w,
                  height: 41.w,
                  imagePath: AppImagePath.img_exchange_vip_bg,
                  fit: BoxFit.fill,
                  borderRadius: BorderRadius.all(Radius.circular(44.w)),
                  child: Flex(
                    direction: Axis.horizontal,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "获取次数",
                        style: TextStyle(
                          fontSize: 18.w,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          22.verticalSpace,
          DefaultTabController(
            length: tabs.length,
            child: Container(
              height: 0.5.sh,
              width: 1.sw,
              decoration: BoxDecoration(
                  color: Color(0xFF222222),
                  borderRadius: BorderRadius.all(Radius.circular(8.w))),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  TabBar(
                      labelColor: COLOR.hexColor('#B93FFF'),
                      unselectedLabelColor: COLOR.hexColor('#808080'),
                      indicatorColor: COLOR.hexColor('B93FFF'),
                      labelStyle: TextStyle(
                          fontSize: 14.w, fontWeight: FontWeight.w600),
                      unselectedLabelStyle: TextStyle(
                          fontSize: 14.w, fontWeight: FontWeight.w500),
                      dividerColor: Colors.transparent,
                      indicatorPadding: EdgeInsets.only(bottom: 6.w),
                      indicator: EasyFixedIndicator(
                        color: COLOR.hexColor('B93FFF'),
                        width: 10.w,
                        height: 3.w,
                      ),
                      tabs: tabs.map((v) => Tab(text: v)).toList()),
                  Expanded(
                    child: TabBarView(
                      children: tabs.map((v) {
                        return initList(v);
                      }).toList(),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget initList(String v) {
    return Container(
      width: 1.sw,
      height: 100.w,
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.w),
      child: Column(
        children: [
          Text(
            "一秒钟记住域名：我就是社工库。”前日早上9点这家“我就是社工库”网站“火”了一把，附带了网站截图的举报消息在微博上被转发了近2000次，使这一网站在当晚成了热门话题。",
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          ),
          Text(
            "通过微博、QQ空间、贴吧、论坛和熟人互动时，有时会不自觉地说出或者标注对方姓名、职务、工作单位等真实信息",
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          ),
          Text(
            "通过微博、QQ空间、贴吧、论坛和熟人互动时，有时会不自觉地说出或者标注对方姓名、职务、工作单位等真实信息",
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          ),
          Text(
            "通过微博、QQ空间、贴吧、论坛和熟人互动时，有时会不自觉地说出或者标注对方姓名、职务、工作单位等真实信息",
            style: TextStyle(fontSize: 12.sp, color: Colors.white),
          )
        ],
      ),
    );
  }
}
