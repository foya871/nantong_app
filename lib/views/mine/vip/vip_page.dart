import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/keep_alive_wrapper.dart';
import 'package:nantong_app/components/tab_bar_indicator/easy_fixed_indicator.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/mine/points_redemption_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/mine/frontpage/marqueer_vip.dart';
import 'package:nantong_app/views/mine/vip/vip_page_controller.dart';

class VipPage extends GetView<VipPageController> {
  const VipPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                  flex: 1,
                  child: Obx(() => Image.asset(
                        controller.tabIndex.value == 0
                            ? AppImagePath.vip_vip_bg
                            : AppImagePath.vip_chat_bg,
                        width: double.infinity,
                        fit: BoxFit.fitWidth,
                      ))),
              Expanded(flex: 1, child: Container(color: COLOR.white)),
            ],
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: _buildAppBar(),
            body: TabBarView(
                controller: controller.tabController,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  KeepAliveWrapper(child: _buildBodyView(0)),
                  KeepAliveWrapper(child: _buildBodyView(1)),
                ]),
          ),
        ],
      ),
    );
  }

  _buildAppBar() {
    return AppBar(
      backgroundColor: Colors.transparent,
      shadowColor: Colors.transparent,
      title: TabBar(
        tabs: controller.tabs,
        controller: controller.tabController,
        labelStyle: TextStyle(
          color: COLOR.color_F6C246,
          fontSize: 16.w,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
        isScrollable: true,
        dividerHeight: 0,
        indicator: EasyFixedIndicator(
          width: 0.w,
          height: 0.w,
        ),
        indicatorPadding: EdgeInsets.only(bottom: 5.w),
        labelPadding: EdgeInsets.only(right: 30.w),
        onTap: (index) {
          controller.tabIndex.value = index;
        },
      ),
      actions: [
        TextButton(
          onPressed: () => Get.toRechargeRecord(type: 2),
          child: TextView(
            text: "充值记录",
            fontSize: 12.w,
            color: COLOR.white,
          ),
        )
      ],
      bottom: PreferredSize(
          preferredSize: Size.fromHeight(24.w), child: _buildMarqueeView()),
    );
  }

  ///跑马灯
  _buildMarqueeView() {
    return Container(
      height: 24.w,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      color: COLOR.black,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(AppImagePath.vip_notice, width: 16.w, height: 16.w),
          6.horizontalSpace,
          Obx(() =>
              Expanded(child: MarqueerVip.deducts(controller.annVip.value))),
        ],
      ),
    );
  }

  _buildBodyView(int index) {
    return Column(
      children: [
        Expanded(
            child: SingleChildScrollView(
          child: Column(
            children: [
              ///会员卡列表
              24.verticalSpace,
              Container(
                width: double.infinity,
                alignment: Alignment.topCenter,
                child: _buildVipCardView(),
              ),

              ///VIP权益说明、积分兑换
              16.verticalSpace,
              _buildVIPRightsDescriptionView(),
            ],
          ),
        )),

        ///购买按钮
        _buildBuyView(),
      ],
    );
  }

  ///会员卡列表
  _buildVipCardView() {
    return Obx(() => CarouselSlider(
          options: CarouselOptions(
              autoPlay: false,
              height: 174.w,
              enlargeCenterPage: true,
              enlargeStrategy: CenterPageEnlargeStrategy.zoom,
              // 显示比例
              viewportFraction: 0.4,
              pageSnapping: true,
              // 启用无限循环
              enableInfiniteScroll: true,
              initialPage: 0,
              onPageChanged: (index, reason) {
                if (controller.tabIndex.value == 0) {
                  controller.currentVipCard.value = controller.vipList[index];
                } else {
                  controller.currentChatCard.value = controller.chatList[index];
                }
              }),
          items: controller.tabIndex.value == 0
              ? controller.vipList.map((item) {
                  return _buildCardItemView(item);
                }).toList()
              : controller.chatList.map((item) {
                  return _buildCardItemView(item);
                }).toList(),
        ));
  }

  Widget _buildCardItemView(item) {
    String imagePath =
        item.isActivity == true ? item.activityImg ?? "" : item.cardImg ?? "";
    return ImageView(
      src: imagePath,
      width: 134.w,
      height: 174.w,
      fit: BoxFit.fill,
      borderRadius: BorderRadius.circular(8.w),
    );

    ///先保留后面看要不要删
    // return SizedBox(
    //   width: 134.w,
    //   height: 174.w,
    //   child: Stack(
    //     alignment: Alignment.bottomCenter,
    //     children: [
    //       ImageView(
    //         src: item.activityImg ?? item.cardImg ?? "",
    //         width: 134.w,
    //         height: 174.w,
    //         fit: BoxFit.fill,
    //         borderRadius: BorderRadius.circular(8.w),
    //       ),
    //       Positioned(
    //           left: 14.w,
    //           right: 14.w,
    //           bottom: 0,
    //           child: Column(
    //             mainAxisAlignment: MainAxisAlignment.center,
    //             crossAxisAlignment: CrossAxisAlignment.center,
    //             mainAxisSize: MainAxisSize.min,
    //             children: [
    //               TextView(
    //                 text: item.cardName ?? "",
    //                 color: item.cardType == 1
    //                     ? COLOR.color_B65E04
    //                     : item.cardType == 5
    //                         ? COLOR.color_BA226E
    //                         : COLOR.color_B65E04,
    //                 fontSize: 20.w,
    //               ),
    //               12.verticalSpace,
    //               TextView(
    //                 text: "¥${item.disPrice ?? 0}",
    //                 color: COLOR.color_B65E04,
    //                 fontSize: 16.w,
    //               ),
    //               8.verticalSpace,
    //               TextView(
    //                 text: "原价${item.price ?? 0}",
    //                 color: COLOR.color_F5F5F5,
    //                 fontSize: 11.w,
    //                 decoration: TextDecoration.lineThrough,
    //                 decorationColor: COLOR.white,
    //               ),
    //               10.verticalSpace,
    //               AppBgView(
    //                 text: item.desc ?? "",
    //                 // 默认值处理
    //                 height: 24.w,
    //                 radius: 12.w,
    //                 textSize: 12,
    //                 backgroundColor: COLOR.black,
    //                 textColor: COLOR.white,
    //               ),
    //               5.verticalSpace,
    //             ],
    //           )),
    //     ],
    //   ),
    // );
  }

  ///VIP权益说明、积分兑换
  _buildVIPRightsDescriptionView() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(12.w),
          topRight: Radius.circular(12.w),
        ),
      ),
      child: Column(
        children: [
          Image.asset(
            AppImagePath.img_mine_vip_title,
            height: 38.w,
          ),

          ///权益说明
          15.verticalSpace,
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 31.w),
            child: Obx(() {
              return controller.tabIndex.value == 1
                  ? Image.asset(AppImagePath.vip_description_chat,
                      width: double.infinity, fit: BoxFit.fitWidth)
                  : _buildVIPbody();
            }),
          ),

          ///分割线
          20.verticalSpace,
          Divider(
            height: 2.w,
            color: COLOR.color_F0F0F0,
          ),

          ///积分兑换
          20.verticalSpace,
          _buildPointsRedemptionView(),
        ],
      ),
    );
  }

  _buildVIPbody() {
    if (controller.currentVipCard.value.cardType == 15) {
      String desc = controller.currentVipCard.value.desc ?? "";
      return SizedBox(
        width: double.infinity,
        child: Text(
          desc,
          style: TextStyle(
            color: COLOR.color_773D38,
            fontSize: 16.w,
            fontWeight: FontWeight.w600,
            height: 1.8,
            overflow: TextOverflow.ellipsis,
          ),
          textAlign: TextAlign.center,
        ),
      );
    } else {
      String imagePath = AppImagePath.vip_description_default;
      if (controller.currentVipCard.value.cardType == 12) {
        imagePath = AppImagePath.vip_descripton_wz;
      } else if (controller.currentVipCard.value.cardType == 17) {
        imagePath = AppImagePath.vip_descripton_17;
      }
      return Image.asset(
        imagePath,
        width: double.infinity,
        fit: BoxFit.fitWidth,
      );
    }
  }

  ///积分兑换
  _buildPointsRedemptionView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 31.w),
      child: Column(
        children: [
          Row(
            children: [
              TextView(
                text: "积分兑换",
                color: COLOR.color_333333,
                fontSize: 14.w,
              ),
              7.horizontalSpace,
              Obx(() => TextView(
                    text:
                        "当前积分：${controller.exchangeIntegral.value.integral ?? 0}",
                    color: COLOR.color_666666,
                    fontSize: 10.w,
                  )),
              const Spacer(),
              Image.asset(
                AppImagePath.img_vip_earn_points,
                height: 17.w,
                fit: BoxFit.fitHeight,
              ).onTap(() => Get.toShare(tabIndex: 1)),
            ],
          ),
          Obx(() => GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: EdgeInsets.only(top: 14.w),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10.w,
                  childAspectRatio: 106 / 79,
                ),
                itemCount: controller.prizes.length,
                itemBuilder: (BuildContext context, int index) {
                  return _buildPointsItemView(controller.prizes[index]);
                },
              )),
          30.verticalSpace,
        ],
      ),
    );
  }

  ///积分Item
  _buildPointsItemView(PrizeList prize) {
    return AppBgView(
      imagePath: AppImagePath.img_vip_exchange_bg,
      fit: BoxFit.fill,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          TextView(
            text: prize.prizeName ?? "",
            color: COLOR.color_333333,
            fontSize: 14.w,
          ),
          TextView(
            text: "花费${prize.needIntegral ?? 0}积分",
            color: COLOR.color_333333,
            fontSize: 11.w,
          ),
          7.verticalSpace,
        ],
      ),
      onTap: () {
        controller.exChangePrize(prize);
      },
    );
  }

  ///购买按钮
  _buildBuyView() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      color: COLOR.white,
      child: Column(
        children: [
          30.verticalSpace,
          Obx(() => AppBgView(
                text:
                    "¥${controller.tabIndex.value == 0 ? (controller.currentVipCard.value.disPrice ?? 0) : (controller.currentChatCard.value.disPrice ?? 0)} 立即购买",
                height: 41.w,
                radius: 22.w,
                textSize: 16.w,
                backgroundColor: COLOR.color_FABD95,
                textColor: COLOR.color_14151D,
                onTap: () {
                  controller.onSubmitBuy();
                },
              )),
          15.verticalSpace,
          Text.rich(
            TextSpan(
              children: <InlineSpan>[
                TextSpan(
                    text: '支付问题反馈，点击联系',
                    style:
                        TextStyle(color: COLOR.color_666666, fontSize: 12.w)),
                TextSpan(
                  text: '在线客服',
                  style: TextStyle(color: COLOR.color_F52443, fontSize: 12.w),
                  recognizer: TapGestureRecognizer()
                    ..onTap = () {
                      kOnLineService();
                    },
                ),
              ],
            ),
          ),
          21.verticalSpace,
        ],
      ),
    );
  }
}
