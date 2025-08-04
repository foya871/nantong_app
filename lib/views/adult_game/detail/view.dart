import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/adult_game_host_type/adult_game_host_type.dart';
// import 'package:nantong_app/components/common_permission_alert.dart';
import 'package:nantong_app/model/adult_game_detail_model/adult_game_detail_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/zservices/user_service.dart';

import 'controller.dart';

class AdultGameDetailPage extends StatefulWidget {
  const AdultGameDetailPage({
    super.key,
  });

  @override
  State<AdultGameDetailPage> createState() => _AdultGameDetailPageState();
}

class _AdultGameDetailPageState extends State<AdultGameDetailPage> {
  @override
  void initState() {
    super.initState();
  }

  final double _dialogHeight = 282.w;

  final TextStyle _textStyle = TextStyle(
    fontSize: 16.w,
    color: Colors.white,
    letterSpacing: 0,
  );

  Widget _buildHeader(AdultGameDetailModel game) {
    return Stack(
      children: [
        AspectRatio(
          aspectRatio: 400 / 240,
          child: ImageView(src: game.coverPicture ?? ''),
        ),
        Positioned(
          top: 58.w,
          left: 14.w,
          child: GestureDetector(
            onTap: () {
              Get.back();
            },
            child: Image.asset(
              'assets/images/ic_back.png',
              width: 24.w,
              height: 24.w,
            ),
          ),
        ),
        Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.5), // 添加背景颜色和透明度
              ),
              padding: EdgeInsets.symmetric(vertical: 8.w, horizontal: 12.w),
              child: Column(
                children: [
                  // SizedBox(
                  //   width: double.infinity,
                  //   child: Text(
                  //     game.gameName ?? '',
                  //     textAlign: TextAlign.left,
                  //     maxLines: 2,
                  //     style: TextStyle(
                  //         fontSize: 14.w,
                  //         color: Colors.white,
                  //         letterSpacing: 0.44.w,
                  //         overflow: TextOverflow.ellipsis),
                  //   ),
                  // ),
                  SizedBox(
                    height: 2.w,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "V${game.gameVersion}",
                        style: TextStyle(
                          fontSize: 14.w,
                          color: Colors.white,
                          letterSpacing: 0.44.w,
                          fontFamily: "PingFangSC-Medium",
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      SizedBox(
                        width: 60.w,
                        child: GestureDetector(
                          onTap: () {
                            Get.find<AdultGameDetailController>().fav();
                          },
                          child: Image.asset(
                            game.isFavorite == true
                                ? "assets/game/ic_fav_1.png"
                                : "assets/game/ic_fav_0.png",
                            // width: 77.w,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(2.w),
                        child: Center(
                          child: AdultGameHostTypeView(
                            hostTypes: game.hostType ?? [],
                          ),
                        ),
                      )
                    ],
                  )
                ],
              ),
            ))
      ],
    );
  }

  Widget _buildPreview(AdultGameDetailModel game) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.only(left: 5.w, right: 14.w),
            child: Text(
              game.gameName ?? '',
              textAlign: TextAlign.left,
              style: TextStyle(
                  fontSize: 16.w,
                  color: const Color(0xff333333),
                  letterSpacing: 0.5.w,
                  fontWeight: FontWeight.w600),
            ),
          ),
        ),
        SizedBox(
          height: 25.w,
        ),
        Row(
          children: [
            SizedBox(
              width: 14.w,
            ),
            Text(
              "游戏预览",
              textAlign: TextAlign.left,
              style: TextStyle(
                  fontSize: 16.w,
                  color: const Color(0xff333333),
                  letterSpacing: 0.5.w,
                  fontWeight: FontWeight.w600),
            )
          ],
        ),
        SizedBox(
          height: 12.w,
        ),
        SizedBox(
          width: double.infinity,
          height: 104.w,
          // padding: EdgeInsets.only(left: 14.w),
          child: ListView.separated(
              // shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.only(left: 14.w, right: 14.w),
              itemBuilder: (context, index) {
                // return Text(game.publicityList![index]);
                return AspectRatio(
                  aspectRatio: 182 / 104,
                  child: ClipRRect(
                      borderRadius: BorderRadius.circular(4.w),
                      child: ImageView(src: game.publicityList![index])),
                );
              },
              separatorBuilder: (context, index) {
                return SizedBox(
                  width: 8.w,
                );
              },
              itemCount: game.publicityList?.length ?? 0),
        )
      ],
    );
  }

  Widget _buildTexts(AdultGameDetailModel game) {
    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 14.w,
            ),
            Text(
              "游戏简介",
              style: TextStyle(
                  fontSize: 16.w,
                  color: const Color(0xff333333),
                  letterSpacing: 0.5.w,
                  fontWeight: FontWeight.w600),
            ),
            SizedBox(
              width: 8.w,
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(Routes.adultGameStrategy);
              },
              child: Image.asset(
                "assets/game/ic_2_guide.png",
                width: (192 / 3).w,
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 12.w, horizontal: 14.w),
          child: Text(
            """${game.gameIntroduction}""",
            style: TextStyle(
              fontSize: 12.w,
              letterSpacing: 0.38.w,
              color: const Color(0xffa4a4b2),
            ),
          ),
        )
      ],
    );
  }

  Widget _paddingClipRRectContainer(Widget child) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.w),
        child: Container(
          color: const Color(0xfff52443),
          width: double.infinity,
          child: child,
        ),
      ),
    );
  }

  List<Widget> _buyGame(AdultGameDetailModel game) {
    final userService = Get.find<UserService>();
    String freeText = "";
    if (userService.user.adultGameFreeNum! > 0) {
      freeText = "(会员权益${userService.user.adultGameFreeNum}次解锁)";
    }

    return [
      GetBuilder<AdultGameDetailController>(
        builder: (controller) {
          return _paddingClipRRectContainer(TextButton(
              onPressed: () {
                controller.buyGame();
              },
              child: Text(
                "${game.priceGold}金币解锁$freeText",
                style: _textStyle,
              )));
        },
      ),
    ];
  }

  Widget _viewGameLinks() {
    return GetBuilder<AdultGameDetailController>(builder: (controller) {
      List<Widget> list = [];

      if (controller.game.downUrl != null) {
        list.add(_paddingClipRRectContainer(Padding(
          padding: EdgeInsets.symmetric(vertical: 8.w),
          child: Center(
            child: GestureDetector(
              onTap: () {
                Clipboard.setData(
                    ClipboardData(text: controller.game.downUrl!));
                SmartDialog.showToast('复制成功', alignment: Alignment.center);
                Navigator.pop(context);
              },
              child: Text(
                "安卓下载",
                style: _textStyle,
              ),
            ),
          ),
        )));
      }

      if (controller.game.pcDownUrl != null) {
        if (list.isNotEmpty) {
          list.add(SizedBox(
            height: 13.w,
          ));
        }

        list.add(_paddingClipRRectContainer(Padding(
          padding: EdgeInsets.symmetric(vertical: 8.w),
          child: Center(
            child: GestureDetector(
              onTap: () {
                Clipboard.setData(
                    ClipboardData(text: controller.game.pcDownUrl!));
                SmartDialog.showToast('复制成功', alignment: Alignment.center);
                Navigator.pop(context);
              },
              child: Text(
                "PC端下载",
                style: _textStyle,
              ),
            ),
          ),
        )));
      }

      return _paddingClipRRectContainer(TextButton(
          onPressed: () {
            showDialog(
                context: Get.context!,
                // barrierDismissible: false,
                builder: (context) {
                  return Dialog(
                    child: _buildDialogChildWrap([
                      Text("为了资源不被爆，请不要在线解压文件",
                          style: TextStyle(
                              color: const Color(0xff333333),
                              fontWeight: FontWeight.bold,
                              fontSize: 16.w)),
                      SizedBox(
                        height: 24.w,
                      ),
                      ...list,
                    ]),
                  );
                });
          },
          child: Text(
            "查看链接",
            style: _textStyle,
          )));
    });
  }

  Widget _viewGameCode() {
    return GetBuilder<AdultGameDetailController>(builder: (controller) {
      return GestureDetector(
          onTap: () {
            Clipboard.setData(ClipboardData(text: controller.game.cheatNum!));
            SmartDialog.showToast('复制成功', alignment: Alignment.center);
          },
          child:
              Image.asset("assets/game/bg_copy_code.png", width: (294 / 3).w));
    });
  }

  Widget _buildDialogChildWrap(List<Widget> list) {
    return GetBuilder<AdultGameDetailController>(
      builder: (controller) {
        return Container(
          width: 320.w,
          height: _dialogHeight,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 55.w,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                    border:
                        Border(bottom: BorderSide(color: Color(0xffF0F0F0)))),
                child: Text(
                  "温馨提示",
                  style: TextStyle(
                      color: const Color(0xff333333),
                      fontWeight: FontWeight.bold,
                      fontSize: 16.w),
                ),
              ),
              Padding(padding: EdgeInsets.only(top: 20.w)),
              ...list,
            ],
          ),
        );
      },
    );
  }

  Widget _buyCode() {
    return GetBuilder<AdultGameDetailController>(
      builder: (controller) {
        return TextButton(
            onPressed: () {
              showDialog(
                  context: Get.context!,
                  barrierDismissible: false,
                  builder: (context) {
                    return Dialog(
                      child: _buildDialogChildWrap([
                        Text.rich(TextSpan(children: [
                          TextSpan(
                              text: "${controller.game.cheatNumPrice}金币 ",
                              style: TextStyle(
                                  fontSize: 16.w,
                                  letterSpacing: 0.57.w,
                                  color: const Color(0xfff5008c),
                                  fontWeight: FontWeight.bold)),
                          TextSpan(
                              text: "查看作弊码",
                              style: TextStyle(
                                  color: const Color(0xff333333),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.w)),
                        ])),
                        Padding(padding: EdgeInsets.only(top: 10.w)),
                        Text(
                          "购买之后即可永久使用",
                          style: TextStyle(
                              color: const Color(0xff333333), fontSize: 16.w),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              left: 28.w, right: 28.w, top: 30.w),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              GestureDetector(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 112.w,
                                  height: 36.w,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffeeeeee),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "稍后再说",
                                    style: TextStyle(
                                        color: const Color(0xff666666),
                                        fontSize: 16.w,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  controller.buyGameCode();
                                  Navigator.pop(context);
                                },
                                child: Container(
                                  alignment: Alignment.center,
                                  width: 112.w,
                                  height: 36.w,
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                        begin: Alignment.centerLeft,
                                        end: Alignment.centerRight,
                                        colors: [
                                          Color(0xffF78248),
                                          Color(0xffF52C0F),
                                          Color(0xffF5019A)
                                        ]),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    "立即支付",
                                    style: TextStyle(
                                        color: const Color(0xffffffff),
                                        fontSize: 16.w,
                                        fontWeight: FontWeight.w500),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        )
                      ]),
                    );
                  });
            },
            child: Text(
              "查看作弊码",
              style: TextStyle(
                  color: const Color(0xffdd001b),
                  fontWeight: FontWeight.w700,
                  fontSize: 16.w,
                  letterSpacing: 0,
                  decoration: TextDecoration.underline,
                  decorationColor: const Color(0xffdd001b),
                  decorationStyle: TextDecorationStyle.solid,
                  decorationThickness: 2.0),
            ));
      },
    );
  }

  List<Widget> _buyedGame(AdultGameDetailModel game) {
    if (game.hasCheatNum == false) {
      return [
        _viewGameLinks(),
      ];
    }

    if (game.isLockCheatNum == false) {
      return [_viewGameLinks(), _buyCode()];
    }
    return [_viewGameLinks(), _viewGameCode()];
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AdultGameDetailController>(
      builder: (controller) {
        return Scaffold(
          body: Column(
            children: controller.game.gameId != null
                ? [
                    Expanded(
                        child: SingleChildScrollView(
                      padding: EdgeInsets.only(bottom: 30.w),
                      child: Column(
                        children: [
                          _buildHeader(controller.game),
                          SizedBox(height: 25.w),
                          _buildPreview(controller.game),
                          SizedBox(height: 15.w),
                          _buildTexts(controller.game),
                          // _buildTexts(controller.game),
                          // _buildTexts(controller.game),
                          // _buildTexts(controller.game),
                        ],
                      ),
                    )),
                    SizedBox(
                      height: 117.w,
                      width: double.infinity,
                      child: Container(
                        color: const Color(0xffFEF3F4),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: controller.game.isLock == true
                              ? _buyedGame(controller.game)
                              : _buyGame(controller.game),
                          // children: [
                          //   _buyGameButton(controller.game),
                          //   // controller.game. _buyCodeButton
                          // ],
                        ),
                      ),
                    )
                  ]
                : [],
          ),
        );
      },
    );
  }
}
