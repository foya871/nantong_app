import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/views/community/controllers/topic_classify_page_controller.dart';
import 'package:nantong_app/views/community/views/topic_classify_cell.dart';
import 'package:nantong_app/views/community/views/topic_list_page.dart';

class TopicClassifyPage extends GetView<TopicClassifyPageController> {
  const TopicClassifyPage({super.key});

  AppBar _buildAppBar() {
    return AppBar(
      shadowColor: const Color.fromRGBO(0, 0, 0, 0),
      iconTheme: const IconThemeData(color: COLOR.white),
      title: Text(
        '话题圈',
        style: TextStyle(
          color: COLOR.white,
          fontSize: 16.w,
        ),
      ),
      titleSpacing: 0,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Row(
        children: <Widget>[
          Obx(
            () {
              return SizedBox(
                width: 90.w,
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: controller.topicClassify.length,
                  itemBuilder: (context, index) => TopicClassifyCell(
                    data: controller.topicClassify[index],
                  ).onOpaqueTap(() {
                    controller.notifyDataSetChanged(index);
                  }),
                ),
              );
            },
          ),
          Expanded(
            child: Obx(() {
              return controller.classifyId.value != 0
                  ? TopicListPage(
                      classifyId: controller.classifyId.value,
                    ).marginOnly(left: 8.w, right: 14.w)
                  : const SizedBox.shrink();
            }),
          ),
        ],
      ),
    );
  }
}
