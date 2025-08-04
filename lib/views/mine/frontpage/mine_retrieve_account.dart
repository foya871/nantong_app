import 'package:nantong_app/utils/ad_jump.dart';
import 'package:nantong_app/views/mine/frontpage/controller/retrieve_account_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../assets/styles.dart';
import '../../../routes/routes.dart';
import '../../../utils/color.dart';

class MineRetrieveAccount extends StatelessWidget {
  const MineRetrieveAccount({super.key});

  @override
  Widget build(BuildContext context) {
    final bgColor = Styles.color.bgColor;

    Future<void> onRetrieveClick(RetrieveAccountController controller) async {
      var data = await Get.toNamed(Routes.scannercode);
      if (data != null) {
        controller.identifyTheQRCode(data);
      }
    }

    void onClick(int index) {
      switch (index) {
        case 1:
          Navigator.pop(context);
          break;
        case 3:
          kOnLineService();
          break;
      }
    }

    return Scaffold(
        backgroundColor: bgColor,
        appBar: AppBar(
          leading: IconButton(
            iconSize: 20.w,
            icon: const Icon(
              Icons.arrow_back_ios,
              color: Colors.white,
            ),
            onPressed: () => onClick(1),
          ),
          title: Text("找回账号",
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 17.sp,
                fontWeight: FontWeight.w500,
              )),
          centerTitle: true,
          bottom: PreferredSize(
            preferredSize: const Size.fromHeight(1),
            child: Container(
              decoration: BoxDecoration(
                border: Border(
                    bottom: BorderSide(color: COLOR.hexColor("#4d393549"))),
              ),
            ),
          ),
        ),
        body: GetBuilder<RetrieveAccountController>(
            init: RetrieveAccountController(),
            builder: (controller) {
              return Container(
                padding: EdgeInsets.only(top: 20.w, left: 10.w, right: 10.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    InkWell(
                      highlightColor: bgColor,
                      splashColor: bgColor,
                      onTap: () => onRetrieveClick(controller),
                      child: _buildContent('扫描账号凭证找回'),
                    ),
                    const Padding(padding: EdgeInsets.only(top: 23)),
                    InkWell(
                      highlightColor: bgColor,
                      splashColor: bgColor,
                      onTap: () => onClick(3),
                      child: _buildContent('联系客服找回'),
                    ),
                  ],
                ),
              );
            }));
  }

  Widget _buildContent(String title) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flex(
          direction: Axis.horizontal,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontSize: 14.sp,
                  color: Colors.white,
                ),
              ),
            ),
            Image.asset(
              "assets/mine/img_mine_right.png",
              width: 7.w,
              height: 12.w,
            ),
          ],
        ),
        Padding(padding: EdgeInsets.only(top: 16.w)),
        Container(
          width: double.maxFinite,
          height: 2.w,
          color: COLOR.hexColor('#12ffffff'),
        ),
      ],
    );
  }
}
