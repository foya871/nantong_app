import 'package:nantong_app/components/divider/default_divider.dart';
import 'package:nantong_app/utils/color.dart';

import '../../../assets/styles.dart';
import 'abstract_dialog.dart';
import '../../easy_button.dart';
import '../../../utils/extension.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BaseConfirmDialog<T> extends AbstractDialog<T> {
  ///
  final String? titleText;
  final TextStyle? titleStyle;
  final Widget? titleWidget;

  ///
  final String? descText;
  final TextStyle? descStyle;
  final Widget? descWidget;

  ///
  final String? desc2Text;
  final TextStyle? desc2Style;
  final Widget? desc2Widget;

  ///
  final String? cancelText;
  final TextStyle? cancelStyle;
  final Color? cancelBgColor;
  final VoidCallback? onCancel;
  final bool autoBackOnCancel;

  ///
  final String? confirmText;
  final TextStyle? confirmStyle;
  final Color? confirmBgColor;
  final VoidCallback? onConfirm;
  final bool autoBackOnConfirm;

  BaseConfirmDialog({
    super.barrierDismissible,
    super.barrierColor,
    super.blur = true,
    this.titleText,
    this.titleStyle,
    this.titleWidget,
    this.descText,
    this.descStyle,
    this.descWidget,
    this.desc2Text,
    this.desc2Style,
    this.desc2Widget,
    this.cancelText,
    this.cancelStyle,
    this.cancelBgColor,
    this.onCancel,
    this.autoBackOnCancel = true,
    this.confirmText,
    this.confirmStyle,
    this.onConfirm,
    this.confirmBgColor,
    this.autoBackOnConfirm = true,
  }) : super(
          backgroundColor: Styles.color.dialogBg,
          borderRadius: Styles.borderRaidus.l,
        );

  Widget? _buildTitle() {
    if (titleWidget != null) {
      return titleWidget!;
    }
    if (titleText == null || titleText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.m,
      color: COLOR.color_333333,
      fontWeight: FontWeight.w500,
    );
    return Text(titleText!, style: titleStyle ?? defaultStyle);
  }

  Widget? _buildDesc() {
    if (descWidget != null) {
      return descWidget!;
    }
    if (descText == null || descText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
      fontWeight: FontWeight.bold,
    );
    return Text(descText!, style: descStyle ?? defaultStyle);
  }

  Widget? _buildDesc2() {
    if (desc2Widget != null) {
      return desc2Widget!;
    }
    if (desc2Text == null || desc2Text!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: Styles.fontSize.sm,
      color: Styles.color.greyBlackText,
    );
    return Text(desc2Text!, style: desc2Style ?? defaultStyle);
  }

  Widget? _buildCancel() {
    if (cancelText == null || cancelText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 16.w,
      color: COLOR.color_666666,
    );
    return EasyButton(
      cancelText!,
      width: 112.w,
      height: 36.w,
      textStyle: cancelStyle ?? defaultStyle,
      backgroundColor: cancelBgColor ?? Styles.color.cancelBg,
      borderRadius: Styles.borderRaidus.all(18.w),
      onTap: () {
        if (autoBackOnCancel) {
          Get.back();
        }
        onCancel?.call();
      },
    );
  }

  Widget? _buildConfirm() {
    if (confirmText == null || confirmText!.isEmpty) {
      return null;
    }
    final defaultStyle = TextStyle(
      fontSize: 16.w,
      color: COLOR.white,
    );
    return EasyButton(
      confirmText!,
      width: 112.w,
      height: 36.w,
      textStyle: confirmStyle ?? defaultStyle,
      backgroundGradient: Styles.gradient.purpleDeepToLight,
      borderRadius: Styles.borderRaidus.all(18.w),
      onTap: () {
        if (autoBackOnConfirm) {
          Get.back();
        }
        onConfirm?.call();
      },
    );
  }

  @override
  Widget build() {
    final title = _buildTitle();
    final desc = _buildDesc();
    final desc2 = _buildDesc2();
    final cancel = _buildCancel();
    final confirm = _buildConfirm();
    final children = <Widget>[];
    if (title != null) {
      children.add(title);
      children.add(SizedBox(height: 15.w));
      children.add(const DefaultDivider());
    }
    if (desc != null) {
      children.add(SizedBox(height: 23.w));
      children.add(desc.marginHorizontal(20.w));
    }
    if (desc2 != null) {
      children.add(SizedBox(height: 10.w));
      children.add(desc2.marginHorizontal(20.w));
    }
    final rowChildren = <Widget>[];
    if (cancel != null) rowChildren.add(cancel);
    if (confirm != null) rowChildren.add(confirm);
    if (rowChildren.isNotEmpty) {
      children.add(SizedBox(height: 30.w));
      final mainAlignment = rowChildren.length == 2
          ? MainAxisAlignment.spaceBetween
          : MainAxisAlignment.center;
      children.add(
        Row(mainAxisAlignment: mainAlignment, children: rowChildren)
            .marginHorizontal(28.w),
      );
    }

    return Container(
      width: 300.w,
      padding: EdgeInsets.only(top: 15.w, bottom: 18.w),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}
