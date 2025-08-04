import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/utils/color.dart';

class PublishItemView extends StatelessWidget {
  /// 3:我的发布-挂单中
  /// 4:我的发布-售卖成功
  final int type;
  final List<String> images;
  final String title;
  final String belongsLogo;
  final String orderNo;
  final String orderEndAt;
  final int price;
  final int orderStatus;
  final bool isOrigin;

  ///=====回调====
  final VoidCallback? onImageCall; //图片查看
  final VoidCallback? onContact; //联系买家
  final VoidCallback? onOffShelf; //下架
  const PublishItemView({
    super.key,
    required this.type,
    required this.images,
    required this.title,
    required this.belongsLogo,
    required this.orderNo,
    required this.orderEndAt,
    required this.price,
    required this.orderStatus,
    required this.isOrigin,
    this.onImageCall,
    this.onContact,
    this.onOffShelf,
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
          type == 4 ? 12.verticalSpace : const SizedBox.shrink(),
          type == 4 ? _buildOrderOperate() : const SizedBox.shrink(),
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
              type == 4 ? 7.verticalSpace : 53.verticalSpace,
              type == 4 ? _buildUserInfoView() : const SizedBox.shrink(),
              type == 4 ? 12.verticalSpace : const SizedBox.shrink(),
              type == 3
                  ? const SizedBox.shrink()
                  : TextView(
                      text: "订单号:$orderNo",
                      color: COLOR.color_808080,
                      fontSize: 10.w,
                    ),
              type == 3
                  ? const SizedBox.shrink()
                  : TextView(
                      text: "付款时间:$orderEndAt",
                      color: COLOR.color_808080,
                      fontSize: 10.w,
                    ),
              type == 3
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
                          backgroundColor: COLOR.color_F43670,
                          text: "下架",
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          radius: 16.w,
                          fit: BoxFit.cover,
                          onTap: () => onOffShelf?.call(),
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
    return orderStatus == 4
        ? Row(
            children: [
              AppBgView(
                height: 32.w,
                text: "联系买家",
                imagePath: AppImagePath.btn_bg_1,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                radius: 16.w,
                fit: BoxFit.cover,
                onTap: onContact,
              ),
              18.horizontalSpace,
              AppBgView(
                height: 32.w,
                imagePath: AppImagePath.btn_bg_1,
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                radius: 16.w,
                fit: BoxFit.fill,
                text: "买家未收货",
              ),
              18.horizontalSpace,
              Expanded(
                child: AppBgView(
                  height: 32.w,
                  imagePath: AppImagePath.btn_bg_2,
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  radius: 20.w,
                  fit: BoxFit.cover,
                  text: "查看买家收货地址",
                ),
              ),
            ],
          )
        : orderStatus == 1
            ? Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppBgView(
                    height: 32.w,
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    decoration: BoxDecoration(
                      color: COLOR.color_343434,
                      borderRadius: BorderRadius.circular(16.w),
                      border: Border.all(color: COLOR.color_343434, width: 1.w),
                    ),
                    radius: 16.w,
                    fit: BoxFit.fill,
                    text: "买家已收货",
                  ),
                  18.horizontalSpace,
                  AppBgView(
                    height: 32.w,
                    padding: EdgeInsets.symmetric(horizontal: 14.w),
                    decoration: BoxDecoration(
                      color: COLOR.color_343434,
                      borderRadius: BorderRadius.circular(16.w),
                      border: Border.all(color: COLOR.color_343434, width: 1.w),
                    ),
                    radius: 20.w,
                    fit: BoxFit.cover,
                    text: "查看买家收货地址",
                  ),
                ],
              )
            : const SizedBox.shrink();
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
