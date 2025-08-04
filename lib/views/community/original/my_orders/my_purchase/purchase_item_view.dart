import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';

class PurchaseItemView extends StatelessWidget {
  /// 1:我的购买-待收货
  /// 2:我的购买-已收货
  final int type;
  final String title;
  final List<String> images;
  final String belongsLogo;
  final int price;
  final int orderStatus;
  final String orderNo;
  final String orderEndAt;
  final bool isOrigin;


  ///=====回调====
  final VoidCallback? onImageCall; //图片查看
  final VoidCallback? onContact; //联系卖家
  final VoidCallback? onConfirm; //确认收货

  const PurchaseItemView({
    super.key,
    required this.type,
    required this.title,
    required this.images,
    required this.belongsLogo,
    required this.orderNo,
    required this.orderEndAt,
    required this.price,
    required this.orderStatus,
    required this.isOrigin,
    this.onImageCall,
    this.onContact,
    this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          20.verticalSpace,
          _buildGoodsInfo(),
          type == 1 ? 12.verticalSpace : const SizedBox.shrink(),
          type == 1 ? _buildOrderOperate() : const SizedBox.shrink(),
          20.verticalSpace,
          Container(
            height: 2.w,
            color: COLOR.color_181818,
          ),
        ],
      ),
    );
  }

  ///商品信息
  _buildGoodsInfo() {
    return Row(
      children: [
        SizedBox(
          child: Stack(
            children: [
              GestureDetector(
                onTap: onImageCall,
                child: ImageView(
                  src: images.isNotEmpty ? images.first : "",
                  width: 105.w,
                  height: 120.w,
                  borderRadius: BorderRadius.circular(6.w),
                ),
              ),
              Positioned(
                top: 2,
                left: 2,
                child: isOrigin
                    ? ImageView(
                  src: AppImagePath.original_is_original,
                  width: 53.w,
                  height: 20.w,
                )
                    : const SizedBox.shrink(),
              ),
              Positioned(
                bottom: 3.w,
                right: 3.w,
                child: images.isNotEmpty
                    ? AppBgView(
                  width: 35.w,
                  height: 20.w,
                  backgroundColor: COLOR.transparent.withOpacity(0.5),
                  radius: 10.w,
                  text: images.isNotEmpty ? "${images.length}" : "",
                  textColor: COLOR.white,
                )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
        13.horizontalSpace,
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextView(
                text: title,
                color: COLOR.white,
                fontSize: 12.w,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              type == 1 ? 7.verticalSpace : 12.verticalSpace,
              type == 1 ? _buildUserInfoView() : const SizedBox.shrink(),
              type == 1 ? 12.verticalSpace : const SizedBox.shrink(),
              TextView(
                text: "订单号:$orderNo",
                color: COLOR.color_808080,
                fontSize: 10.w,
              ),
              type == 1 ? 4.verticalSpace : const SizedBox.shrink(),
              TextView(
                text: "付款时间:$orderEndAt",
                color: COLOR.color_808080,
                fontSize: 10.w,
              ),
              type == 2 ? 10.verticalSpace : const SizedBox.shrink(),
              type == 2
                  ? Row(children: [
                      Expanded(
                          child: AppBgView(
                        height: 32.w,
                        padding: EdgeInsets.symmetric(horizontal: 14.w),
                        decoration: BoxDecoration(
                          color: COLOR.black,
                          borderRadius: BorderRadius.circular(16.w),
                          border:
                              Border.all(color: COLOR.color_F43670, width: 1.w),
                        ),
                        text: "$price金币",
                        textColor: COLOR.color_F43670,
                        textSize: 12.w,
                      )),
                      18.horizontalSpace,
                      Expanded(
                        child: AppBgView(
                          height: 32.w,
                          backgroundColor: COLOR.color_2D2D2D,
                          text: "已收货",
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          radius: 16.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ])
                  : const SizedBox.shrink(),
            ],
          ),
        ),
      ],
    );
  }

  ///订单操作
  _buildOrderOperate() {
    return Row(
      children: [
        Expanded(
          child: AppBgView(
            height: 32.w,
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            decoration: BoxDecoration(
              color: COLOR.black,
              borderRadius: BorderRadius.circular(16.w),
              border: Border.all(color: COLOR.color_343434, width: 1.w),
            ),
            text: "$price金币",
            textColor: COLOR.color_F43670,
            textSize: 12.w,
          ),
        ),
        20.horizontalSpace,
        Expanded(
          child: AppBgView(
            height: 32.w,
            imagePath: AppImagePath.btn_bg_1,
            text: "联系卖家",
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            radius: 16.w,
            fit: BoxFit.cover,
            onTap: onContact,
          ),
        ),
        20.horizontalSpace,
        Expanded(
          child: AppBgView(
            height: 32.w,
            imagePath: AppImagePath.btn_bg_2,
            text: "待收货",
            padding: EdgeInsets.symmetric(horizontal: 14.w),
            radius: 16.w,
            fit: BoxFit.cover,
            onTap: onConfirm,
          ),
        ),
      ],
    );
  }

  _buildUserInfoView() {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      ImageView(
        src: belongsLogo,
        width: 32.w,
        height: 32.w,
        borderRadius: BorderRadius.circular(16.w),
      ),
      8.horizontalSpace,
      TextView(
        text: "****",
        color: COLOR.white,
        fontSize: 12.w,
      ),
      18.horizontalSpace,
      type == 4
          ? AppBgView(
              height: 32.w,
              padding: EdgeInsets.symmetric(horizontal: 14.w),
              decoration: BoxDecoration(
                color: COLOR.black,
                borderRadius: BorderRadius.circular(16.w),
                border: Border.all(color: COLOR.color_343434, width: 1.w),
              ),
              text: "收入$price金币",
              textColor: COLOR.color_F43670,
              textSize: 12.w,
            )
          : const SizedBox.shrink(),
    ]);
  }
}
