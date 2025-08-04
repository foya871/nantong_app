import 'package:easy_refresh/easy_refresh.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_controller.dart';
import 'package:nantong_app/components/base_refresh/base_refresh_page_counter.dart';
import 'package:nantong_app/http/service/api_service.dart';
import 'package:nantong_app/model/mine/fans_follower_model.dart';
import 'package:nantong_app/model/mine/official_community_model.dart';
import 'package:android_dynamic_icon/android_dynamic_icon.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/http/service/api_service.dart';
import 'package:nantong_app/model/announcement/announcement.dart';
import 'package:nantong_app/model/mine/mine_tabconfigs_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/views/mine/frontpage/account_credentials_page.dart';
import 'package:nantong_app/zservices/user_service.dart';
import 'package:tuple/tuple.dart';

class BloggerPersonPageController extends GetxController {
  var title = '粉丝'.obs;
  final userService = Get.find<UserService>();
  var isFirstShow = false.obs;
  List<Tuple2> hideApps = [];
  List<Tuple2> myFunctions = [];
  final List tabs = [
    '视频',
    'G圈',
    '刷片',
    '合集' '喜欢',
    '收藏',
  ];

  ///活动
  Rx<MineTabconfigsModel> activityConfig = MineTabconfigsModel().obs;

  ///促销
  Rx<MineTabconfigsModel> promotionConfig = MineTabconfigsModel().obs;

  //切换图标
  final List<String> iconList = [
    'MainActivity',
    'IconOne',
    'IconTwo',
    'IconThree',
    'IconFour',
    'IconFive',
    'IconSix',
    'IconSeven'
  ];
  final _androidDynamicIconPlugin = AndroidDynamicIcon();
  String appUrl = "";
  @override
  void onInit() {
    super.onInit();
    if (GetPlatform.isAndroid) {
      AndroidDynamicIcon.initialize(classNames: iconList);
    }
    initViewDatas();
    getConfig();
    getAppUrl();
    if (GetPlatform.isAndroid) {
      if (!isFirstShow.value &&
          (userService.user.account != null &&
              userService.user.account!.isNotEmpty)) {
        // showAccountCredentialsDialog(Get.context!);
        isFirstShow.value == true;
      }
    }
  }

  void initViewDatas() {
    ///加载隐藏APP
    if (GetPlatform.isAndroid) {
      hideApps.add(const Tuple2(AppImagePath.img_change_desktop_one, "计算器"));
      hideApps.add(const Tuple2(AppImagePath.img_change_desktop_two, "网易云"));
      hideApps.add(const Tuple2(AppImagePath.img_change_desktop_three, "球球英雄"));
      hideApps.add(const Tuple2(AppImagePath.img_change_desktop_four, "图片处理"));
      hideApps.add(const Tuple2(AppImagePath.img_change_desktop_five, "第五人格"));
    }

    ///加载 我的 相关的功能
    myFunctions.add(const Tuple2(AppImagePath.mine_my_releases, "我的发布"));
    myFunctions.add(const Tuple2(AppImagePath.mine_my_purchase, "我的购买"));
    if (GetPlatform.isAndroid) {
      myFunctions.add(const Tuple2(AppImagePath.mine_my_downloader, "我的下载"));
    }
    myFunctions.add(const Tuple2(AppImagePath.mine_my_favorites, "我的收藏"));
    myFunctions.add(const Tuple2(AppImagePath.mine_ppchigua, "他他吃瓜"));
    myFunctions.add(const Tuple2(AppImagePath.mine_customer_service, "男神客服"));
    myFunctions.add(const Tuple2(AppImagePath.mine_application_center, "应用中心"));
  }

  onClick(String title) {
    switch (title) {
      case '设置':
        Get.toNamed(Routes.settingpage);
        break;
      case '签到':
        Get.toShare(tabIndex: 1);
        break;
      case '登录':
        Get.toNamed(Routes.loginregist);
        break;
      case '编辑资料':
        Get.toNamed(Routes.edituserinfo);
        break;
      case '粉丝':
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "粉丝"});
        break;
      case '关注':
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "关注"});
        break;
      case '获赞':
        break;

      case '社工查档':
        Get.toNamed(Routes.socialWorkerPage, parameters: {'title': "关注"});
        break;
      case 'VIP':
        Get.toNamed(Routes.vip);
        break;
      case '金币充值':
        Get.toNamed(Routes.recharge);
        break;
      case '推广赚钱':
        Get.toShare();
        break;
      case '计算器':
        changeIcon(1);
        break;
      case '网易云':
        changeIcon(2);
        break;
      case '球球英雄':
        changeIcon(3);
        break;
      case '图片处理':
        changeIcon(4);
        break;
      case '第五人格':
        changeIcon(5);
        break;
      case '我的发布':
        Get.toNamed(Routes.minesrelease);
        break;
      case '我的购买':
        Get.toNamed(Routes.buy);
        break;
      case '我的下载':
        Get.toNamed(Routes.download);
        break;
      case '我的收藏':
        Get.toNamed(Routes.favorite);
        break;
      case '他他吃瓜':
        Get.toNamed(Routes.mine_fans_followers, parameters: {'title': "加群聊骚"});
        break;
      case '男神客服':
        kOnLineService();
        break;
      case '应用中心':
        if (appUrl.isEmpty) {
          showToast("暂无应用推荐");
        } else {
          jumpExternalAddress(appUrl, null);
        }
        break;
      case '活动':
        Get.toNamed(Routes.groupbuymemberspage);
        break;
      case '兑换会员':
        Get.toNamed(Routes.exchangevippage);
        break;
      case '邀请码':
        Get.toNamed(Routes.invitecodepage);
        break;
      default:
        break;
    }
  }

  showAccountCredentialsDialog(BuildContext context) {
    SmartDialog.show(
      clickMaskDismiss: true,
      builder: (context) {
        return const AccountCredentialsPage();
      },
    );
  }

  Future getConfig() async {
    try {
      final configs = await httpInstance.get(
          url: "sys/mineConfig", complete: MineTabconfigsModel.fromJson);
      if (configs.isEmpty) return;
      for (int i = 0; i < configs.length; i++) {
        if (configs[i].type == 1) {
          activityConfig.value = configs[i];
        } else if (configs[i].type == 2) {
          promotionConfig.value = configs[i];
        }
      }
      update();
    } catch (_) {
      return null;
    }
  }

  String getVipTypeToImagePath() {
    String imagePath = '';
    if (userService.user.vipType == 3) {
      imagePath = AppImagePath.mine_vip_week;
    } else if (userService.user.vipType == 5) {
      imagePath = AppImagePath.mine_vip_month;
    } else if (userService.user.vipType == 7) {
      imagePath = AppImagePath.mine_vip_year;
    } else if (userService.user.vipType == 9) {
      imagePath = AppImagePath.mine_vip_perpetual;
    } else if (userService.user.vipType == 12) {
      imagePath = AppImagePath.mine_vip_king;
    }
    return imagePath;
  }

  String getVipTypeToVipName() {
    String vipName = '';
    if (userService.user.vipType == 3) {
      vipName = "周卡会员";
    } else if (userService.user.vipType == 5) {
      vipName = "月卡会员";
    } else if (userService.user.vipType == 7) {
      vipName = "年卡会员";
    } else if (userService.user.vipType == 9) {
      vipName = "永久会员";
    } else if (userService.user.vipType == 12) {
      vipName = "王者会员";
    }
    return vipName;
  }

  void changeIcon(int index) {
    if (GetPlatform.isAndroid) {
      showAlertDialog(
        Get.context!,
        backgroundColor: COLOR.white,
        title: "温馨提示",
        titleTextColor: COLOR.color_333333,
        message: "更换LOGO后，返回主页等待一分钟左右\n再重新进入可正常使用",
        messageTextColor: COLOR.color_333333,
        messageTextAlign: TextAlign.center,
        leftBgColor: COLOR.color_EEEEEE,
        leftTextColor: COLOR.color_666666,
        rightImage: AppImagePath.img_login_btn,
        rightTextColor: COLOR.white,
        onRightButton: () {
          changeIcons(index);
        },
      );
    }
  }

  Future<void> changeIcons(int index) async {
    await _androidDynamicIconPlugin
        .changeIcon(classNames: [iconList[index], '']);
  }

  Future<void> getAppUrl() async {
    final ann = await httpInstance.get<AnnouncementModel>(
        url: 'sys/ann', complete: AnnouncementModel.fromJson);
    if (ann is AnnouncementModel) {
      appUrl = ann.appCenterUrl!;
    }
  }
}
