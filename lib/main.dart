/*
 * @Author: wangdazhuang
 * @Date: 2024-08-15 17:14:24
 * @LastEditTime: 2025-01-16 11:26:46
 * @LastEditors: wangdazhuang
 * @Description: 
 * @FilePath: /nantong_app/lib/main.dart
 */

import 'package:nantong_app/app.dart';
import 'package:flutter/material.dart';
import 'package:media_kit/media_kit.dart';

import 'app_prepare.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  await AppPrepare.init();
  runApp(const MainApp());
}
