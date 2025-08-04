import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_gallery_saver/image_gallery_saver.dart';
import 'package:nantong_app/components/diolog/dialog.dart';
import 'package:nantong_app/launch_code_page.dart';
import 'package:permission_handler/permission_handler.dart';
import 'app_prepare.dart';
import 'http/service/restart_app_dialog.dart';
import 'components/safe_state.dart';
import 'env/environment_service.dart';
import 'generate/app_image_path.dart';
import 'http/api/login.dart';
import 'launch_ad_page.dart';
import 'routes/routes.dart';
import 'utils/color.dart';
import 'utils/utils.dart';
import 'views/mine/frontpage/open_password_page.dart';
import 'zservices/app_service.dart';
import 'zservices/storage_service.dart';
import 'zservices/user_service.dart';
import 'dart:ui' as ui;
import 'package:universal_html/html.dart' as html;

class LaunchPage extends StatefulWidget {
  const LaunchPage({super.key});

  @override
  State<StatefulWidget> createState() => _State();
}

class _State extends SafeState<LaunchPage> {
  final GlobalKey _repaintKey = GlobalKey();
  String _stepTips = '';
  bool _success = false;

  bool _code = false;

  ValueNotifier<bool> appLock = ValueNotifier(false);

  @override
  void initState() {
    _doLoading();
    super.initState();
    appLock.value = Get.find<StorageService>().isAppLock;
  }

  Future<void> _doLoading() async {
    // 检测网络状态
    if (!await _checkNetworkStatus()) {
      await Get.offNamed(Routes.no_net_work);
      RestartAppDialog.show(msg: "没有网络!");
      return;
    }

    // 选线
    if (!await _chooseLine()) {
      RestartAppDialog.show(msg: "选线失败!");
      return;
    }
    // 登陆
    if (!await _login()) {
      RestartAppDialog.show(msg: "登陆失败!");
      return;
    }
    //获取广告
    await fecthAllAds();
    // 一些初始化请求
    final app = Get.find<AppService>();
    app.sendNetworkInitReq();
    // logger.d('AppService sendReqs status >>> $_');

    await _checkShowCode();
    //初始化成功了
    setState(() {
      _success = true;
    });
  }

  ///检查是否显示二维码截屏页面
  Future<void> _checkShowCode() async {
    final app = Get.find<AppService>();
    final hasCode = await app.fetchLandURL();
    if (hasCode) {
      final time = localStore.lastLaunchCodeTime;
      final now = DateTime.now().millisecondsSinceEpoch;
      if (time == 0) {
        ///第一次保存
        _code = true;
        localStore.updateLastLaunchCodeTime(now);
      } else {
        ///超过一天 1天内之弹一次哈
        final more = (now - time) >= 1000 * 3600 * 24;
        if (more) {
          localStore.updateLastLaunchCodeTime(now);
        }
        _code = more;
      }
    }
  }

  Future<bool> _checkNetworkStatus() async {
    if (kIsWeb) return true;
    setState(() {
      _stepTips = '正在检测网络...';
    });
    return Utils.checkNetworkStatus();
  }

  Future<bool> _chooseLine() async {
    if (kIsWeb) return true;
    setState(() {
      _stepTips = '正在选择最佳线路...';
    });
    await AppPrepare.chooseAPILines();
    final ok = Environment.apiLinesOk;
    if (!ok) {
      setState(() {
        _stepTips = '选择线路失败,请检查网络.';
      });
    }
    return ok;
  }

  Future<bool> _login() async {
    setState(() {
      _stepTips = '正在登陆...';
    });
    final localStore = Get.find<StorageService>();
    final token = localStore.token ?? '';
    //本地存储过账号就不用再掉登陆接口了
    if (token.isNotEmpty) {
      ///存储图片域名
      await Get.find<UserService>().updateAPIUserInfo();
      return true;
    }

    final deviceId = localStore.deviceId;
    bool ok = false;
    if (deviceId != null) {
      ok = await loginApi(deviceId);
    }
    if (!ok) {
      setState(() {
        _stepTips = '登陆失败,请检查网络.';
      });
    }
    return ok;
  }

  ///截屏并保存
  Future<bool> shootScr() async {
    try {
      RenderRepaintBoundary boundary = _repaintKey.currentContext!
          .findRenderObject() as RenderRepaintBoundary;
      ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      ByteData? byteData =
          await image.toByteData(format: ui.ImageByteFormat.png);
      Uint8List pngBytes = byteData!.buffer.asUint8List();
      if (kIsWeb) {
        ///
        final blob = html.Blob([pngBytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final _ = html.AnchorElement(href: url)
          ..setAttribute('download', 'screenshot.png')
          ..click();
        html.Url.revokeObjectUrl(url);
        return true;
      } else {
        ///native
        if (await Permission.storage.request().isGranted) {
          final _ = await ImageGallerySaver.saveImage(pngBytes);
          if (_['isSuccess'] == true) showToast('保存成功!');
          return true;
        } else {
          return false;
        }
      }
    } catch (e) {
      return false;
    }
  }

  Widget _buildLoading() => Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImagePath.splash),
          ),
        ),
        alignment: Alignment.center,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(AppImagePath.loading, width: 80.w, height: 80.w),
            10.w.verticalSpaceFromWidth,
            Text(
              _stepTips,
              style: TextStyle(color: COLOR.loading, fontSize: 14.w),
            ),
          ],
        ),
      );

  @override
  Widget build(BuildContext context) {
    Widget child;
    if (!_success) {
      ///未初始化成功
      child = _buildLoading();
    } else {
      ///初始化成功了
      if (_code) {
        ///获取到了码
        child = LaunchCodePage(tap: () async {
          await shootScr();
          setState(() {
            _code = false;
          });
        });
      } else {
        ///没有码
        child = ValueListenableBuilder(
          valueListenable: appLock,
          builder: (context, value, child) => value
              ? OpenPasswordPage(back: () => appLock.value = false)
              : const LaunchAdPage(),
        );
      }
    }
    return RepaintBoundary(
      key: _repaintKey,
      child: Scaffold(body: child),
    );
  }
}
