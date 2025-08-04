import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_smart_dialog/flutter_smart_dialog.dart';
import 'package:get/get.dart';
import 'package:nantong_app/components/app_bg_view.dart';
import 'package:nantong_app/components/image_view.dart';
import 'package:nantong_app/components/text_view.dart';
import 'package:nantong_app/generate/app_image_path.dart';
import 'package:nantong_app/views/community/original/original_page_controller.dart';
import 'dart:math' as math;

import '../../../utils/color.dart';

class OrderItemView extends StatefulWidget {
  final List<String> images;
  final String title;
  final String belongsLogo;
  final int price;
  final int orderStatus;
  final bool isOrigin;
  final String id;
  final int productId;
  final VoidCallback? onBuy; //立即购买
  final VoidCallback? onImageCall; //图片查看
  const OrderItemView({
    super.key,
    required this.images,
    required this.title,
    required this.belongsLogo,
    required this.price,
    required this.orderStatus,
    required this.isOrigin,
    required this.id,
    required this.productId,
    this.onBuy,
    this.onImageCall,
  });

  @override
  State<OrderItemView> createState() => _OrderItemViewState();
}

class _OrderItemViewState extends State<OrderItemView> {
  TextEditingController? _nameController;
  TextEditingController? _phoneController;
  TextEditingController? _addressController;
  TextEditingController? _detailAddressController;

  /// 地址
  String _address = '';

  /// 联系方式
  String _contactDetails = '';

  /// 详细地址
  String _detailAddress = '';

  /// 姓名
  String _name = '';

  bool get _isNeedAddress =>
      _address.isEmpty ||
      _detailAddress.isEmpty ||
      _contactDetails.isEmpty ||
      _name.isEmpty;

  // Map<String, String> get addressMap => {
  //       'address': _address,
  //       'detailAddress': _detailAddress,
  //       'contactDetails': _contactDetails,
  //       'name': _name,
  //     };

  /// 弹窗tag
  String get _dialogTagByConfirm => '${widget.id}_confirm';

  /// 弹窗tag
  String get _dialogTagByAddress => '${widget.id}_address';

  void _onShowConfirmDialog() {
    SmartDialog.show(
      builder: (context) => _buildConfirmDialogContent(),
      tag: _dialogTagByConfirm,
      alignment: Alignment.bottomCenter,
    );
  }

  void _onShowAddressDialog() {
    // SmartDialog.dismiss(tag: _dialogTagByConfirm);
    _nameController = TextEditingController();
    _phoneController = TextEditingController();
    _addressController = TextEditingController();
    _detailAddressController = TextEditingController();
    _nameController?.text = _name;
    _phoneController?.text = _contactDetails;
    _addressController?.text = _address;
    _detailAddressController?.text = _detailAddress;

    _nameController?.addListener(() {
      _name = _nameController?.text ?? '';
      setState(() {});
    });

    _phoneController?.addListener(() {
      _contactDetails = _phoneController?.text ?? '';
      setState(() {});
    });

    _addressController?.addListener(() {
      _address = _addressController?.text ?? '';
      setState(() {});
    });

    _detailAddressController?.addListener(() {
      _detailAddress = _detailAddressController?.text ?? '';
      setState(() {});
    });

    SmartDialog.show(
      builder: (context) => _buildAddressDialogContent(),
      tag: _dialogTagByAddress,
      alignment: Alignment.bottomCenter,
      onDismiss: () {
        _nameController?.dispose();
        _phoneController?.dispose();
        _addressController?.dispose();
        _detailAddressController?.dispose();

        setState(() {});
      },
    );
    SmartDialog.dismiss(tag: _dialogTagByConfirm);
  }

  void _onCloseAddressDialog() {
    SmartDialog.dismiss(tag: _dialogTagByAddress);
    _onShowConfirmDialog();
  }

  @override
  void dispose() {
    // _nameController?.dispose();
    // _phoneController?.dispose();
    // _addressController?.dispose();
    // _detailAddressController?.dispose();
    super.dispose();
  }

  Widget _buildBuyContainer() {
    return Container(
      width: double.infinity,
      height: 41.w,
      decoration: BoxDecoration(
        color: const Color(0xffA62DE4),
        borderRadius: BorderRadius.circular(22.w),
      ),
      child: Center(
        child: Text(
          '立即购买',
          style: TextStyle(fontSize: 14.w, color: Colors.white),
        ),
      ),
    );
  }

  Widget _buildConfirmDialogContent() {
    return Container(
      color: const Color(0xff111111),
      padding: EdgeInsets.fromLTRB(20.w, 20.w, 20.w, 40.w),
      width: double.infinity,
      height: 360.w,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              GestureDetector(
                onTap: () {
                  SmartDialog.dismiss(tag: _dialogTagByConfirm);
                },
                child: Image.asset(
                  'assets/images/icons/ic_close_white.png',
                  width: 16.w,
                  height: 16.w,
                ),
              )
            ],
          ),
          SizedBox(height: 12.w),
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12.w),
                child: ImageView(
                  src: widget.images[0],
                  width: 74.w,
                  height: 84.w,
                ),
              ),
              SizedBox(width: 7.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    widget.title,
                    style: TextStyle(fontSize: 12.w, color: Colors.white),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  SizedBox(height: 12.w),
                  Text(
                    '${widget.price}金币',
                    style: TextStyle(
                        fontSize: 12.w, color: const Color(0xFFf43670)),
                  ),
                  SizedBox(height: 4.w),
                ],
              )
            ],
          ),
          SizedBox(height: 12.w),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(14.w),
            decoration: BoxDecoration(
              color: const Color(0xff484848),
              borderRadius: BorderRadius.circular(4.w),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    _isNeedAddress
                        ? '添加收货地址'
                        : '$_name ${_phoneController?.text} $_address $_detailAddress',
                    style: TextStyle(fontSize: 12.w, color: Colors.white),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(
                  width: 20.w,
                ),
                GestureDetector(
                  onTap: () {
                    _onShowAddressDialog();
                  },
                  child: Transform.rotate(
                    angle: math.pi / 1, // 旋转角度 (以弧度为单位)
                    child: Image.asset(
                        'assets/images/icons/base_ic_back_white.png',
                        width: 9.w),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 32.w),
          GestureDetector(
            onTap: () {
              // SmartDialog.dismiss(tag: _dialogTagByConfirm);

              if (_isNeedAddress) {
                SmartDialog.showToast('请填写完整收货地址',
                    alignment: Alignment.center,
                    displayTime: const Duration(seconds: 2));
                return;
              }
              Get.find<OriginalPageController>().buyOriginal(
                productId: widget.productId,
                price: widget.price,
                name: _name,
                contactDetails: _phoneController?.text ?? '',
                address: _address,
                detailAddress: _detailAddress,
                smartDialogTag: _dialogTagByConfirm,
              );
            },
            child: _buildBuyContainer(),
          )
        ],
      ),
    );
  }

  Widget _buildAddressDialogContent() {
    return Container(
      color: const Color(0xff000000),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: const Color(0xff000000),
          appBar: AppBar(
            backgroundColor: const Color(0xff000000),
            title: const Text('添加收货地址'),
            // leadingWidth: 8.w,
            leading: GestureDetector(
              onTap: () {
                _onCloseAddressDialog();
              },
              child: Center(
                child: Image.asset(
                  'assets/images/icons/base_ic_back_white.png',
                  width: 12.w,
                ),
              ),
            ),
          ),
          body: Column(
            children: [
              Expanded(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 14.w),
                child: Column(
                  children: [
                    Row(
                      children: [
                        SizedBox(width: 80.w, child: const Text('收货人')),
                        Expanded(
                            child: SizedBox(
                          height: 29.w,
                          child: TextField(
                            controller: _nameController,
                            style: TextStyle(
                                fontSize: 12.w, color: const Color(0xff333333)),
                            decoration: InputDecoration(
                              hintText: '请填写收货人姓名',
                              hintStyle: TextStyle(
                                fontSize: 12.w,
                                color: const Color(0xff999999),
                              ),
                              border: InputBorder.none,
                              // contentPadding: EdgeInsets.zero,
                              filled: true,
                              fillColor: const Color(0xffffffff),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 6.w),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                    12.verticalSpace,
                    Row(
                      children: [
                        SizedBox(width: 80.w, child: const Text('手机号码')),
                        Expanded(
                            child: SizedBox(
                          height: 29.w,
                          child: TextField(
                            controller: _phoneController,
                            style: TextStyle(
                                fontSize: 12.w, color: const Color(0xff333333)),
                            decoration: InputDecoration(
                              hintText: '收件人手机号码',
                              hintStyle: TextStyle(
                                fontSize: 12.w,
                                color: const Color(0xff999999),
                              ),
                              border: InputBorder.none,
                              // contentPadding: EdgeInsets.zero,
                              filled: true,
                              fillColor: const Color(0xffffffff),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 6.w),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                    12.verticalSpace,
                    Row(
                      children: [
                        SizedBox(width: 80.w, child: const Text('填写地址')),
                        Expanded(
                            child: SizedBox(
                          height: 29.w,
                          child: TextField(
                            controller: _addressController,
                            style: TextStyle(
                                fontSize: 12.w, color: const Color(0xff333333)),
                            decoration: InputDecoration(
                              hintText: '请输入省/市/区',
                              hintStyle: TextStyle(
                                fontSize: 12.w,
                                color: const Color(0xff999999),
                              ),
                              border: InputBorder.none,
                              // contentPadding: EdgeInsets.zero,
                              filled: true,
                              fillColor: const Color(0xffffffff),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 6.w),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                    12.verticalSpace,
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                            width: 80.w,
                            child: Padding(
                              padding: EdgeInsets.only(top: 6.w),
                              child: const Text('详细地址'),
                            )),
                        Expanded(
                            child: SizedBox(
                          child: TextField(
                            controller: _detailAddressController,
                            maxLines: 6,
                            style: TextStyle(
                                fontSize: 12.w, color: const Color(0xff333333)),
                            decoration: InputDecoration(
                              hintText: '请输入详细地址 例如：街道、小区、楼栋号等',
                              hintStyle: TextStyle(
                                fontSize: 12.w,
                                color: const Color(0xff999999),
                              ),
                              border: InputBorder.none,
                              // contentPadding: EdgeInsets.zero,
                              filled: true,
                              fillColor: const Color(0xffffffff),
                              contentPadding: EdgeInsets.symmetric(
                                  horizontal: 10.w, vertical: 6.w),
                              enabledBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(4.w),
                                borderSide: const BorderSide(
                                  color: Color(0xff999999),
                                ),
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ],
                ),
              )),
              GestureDetector(
                onTap: () {
                  _onCloseAddressDialog();
                },
                child: _buildBuyContainer(),
              )
            ],
          ),
        ),
      ),
    );
  }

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
                onTap: widget.onImageCall,
                child: ImageView(
                  src: widget.images.isNotEmpty ? widget.images.first : "",
                  width: 105.w,
                  height: 120.w,
                  borderRadius: BorderRadius.circular(6.w),
                ),
              ),
              Positioned(
                top: 2,
                left: 2,
                child: widget.isOrigin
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
                child: widget.images.isNotEmpty
                    ? AppBgView(
                        width: 35.w,
                        height: 20.w,
                        backgroundColor: COLOR.transparent.withOpacity(0.5),
                        radius: 10.w,
                        text: widget.images.isNotEmpty
                            ? "${widget.images.length}"
                            : "",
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
                text: widget.title,
                color: COLOR.white,
                fontSize: 12.w,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              12.verticalSpace,
              _buildUserInfoView(),
              12.verticalSpace,
              Row(children: [
                Expanded(
                    child: AppBgView(
                  height: 32.w,
                  padding: EdgeInsets.symmetric(horizontal: 14.w),
                  decoration: BoxDecoration(
                    color: COLOR.black,
                    borderRadius: BorderRadius.circular(16.w),
                    border: Border.all(color: COLOR.color_F43670, width: 1.w),
                  ),
                  text: "${widget.price}金币",
                  textColor: COLOR.color_F43670,
                  textSize: 12.w,
                )),
                18.horizontalSpace,
                widget.orderStatus == 1
                    ? Expanded(
                        child: AppBgView(
                          height: 32.w,
                          backgroundColor: COLOR.color_2D2D2D,
                          text: "已卖出",
                          textColor: COLOR.white,
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          radius: 16.w,
                          fit: BoxFit.cover,
                        ),
                      )
                    : Expanded(
                        child: AppBgView(
                          height: 32.w,
                          backgroundColor: COLOR.color_F43670,
                          text: "立即购买",
                          textColor: COLOR.white,
                          padding: EdgeInsets.symmetric(horizontal: 14.w),
                          radius: 16.w,
                          fit: BoxFit.cover,
                          onTap: () {
                            _onShowConfirmDialog();
                          },
                          // onTap: () {
                          //   SmartDialog.show(
                          //     builder: (context) {
                          //       return _buildConfirmDialogContent();
                          //     },
                          //     tag: _dialogTagByConfirm,
                          //     alignment: Alignment.bottomCenter,
                          //   );
                          // },
                        ),
                      ),
              ])
            ],
          ),
        ),
      ],
    );
  }

  _buildUserInfoView() {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      ImageView(
        src: widget.belongsLogo,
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
    ]);
  }
}
