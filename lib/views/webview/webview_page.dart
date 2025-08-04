import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';
import 'package:nantong_app/http/api/login.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/views/mine/game/dialog.dart';

class AppWebViewPage extends StatefulWidget {
  final String url;
  final bool showScrollBar;

  const AppWebViewPage({
    super.key,
    required this.url,
    this.showScrollBar = false,
  });

  @override
  State<AppWebViewPage> createState() => _AppWebViewPageState();
}

class _AppWebViewPageState extends State<AppWebViewPage> {
  InAppWebViewController? _webViewController;
  final gestureRecognizers = <Factory<DragGestureRecognizer>>{}
    ..add(Factory<VerticalDragGestureRecognizer>(
      () => VerticalDragGestureRecognizer(),
    ))
    ..add(Factory<HorizontalDragGestureRecognizer>(
      () => HorizontalDragGestureRecognizer(),
    ));

  @override
  void dispose() {
    _webViewController?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Column(children: [
          Expanded(
            child: InAppWebView(
              gestureRecognizers: gestureRecognizers,
              initialSettings: InAppWebViewSettings(
                verticalScrollBarEnabled: widget.showScrollBar,
                horizontalScrollBarEnabled: widget.showScrollBar,
              ),
              initialUrlRequest: URLRequest(url: WebUri(widget.url)),
              onWebViewCreated: (controller) {
                _webViewController = controller;
                // _addListeners(controller);
              },
              onConsoleMessage: (controller, consoleMessage) async {
                final event = consoleMessage.message;
                final ok = event == 'undefined' ||
                    event == 'wallet' ||
                    event == 'startWallet';
                if (ok) {
                  _jump2Wallet();
                }
                if (event == 'back') Get.back();
                if (event == 'auth') {
                  showAlertDialog(
                    Get.context!,
                    title: '温馨提示',
                    message: 'token过期，请点击确定重新初始化',
                    isSingleButton: true,
                    onRightButton: () async {
                      Get.back();
                      await loginApi(localStore.deviceId ?? '');
                      jump2Ai();
                    },
                  );
                }
              },
            ),
          ),
        ]),
      ),
    );
  }

  void _jump2Wallet() => Get.toNamed(Routes.recharge);

  void _addListeners(InAppWebViewController controller) {
    controller.addJavaScriptHandler(
      handlerName: 'wallet',
      callback: (args) {
        _jump2Wallet();
        return {'test'};
      },
    );

    controller.addJavaScriptHandler(
      handlerName: 'startWallet',
      callback: (args) {
        _jump2Wallet();
        return {'test'};
      },
    );

    controller.addJavaScriptHandler(
        handlerName: "wallet",
        callback: (arr) {
          _jump2Wallet();
        });
  }
}
