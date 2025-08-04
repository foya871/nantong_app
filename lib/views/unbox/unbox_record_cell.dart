import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/easy_toast.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/model/community/archive_model.dart';
import 'package:nantong_app/utils/color.dart';
import 'package:nantong_app/utils/extension.dart';
import 'package:nantong_app/utils/utils.dart';

import '../../components/diolog/dialog.dart';

class UnboxRecordCell extends StatelessWidget {
  UnboxRecordCell({
    super.key,
    required this.model,
  });

  final ArchiveModel model;
  final RxBool isExpanded = true.obs;

  @override
  Widget build(BuildContext context) {
    var typeTxt = '';
    if (model.type != null) {
      if (model.type == 'phone') {
        typeTxt = '手机号';
      } else if (model.type == 'qq') {
        typeTxt = 'QQ号';
      } else if (model.type == 'weibo') {
        typeTxt = '微博账号';
      } else if (model.type == 'identity') {
        typeTxt = '身份证号';
      }
    }
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: COLOR.color_222222,
        borderRadius: BorderRadius.circular(6.w),
      ),
      child: Column(
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: <Widget>[
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      '${Utils.dateFmt(model.createdAt ?? '', [
                            'yyyy',
                            '.',
                            'mm',
                            '.',
                            'dd'
                          ])}查询',
                      style: TextStyle(
                        color: COLOR.white,
                        fontSize: 14.w,
                      ),
                    ),
                    Text(
                      '$typeTxt：${model.accountNo ?? ''}',
                      style: TextStyle(
                        color: COLOR.color_b940ff,
                        fontSize: 13.w,
                      ),
                    ),
                  ],
                ),
              ),
              Image.asset(
                AppImagePath.unbox_record_copy,
                width: 77.w,
                height: 32.w,
              ).onOpaqueTap(() async {
                await Clipboard.setData(ClipboardData(text: model.info ?? ''));
                showToast('复制成功');
              }),
            ],
          ),
          Obx(() => Text(
                model.info ?? '',
                style: TextStyle(
                  color: COLOR.white,
                  fontSize: 14.w,
                ),
                maxLines: isExpanded.value ? null : 4,
                overflow: isExpanded.value
                    ? TextOverflow.visible
                    : TextOverflow.ellipsis,
              )).marginOnly(top: 10.w),
          Obx(() => Image.asset(
                isExpanded.value
                    ? AppImagePath.unbox_shrink
                    : AppImagePath.unbox_expand,
                width: 46.w,
                height: 19.w,
              )).marginOnly(top: 12.w).onOpaqueTap(() {
            isExpanded.value = !isExpanded.value;
          }),
        ],
      ).marginAll(10.w),
    ).marginOnly(left: 15.w, right: 15.w, bottom: 10.w);
  }
}
