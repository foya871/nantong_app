import 'package:easy_rich_text/easy_rich_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/adult_game_model/game_list_info_model.dart';
import 'package:nantong_app/routes/routes.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/zservices/user_service.dart';

import '../../assets/styles.dart';
import '../../http/api/api.dart';
import '../../model/message/same_user_model.dart';
import '../../utils/color.dart';
import '../image_view.dart';

class SearchTopCell extends StatelessWidget {
  final List<SameUserModel> sameModel;
  final String topLabel;

  const SearchTopCell(
      {super.key, required this.sameModel, required this.topLabel});

  _buildTop() {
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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildTop(),
          14.verticalSpace,
          sameModel.isEmpty
              ? const SizedBox.shrink()
              : SizedBox(
                  height: 140.w,
                  child: ListView.separated(
                    padding: EdgeInsets.zero,
                    scrollDirection: Axis.horizontal,
                    itemCount: sameModel.length,
                    itemBuilder: (BuildContext context, int index) {
                      var item = sameModel[index];
                      return Container(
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
                                color:
                                    COLOR.color_B93FFF.withValues(alpha: 0.35),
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
                    separatorBuilder: (BuildContext context, int index) {
                      return 8.horizontalSpace;
                    },
                  ),
                ),
        ],
      ),
    );
  }
}
