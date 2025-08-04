import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:infinite_scroll_pagination/infinite_scroll_pagination.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';

import '../../../../components/image_view.dart';
import '../../../../components/text_view.dart';
import '../../../../http/api/api.dart';
import '../../../../model/message/same_user_model.dart';
import '../../../../utils/color.dart';
import 'search_top_guess_uesr_controller.dart';

class SearchTopGuessUesrPage extends StatelessWidget {
  const SearchTopGuessUesrPage({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<SearchTopGuessUesrController>(
      init: SearchTopGuessUesrController(),
      builder: (controller) {
        return Container(
          padding: EdgeInsets.symmetric(horizontal: 14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              controller.topTags.isNotEmpty
                  ? _buildTop(controller.topTags)
                  : const SizedBox(),
              controller.pagingController.itemList?.isNotEmpty == true
                  ? SizedBox(
                      height: 150.w,
                      child: PagedListView.separated(
                        scrollDirection: Axis.horizontal,
                        pagingController: controller.pagingController,
                        separatorBuilder: (context, index) {
                          return 8.horizontalSpace;
                        },
                        builderDelegate: PagedChildBuilderDelegate<SameUserModel>(
                          itemBuilder: (context, item, index) {
                            return Container(
                              margin: EdgeInsets.only(top: 10.w),
                              width: 98.w,
                              decoration: BoxDecoration(
                                  color: COLOR.color_292929,
                                  borderRadius: BorderRadius.circular(8.w)),
                              child: Column(
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    width: 98.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          topRight: Radius.circular(8.w),
                                          topLeft: Radius.circular(8.w)),
                                      color: COLOR.color_B93FFF
                                          .withValues(alpha: 0.35),
                                    ),
                                    height: 26.w,
                                    child: TextView(
                                      text:
                                          '你们兴趣相似度${((item.guessRate ?? 0) * 100).toInt()}%',
                                      color: Colors.white,
                                      fontSize: 9.w,
                                    ),
                                  ),
                                  12.verticalSpace,
                                  ImageView(
                                    src: item.logo ?? "",
                                    width: 50.w,
                                    height: 50.w,
                                    borderRadius: BorderRadius.circular(25.w),
                                  ),
                                  12.verticalSpace,
                                  TextView(
                                    fontWeight: FontWeight.w500,
                                    text: item.nickName ?? "",
                                    color: Colors.white,
                                    fontSize: 14.w,
                                  ),
                                  7.verticalSpace,
                                ],
                              ),
                            ).onOpaqueTap(() {
                              Api.addGreetRecord(item.userId ?? 0);
                              Get.toBloggerDetail(userId: item.userId ?? 0);
                            });
                          },
                        ),
                      ),
                    )
                  : const SizedBox(),
            ],
          ),
        );
      },
    );
  }

  _buildTop(String topLabel) {
    return EasyRichText('你们兴趣相似度很高，近期Ta们也爱 $topLabel 内容',
        defaultStyle: TextStyle(
          color: COLOR.white,
          fontSize: 12.w,
        ),
        patternList: [
          EasyRichTextPattern(
            targetString: topLabel,
            style: TextStyle(
              color: COLOR.color_B93FFF,
              fontSize: 12.w,
            ),
          )
        ]);
  }
}
