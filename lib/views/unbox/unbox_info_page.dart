import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/ad_banner/ad_banner.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/unbox/unbox_history_record_page.dart';
import 'package:nantong_app/views/unbox/unbox_info_page_controller.dart';
import 'package:nantong_app/views/unbox/unbox_search_result_page.dart';
import 'package:nantong_app/views/unbox/widget/ad_card_banner.dart';

import '../../components/diolog/dialog.dart';
import '../../utils/enum.dart';

class UnboxInfoPage extends GetView<UnboxInfoPageController> {
  const UnboxInfoPage({super.key});

  AppBar _buildAppBar() => AppBar(
        shadowColor: const Color.fromRGBO(0, 0, 0, 0),
        iconTheme: const IconThemeData(color: COLOR.white),
        backgroundColor: COLOR.transparent,
        title: Text(
          '社工查档',
          style: TextStyle(
            color: COLOR.white,
            fontSize: 17.w,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      );

  _buildHead() {
    return Column(
      children: <Widget>[
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            Container(
              width: 240.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_222222,
                borderRadius: BorderRadius.circular(18.w),
              ),
              child: Center(
                child: RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '当前剩余免费查询次数：',
                        style: TextStyle(
                          color: COLOR.color_d4d4d4,
                          fontSize: 13.w,
                        ),
                      ),
                      TextSpan(
                        text: '${controller.user.archiveNum ?? 0}',
                        style: TextStyle(
                          color: COLOR.color_b940ff,
                          fontSize: 13.w,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Container(
              width: 118.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: COLOR.color_bf43ff,
                borderRadius: BorderRadius.circular(18.w),
              ),
              child: Center(
                child: Text(
                  '领取免费次数',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 14.w,
                  ),
                ),
              ),
            ).onOpaqueTap(() {
              Get.toNamed(Routes.vip);
            }),
          ],
        ).marginOnly(left: 15.w, right: 15.w),
        Container(
          width: double.infinity,
          height: 189.w,
          decoration: BoxDecoration(
            color: COLOR.color_222222,
            borderRadius: BorderRadius.circular(6.w),
          ),
          child: Center(
            child: Column(
              children: <Widget>[
                Text(
                  '请输入你要查询的方向',
                  style: TextStyle(
                    color: COLOR.white,
                    fontSize: 15.w,
                  ),
                ).marginOnly(top: 15.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Container(
                      width: 169.w,
                      height: 47.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImagePath.unbox_btn),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '身份证查询',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).onOpaqueTap(() {
                      controller.defaultText.value = '请输入身份证号';
                      searchDialog('identity');
                    }),
                    Container(
                      width: 169.w,
                      height: 47.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImagePath.unbox_btn),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '手机号查询',
                          style: TextStyle(
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).onOpaqueTap(() {
                      controller.defaultText.value = '请输入手机号';
                      searchDialog('phone');
                    }),
                  ],
                ).marginOnly(left: 10.w, top: 28.w, right: 10.w),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: <Widget>[
                    Container(
                      width: 169.w,
                      height: 47.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImagePath.unbox_btn),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          'QQ号查询',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).onOpaqueTap(() {
                      controller.defaultText.value = '请输入QQ号';
                      searchDialog('qq');
                    }),
                    Container(
                      width: 169.w,
                      height: 47.w,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(AppImagePath.unbox_btn),
                          fit: BoxFit.fill,
                        ),
                      ),
                      child: Center(
                        child: Text(
                          '微博账号查询',
                          style: TextStyle(
                            color: COLOR.white,
                            fontSize: 14.w,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ).onOpaqueTap(() {
                      controller.defaultText.value = '请输入微博账号';
                      searchDialog('weibo');
                    }),
                  ],
                ).marginOnly(left: 10.w, top: 9.w, right: 10.w),
              ],
            ),
          ),
        ).marginOnly(left: 15.w, top: 22.w, right: 15.w),
      ],
    ).sliver;
  }

  _buildTabBar() {
    var indicatorColor = COLOR.color_B940FF;
    var selectedColor = COLOR.color_B940FF;
    var unselectedColor = COLOR.color_666666;

    final selectedStyle = TextStyle(
      color: selectedColor,
      fontSize: 15.w,
    );
    final unselectedStyle = TextStyle(
      color: unselectedColor,
      fontSize: 15.w,
    );

    return SizedBox(
      height: 26.w,
      child: TabBar(
        controller: controller.tabController,
        isScrollable: false,
        indicatorColor: indicatorColor,
        labelStyle: selectedStyle,
        unselectedLabelStyle: unselectedStyle,
        dividerHeight: 0,
        overlayColor: WidgetStateProperty.all(Colors.transparent),
        indicator: EasyFixedIndicator(
          color: indicatorColor,
          width: 22.w,
          height: 3.w,
          borderRadius: BorderRadius.circular(2.w),
        ),
        tabs: controller.tabs.map((e) => Tab(text: e)).toList(),
      ).marginOnly(left: 90.w, right: 90.w),
    ).marginOnly(top: 23.w, bottom: 10.w).sliver;
  }

  _buildTabBarView() {
    return TabBarView(
      controller: controller.tabController,
      children: <Widget>[
        UnboxSearchResultPage(),
        const UnboxHistoryRecordPage(),
      ],
    );
  }

  _buildInput() {
    return Container(
      width: 285.w,
      height: 56.w,
      alignment: Alignment.centerLeft,
      decoration: BoxDecoration(
        color: COLOR.color_EEEEEE,
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: TextField(
        focusNode: controller.focusNode,
        controller: controller.commTextController,
        maxLines: 1,
        textAlign: TextAlign.center,
        style: TextStyle(
          color: COLOR.color_333333,
          fontSize: 13.w,
        ),
        decoration: InputDecoration(
            contentPadding: EdgeInsets.only(bottom: 0.w),
            hintText: controller.defaultText.value,
            hintStyle: TextStyle(
              color: COLOR.color_666666,
              fontSize: 13.w,
            ),
            enabledBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0))),
            focusedBorder: const UnderlineInputBorder(
                borderSide: BorderSide(color: Color.fromRGBO(0, 0, 0, 0)))),
      ),
    ).marginOnly(left: 15.w, top: 30.w, right: 15.w);
  }

  Future searchDialog(String type) {
    controller.commTextController.text = '';
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 318.w,
            height: 265.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '请输入要查询的信息',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 40.w),
                _buildInput(),
                Container(
                  width: 222.w,
                  height: 45.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.unbox_search_btn),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      controller.user.archiveNum! > 0 ? '消耗一次查询次数' : '10金币查询一次',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                        fontWeight: FontWeight.w500,
                      ),
                    ).onOpaqueTap(() async {
                      if (controller.commTextController.text.isEmpty) {
                        showToast('请输入查询信息');
                        return;
                      }

                      Navigator.pop(context);
                      var code = await controller.userArchive(type);
                      if (code == 1019) {
                        chargeDialog();
                      }
                    }),
                  ),
                ).marginOnly(top: 10.w),
                Text(
                  controller.user.archiveNum! > 0
                      ? '剩余可查询次数: ${controller.user.archiveNum}'
                      : '剩余可用金币数量: ${controller.assets.gold}',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 13.w,
                  ),
                ).marginOnly(top: 12.w),
              ],
            ),
          ),
        );
      },
    );
  }

  Future chargeDialog() {
    return showDialog(
      context: Get.context!,
      barrierDismissible: true,
      builder: (context) {
        return Dialog(
          backgroundColor: COLOR.transparent,
          child: Container(
            width: 286.w,
            height: 180.w,
            decoration: BoxDecoration(
              color: COLOR.white,
              borderRadius: BorderRadius.circular(12.w),
            ),
            child: Column(
              children: <Widget>[
                Text(
                  '购买失败',
                  style: TextStyle(
                    color: COLOR.color_333333,
                    fontSize: 16.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 35.w),
                Text(
                  '金币不足暂时无法购买',
                  style: TextStyle(
                    color: COLOR.color_666666,
                    fontSize: 14.w,
                    fontWeight: FontWeight.w500,
                  ),
                ).marginOnly(top: 10.w),
                Container(
                  width: 200.w,
                  height: 40.w,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(AppImagePath.unbox_search_btn),
                      fit: BoxFit.fill,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      '立即充值',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 15.w,
                      ),
                    ).onOpaqueTap(() async {
                      Navigator.pop(context);
                      Get.toNamed(Routes.recharge);
                    }),
                  ),
                ).marginOnly(top: 30.w),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: NestedScrollView(
        headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
          return <Widget>[
            const AdBanner(
              adress: AdPlaceNameEnum.INDEXBANNER,
            ).baseMarginHorizontal.sliver,
            SliverToBoxAdapter(
              child: SizedBox(height: 10.w,),
            ),
            _buildHead(),
            _buildTabBar(),
          ];
        },
        body: _buildTabBarView(),
      ),
    );
  }
}
