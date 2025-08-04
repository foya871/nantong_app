import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_widget.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/enum.dart';
import 'package:nantong_app/utils/events.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/initAdvertisementInfo.dart';

import 'same_page_controller.dart';

class SamePage extends StatefulWidget {
  final int loadType;
  final String province;
  final String city;
  const SamePage(
      {super.key,
      required this.loadType,
      required this.province,
      required this.city});

  @override
  State<SamePage> createState() => _SamePageState();
}

class _SamePageState extends State<SamePage> {
  late SamePageController controller;
  AdPlaceEnum place = AdPlaceNameEnum.THREE_LIST_VERTICAL;

  StreamSubscription? subscription;
  StreamSubscription? locationEvent;
  StreamSubscription? clearLocationEvent;
  String tag = '';
  final ad = initWeightAdvertisementInfo(AdPlaceNameEnum.INSERT_COMMON);

  RxString locationString = "".obs;
  List<String> municipalityItems = ["北京", "上海", "天津", "重庆"];
  List<String> specialZone = ["香港", "澳门"];

  @override
  void initState() {
    tag = "SamePage_${widget.loadType}";
    controller = Get.put(
        SamePageController(widget.loadType, widget.province, widget.city),
        tag: tag);
    subscription = eventBus.on<QueryEvent>().listen((event) {
      if (event.queryModel.loadType == widget.loadType) {
        controller.initQuery(event.queryModel);
      }
    });
    locationEvent = eventBus.on<LocationEvent>().listen((event) {
      if (event.loadType == widget.loadType) {
        if (municipalityItems.contains(event.provinces)) {
          locationString.value = "${event.cityName}市";
        } else if (specialZone.contains(event.provinces)) {
          locationString.value = "${event.provinces}特区";
        } else {
          locationString.value = "${event.provinces}省${event.cityName}市";
        }
        controller.queryModel.cityName = event.cityName;
        controller.initQuery(controller.queryModel);
      }
    });
    // clearLocationEvent = eventBus.on<ClearLocationEvent>().listen((event) {
    //   if (event.loadType != widget.loadType) {
    //     locationString.value = "";
    //     controller.queryModel.cityName =
    //         controller.userService.user.cityName ?? "";
    //     controller.initQuery(controller.queryModel);
    //   }
    // });
    WidgetsBinding.instance.addPostFrameCallback((callback) {
      if (mounted) {}
    });

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BaseRefreshWidget(controller,
        child: GetBuilder<SamePageController>(
            assignId: true,
            tag: tag,
            builder: (_) {
              return Stack(
                children: [
                  CustomScrollView(
                    slivers: [
                      TextView(
                        text: "由于您的交互数据较少，我们还不了解你哦。但是他们都很受人喜欢你也可以和他们聊聊",
                        fontSize: 12.w,
                        color: COLOR.hexColor("#717171"),
                      ).marginOnly(left: 14.w, right: 14.w).sliver,
                      if (controller.totalCount > 0)
                        SliverPadding(
                          padding: EdgeInsets.only(
                              left: 14.w, right: 14.w, top: 28.w),
                          sliver: SliverList.builder(
                              itemCount: controller.sameUserItems.length,
                              itemBuilder: (context, index) {
                                var blogger = controller.sameUserItems[index];
                                return Container(
                                  height: 60.w,
                                  alignment: Alignment.centerLeft,
                                  margin: EdgeInsets.only(bottom: 20.w),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Stack(
                                            children: [
                                              ImageView(
                                                src: blogger.logo ?? "",
                                                width: 60.w,
                                                height: 60.w,
                                                borderRadius:
                                                    BorderRadius.circular(60.w),
                                              ),
                                              Positioned(
                                                  right: 4.w,
                                                  bottom: 0.w,
                                                  child: Container(
                                                    width: 10.w,
                                                    height: 10.w,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10.w),
                                                        color: COLOR.hexColor(
                                                            "#00EC66")),
                                                  )),
                                            ],
                                          ),
                                          Column(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              TextView(
                                                text: blogger.nickName ?? "",
                                                fontSize: 14.w,
                                                color:
                                                    COLOR.hexColor("#ffffff"),
                                              ),
                                              Row(
                                                children: [
                                                  TextView(
                                                    text:
                                                        "与${blogger.totalGuessNum}位用户性趣相似度，高达",
                                                    fontSize: 12.w,
                                                    color: COLOR
                                                        .hexColor("#a4a4b2"),
                                                  ),
                                                  TextView(
                                                    text:
                                                        "${blogger.guessRate}%",
                                                    fontSize: 12.w,
                                                    color: COLOR
                                                        .hexColor("#b940ff"),
                                                  ),
                                                ],
                                              ),
                                            ],
                                          ).paddingLeft(5),
                                        ],
                                      ),
                                      ImageView(
                                        src: AppImagePath.sayhi,
                                        width: 88.w,
                                        height: 30.w,
                                      ).onOpaqueTap(() async {
                                        await controller.sayHi(blogger);
                                        Get.toChat(
                                            userId: blogger.userId ?? 0,
                                            userNickName:
                                                "${blogger.nickName}");
                                      }),
                                    ],
                                  ),
                                );
                              }),
                        )
                    ],
                  ),
                  Positioned(
                    bottom: 0,
                    child: Obx(() {
                      return controller.greetCount.value > 0
                          ? Container(
                              width: 400.w,
                              height: 40.w,
                              decoration: BoxDecoration(
                                color: COLOR.hexColor("#313131"),
                              ),
                              padding: EdgeInsets.only(left: 14.w, right: 14.w),
                              child: Row(
                                children: [
                                  ImageView(
                                    src: AppImagePath.thmessage,
                                    width: 20.w,
                                    height: 20.w,
                                  ).paddingRight(5),
                                  TextView(
                                    text:
                                        "今天有 ${controller.greetCount.value}位 用户通过【同好性趣】认识",
                                    fontSize: 12.w,
                                    color: COLOR.hexColor("#fee041"),
                                  ),
                                ],
                              ),
                            )
                          : const SizedBox();
                    }),
                  )
                ],
              );
            }));
  }

  @override
  void dispose() {
    subscription?.cancel();
    locationEvent?.cancel();
    clearLocationEvent?.cancel();
    super.dispose();
  }
}
