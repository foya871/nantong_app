import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class AdultGameStrategyPage extends StatelessWidget {
  const AdultGameStrategyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xff9562ff),
        appBar: AppBar(
          leading: IconButton(
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
              size: 18.w,
            ),
            onPressed: () {
              Get.back();
            },
          ),
          backgroundColor: const Color(0xff9562ff),
          title: Text(
            "新手攻略",
            style: TextStyle(fontSize: 18.w, color: Colors.white),
          ),
        ),
        body: SingleChildScrollView(
          child: Image.asset('assets/images/guide.png'),
        ),
      ),
    );
  }
}
