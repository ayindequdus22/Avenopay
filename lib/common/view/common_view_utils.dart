import 'dart:io';

import 'package:avenopay/common/view/common_widget_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:lazy_load_scrollview/lazy_load_scrollview.dart';
import 'package:avenopay/common/model/tab_model.dart';
import 'package:shimmer/shimmer.dart';
import '../../base/base_view_model.dart';
import '../../utils/color_utils.dart';
import '../../utils/common_utils.dart';
import '../../utils/font_weight_utils.dart';
import '../../utils/network_utils.dart';

class CommonViewUtils {
  static Widget buildBackButton() {
    return InkWell(
        onTap: () {
          Get.back();
        },
        child: Container(
          padding: EdgeInsets.all(10.dm),
          decoration: BoxDecoration(
              color: ColorUtils().BackgroundOverlayColor,
              borderRadius: BorderRadius.circular(8.r)),
          child:
              Icon(Icons.arrow_back_rounded, color: ColorUtils().ActiveColor),
        ));
  }

  static Widget buildCustomTitleBar(
      {required bool showBackButton,
      EdgeInsets? padding,
      String? title,
      Widget? optionWidget}) {
    return Padding(
      padding:
          padding ?? EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
      child: Row(
        crossAxisAlignment: (showBackButton)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          (showBackButton)
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: buildBackButton(),
                )
              : SizedBox.shrink(),
          Expanded(
              child: (title != null)
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Text(title,
                          style: TextStyle(
                              fontSize: 18.sp,
                              color: ColorUtils().ActiveColor,
                              fontWeight: FontWeightUtils.LightBold),
                          textAlign: TextAlign.start),
                    )
                  : SizedBox.shrink()),
          (optionWidget != null)
              ? Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: optionWidget,
                )
              : SizedBox.shrink()
        ],
      ),
    );
  }

  static Widget buildCommonPadding(
      {EdgeInsets? edgeInsets, required Widget child}) {
    return Padding(
      padding:
          edgeInsets ?? EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
      child: child,
    );
  }

  static Widget getTextFieldErrorHint(RxString errorValidation) {
    return (errorValidation.isNotEmpty)
        ? Padding(
            padding: EdgeInsets.only(top: 3.h),
            child: Text(errorValidation.value,
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeightUtils.Light,
                    color: ColorUtils().TextFieldErrorColor)),
          )
        : SizedBox.shrink();
  }

  static Widget buildCustomAppBar(String title) {
    return Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
      buildCustomCard(
          padding: EdgeInsets.all(8.dm),
          radius: 10.r,
          color: ColorUtils().BackgroundOverlayColor,
          child: Icon(Icons.arrow_back, size: 20.dm)),
      10.sbW,
      Text(title,
          style:
              TextStyle(fontSize: 18.sp, fontWeight: FontWeightUtils.LightBold))
    ]);
  }

  static Widget buildAuthAppBar(
      {required bool showBackButton,
      EdgeInsets? padding,
      String? title,
      Widget? optionWidget}) {
    return Padding(
      padding:
          padding ?? EdgeInsets.symmetric(vertical: 12.h, horizontal: 20.w),
      child: Row(
        crossAxisAlignment: (showBackButton)
            ? CrossAxisAlignment.center
            : CrossAxisAlignment.start,
        children: [
          (showBackButton)
              ? Align(
                  alignment: Alignment.centerLeft,
                  child: buildBackButton(),
                )
              : SizedBox.shrink(),
          Expanded(
              child: (title != null)
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Text(title,
                          style: TextStyle(
                              fontSize: 18.sp,
                              color: ColorUtils().ActiveColor,
                              fontWeight: FontWeightUtils.LightBold),
                          textAlign: TextAlign.start),
                    )
                  : SizedBox.shrink()),
          (optionWidget != null)
              ? Padding(
                  padding: EdgeInsets.only(right: 5.w),
                  child: optionWidget,
                )
              : SizedBox.shrink()
        ],
      ),
    );
  }

  static CircleLocalFileImage(
      {required File imageFile, double? width, double? height, BoxFit? fit}) {
    return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(image: FileImage(imageFile), fit: fit)));
  }

  static CircleAssetImage(
      {required String imageAsset,
      double? width,
      double? height,
      BoxFit? fit}) {
    return Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            image: DecorationImage(image: AssetImage(imageAsset), fit: fit)));
  }

  static CircleCachedNetworkImage(
      {required String imageUrl, double? width, double? height, BoxFit? fit}) {
    return CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: ColorUtils.GraySlightColor),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Shimmer.fromColors(
                baseColor: ColorUtils.PrimaryLightColor,
                highlightColor: ColorUtils.PrimaryColor,
                child: Image.asset("assets/bmm_mobile_logo.png"))),
        errorWidget: (context, url, error) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.circle, color: ColorUtils.GraySlightColor),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Image.asset("assets/bmm_mobile_logo.png",
                color: ColorUtils.PrimaryColor)),
        imageBuilder: (context, imageProvider) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                image:
                    DecorationImage(image: imageProvider, fit: BoxFit.cover))));
  }

  static Widget RoundedSquareCachedNetworkImage(
      {required String imageUrl,
      double? width,
      double? height,
      double? radius,
      BoxFit? fit}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(6.r),
      child: CachedNetworkImage(
          imageUrl: imageUrl,
          width: width,
          height: height,
          fit: fit,
          placeholder: (context, url) => Container(
              width: 45.w,
              height: 45.h,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle, color: ColorUtils.GraySlightColor),
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Shimmer.fromColors(
                  baseColor: ColorUtils.PrimaryLightColor,
                  highlightColor: ColorUtils.PrimaryColor,
                  child: Image.asset("assets/bmm_mobile_logo.png"))),
          errorWidget: (context, url, error) => Container(
              width: 45.w,
              height: 45.h,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle, color: ColorUtils.GraySlightColor),
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              child: Image.asset("assets/bmm_mobile_logo.png",
                  color: ColorUtils.PrimaryColor)),
          imageBuilder: (context, imageProvider) => Container(
              width: 45.w,
              height: 45.h,
              decoration: BoxDecoration(
                  shape: BoxShape.rectangle,
                  borderRadius: BorderRadius.circular(radius ?? 6.r),
                  image: DecorationImage(
                      image: imageProvider, fit: fit ?? BoxFit.cover)))),
    );
  }

  static CustomCachedNetworkImage(
      {required String imageUrl, double? width, double? height, BoxFit? fit}) {
    return CachedNetworkImage(
        imageUrl: imageUrl,
        width: width,
        height: height,
        fit: fit,
        placeholder: (context, url) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.rectangle, color: ColorUtils.GraySlightColor),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Shimmer.fromColors(
                baseColor: ColorUtils.PrimaryLightColor,
                highlightColor: ColorUtils.PrimaryColor,
                child: Image.asset("assets/bmm_mobile_logo.png"))),
        errorWidget: (context, url, error) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.rectangle, color: ColorUtils.GraySlightColor),
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Image.asset("assets/bmm_mobile_logo.png",
                color: ColorUtils.PrimaryColor)),
        imageBuilder: (context, imageProvider) => Container(
            width: 45.w,
            height: 45.h,
            decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(0.r),
                image:
                    DecorationImage(image: imageProvider, fit: BoxFit.cover))));
  }

  static Widget buildPrimaryButton(
      BuildContext context, String title, Function() onClick) {
    return ElevatedButton(
      onPressed: () {
        CommonUtils.closeKeyboard(context);
        onClick();
      },
      style: ElevatedButton.styleFrom(
          backgroundColor: ColorUtils.PrimaryColor,
          minimumSize: Size(double.infinity, 60.h),
          shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(100.r)),
          elevation: 0),
      child: Text(title,
          style: TextStyle(
              fontSize: 16.sp,
              color: ColorUtils.WhiteColor,
              fontWeight: FontWeightUtils.LightBold)),
    );
  }

  static Widget buildCustomOutlineButton(
      {required BuildContext context,
      required Color outlineColor,
      Color? backgroundColor,
      required double radius,
      EdgeInsetsGeometry? padding,
      required Widget child,
      required Function() onClick}) {
    return InkWell(
      splashFactory: NoSplash.splashFactory,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onClick();
      },
      child: Container(
        decoration: BoxDecoration(
            color: backgroundColor,
            border: Border.all(
                color: outlineColor, width: 1.2, style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(radius)),
        padding: (padding != null)
            ? padding
            : EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: Center(child: child),
      ),
    );
  }

  static Widget buildCustomButton(
      {required BuildContext context,
      bool? center,
      required Color backgroundColor,
      EdgeInsetsGeometry? padding,
      required Widget child,
      required double radius,
      required Function() onClick}) {
    return InkWell(
      splashFactory: NoSplash.splashFactory,
      hoverColor: Colors.transparent,
      highlightColor: Colors.transparent,
      onTap: () {
        onClick();
      },
      child: Container(
        decoration: BoxDecoration(
            color: backgroundColor,
            borderRadius: BorderRadius.circular(radius)),
        padding: (padding != null)
            ? padding
            : EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
        child: (center == true) ? Center(child: child) : child,
      ),
    );
  }

  static Widget buildCustomScaffold(
      {bool? resizeToAvoidBottomInset,
      EdgeInsets? padding,
      CrossAxisAlignment? crossAxisAlignment,
      required List<Widget> children,
      FloatingActionButtonLocation? floatingActionButtonLocation,
      Widget? floatingActionButton}) {
    return Scaffold(
        resizeToAvoidBottomInset: resizeToAvoidBottomInset,
        body: SafeArea(
            child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: Column(
              crossAxisAlignment:
                  crossAxisAlignment ?? CrossAxisAlignment.start,
              children: children),
        )),
        floatingActionButtonLocation: floatingActionButtonLocation,
        floatingActionButton: floatingActionButton);
  }

  static Widget buildDisallowIndicator({required Widget child}) {
    return NotificationListener<OverscrollIndicatorNotification>(
        onNotification: (overscroll) {
          overscroll.disallowIndicator();
          return true;
        },
        child: child);
  }

  static Widget buildPaginatedContainer(
      {required BaseViewModel viewModel,
      required Future<void> Function() onRefresh,
      Function()? loadMore,
      required Widget child}) {
    return (loadMore != null)
        ? LazyLoadScrollView(
            scrollOffset: 700,
            onEndOfPage: () => loadMore(),
            child: CommonViewUtils.buildCustomRefreshIndicator(
                onRefresh: () => onRefresh(),
                child: CommonViewUtils.buildCustomSingleChildScrollView(
                    physics: AlwaysScrollableScrollPhysics(),
                    child: Column(
                      children: [
                        child,
                        (viewModel.loadMoreRunningProgressListener.value)
                            ? Padding(
                                padding: EdgeInsets.only(top: 10, bottom: 40),
                                child: Center(
                                    child: SpinKitPulse(
                                        color: ColorUtils.PrimaryColor,
                                        size: 30.dm)),
                              )
                            : SizedBox.shrink()
                      ],
                    ))))
        : CommonViewUtils.buildCustomRefreshIndicator(
            onRefresh: () => onRefresh(),
            child: CommonViewUtils.buildCustomSingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(), child: child));
  }

  static Widget buildCustomSingleChildScrollView(
      {ScrollPhysics? physics,
      ScrollController? scrollController,
      EdgeInsets? padding,
      Axis? scrollDirection,
      required Widget child}) {
    return buildDisallowIndicator(
        child: SingleChildScrollView(
      physics: physics,
      controller: scrollController,
      padding: padding,
      scrollDirection: scrollDirection ?? Axis.vertical,
      child: child,
    ));
  }

  static Widget buildCustomRefreshIndicator(
      {required Future<void> Function() onRefresh, required Widget child}) {
    return RefreshIndicator(
        onRefresh: () async {
          if (await NetworkUtils.isNetworkConnected()) {
            return onRefresh();
          }
        },
        color: ColorUtils.PrimaryColor,
        child: child);
  }

  static Widget buildCustomCard(
      {Color? color,
      required EdgeInsets padding,
      EdgeInsets? margin,
      required double radius,
      double? elevation,
      Clip? clipBehavior,
      required child}) {
    return Card(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(radius)),
        color: color ?? ColorUtils().CardBackgroundColor,
        margin: margin,
        elevation: (elevation ?? 1),
        clipBehavior: clipBehavior,
        child: Padding(padding: padding, child: child));
  }

  static Widget buildCustomOutlineCard(
      {Color? color,
      Color? outlineColor,
      required bool maxWidth,
      required EdgeInsets padding,
      EdgeInsets? margin,
      required double radius,
      double? elevation,
      required child}) {
    return Card(
        shape: RoundedRectangleBorder(
            side: BorderSide(
                color: outlineColor ?? ColorUtils.PrimaryLightColor, width: 1),
            borderRadius: BorderRadius.circular(radius)),
        color: color ?? const Color(0x00000000),
        margin: margin,
        elevation: (elevation ?? 1),
        child: Container(
            width: (maxWidth) ? double.infinity : null,
            padding: padding,
            child: child));
  }

  static Widget buildSquareIcon(
      double padding, Color backgroundColor, Widget icon) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r), color: backgroundColor),
      child: icon,
    );
  }

  static Widget buildCircleIcon(
      double padding, Color backgroundColor, Widget icon) {
    return Container(
      padding: EdgeInsets.all(padding),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(360.r), color: backgroundColor),
      child: icon,
    );
  }

  static buildHtmlTextView(BaseViewModel viewModel, String content) {
    return HtmlWidget(content,
        textStyle: TextStyle(
            fontSize: 16.sp,
            color: ColorUtils().ActiveColor,
            fontWeight: FontWeightUtils.Regular), onTapUrl: (link) {
      return CommonUtils.openWebBrowserCustomTab(link);
    });
  }

  static Widget getTextFieldTitle(String? title) {
    return (title != null)
        ? Padding(
            padding: EdgeInsets.only(bottom: 5.h),
            child: Text(title,
                style: TextStyle(
                    fontSize: 14.sp,
                    color: ColorUtils().TextFieldTitleColor,
                    fontWeight: FontWeightUtils.Regular)),
          )
        : SizedBox.shrink();
  }

  static Widget buildPaginatedContainerCustomScrollView(
      {required BaseViewModel viewModel,
      required Future<void> Function() onRefresh,
      required Function() loadMore,
      required Widget appbar,
      required Widget child}) {
    return LazyLoadScrollView(
        scrollOffset: 700,
        onEndOfPage: () => loadMore(),
        child: CommonViewUtils.buildCustomRefreshIndicator(
            onRefresh: () => onRefresh(),
            child: CustomScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                slivers: [
                  appbar,
                  SliverToBoxAdapter(child: child),
                  SliverToBoxAdapter(
                      child: (viewModel.loadMoreRunningProgressListener.value)
                          ? Padding(
                              padding: EdgeInsets.only(top: 10, bottom: 40),
                              child: Center(
                                  child: SpinKitPulse(
                                      color: ColorUtils.PrimaryColor,
                                      size: 30.dm)),
                            )
                          : SizedBox.shrink())
                ])));
  }

  static Widget buildTextFieldTitle(String? title, String? subtitle) {
    return (title != null || subtitle != null)
        ? Padding(
            padding: EdgeInsets.only(bottom: 7.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                (title != null)
                    ? Text(title,
                        style: TextStyle(
                            fontSize: 15.sp,
                            fontWeight: FontWeightUtils.LightBold))
                    : SizedBox.shrink(),
                (subtitle != null)
                    ? Text(subtitle,
                        style: TextStyle(
                            fontSize: 13.sp,
                            color: ColorUtils().TextFieldHintColor,
                            fontWeight: FontWeightUtils.Regular))
                    : SizedBox.shrink(),
              ],
            ),
          )
        : SizedBox.shrink();
  }

  static Widget buildTextFieldErrorHint(RxString errorValidation) {
    return (errorValidation.isNotEmpty)
        ? Padding(
            padding: EdgeInsets.only(top: 2),
            child: Text(errorValidation.value,
                style: TextStyle(
                    fontSize: 14.sp,
                    fontWeight: FontWeightUtils.Light,
                    color: ColorUtils().TextFieldErrorColor)),
          )
        : SizedBox.shrink();
  }

  static Widget buildOnboardingButton({
    required String text,
    String? text2,
    Color? text2Color,
    required Color color,
    required Color textColor,
    required Function() onClick,
  }) {
    return GestureDetector(
      onTap: onClick,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        width: double.infinity,
        decoration: BoxDecoration(
          color: color,
          borderRadius: 32.rnd,
        ),
        child: Center(
          child: (text2 != null && text2.isNotEmpty)
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      text,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeightUtils.Regular,
                        fontSize: 16.sp,
                      ),
                    ),
                    Text(
                      text2,
                      style: TextStyle(
                        color: text2Color,
                        fontWeight: FontWeightUtils.Regular,
                        fontSize: 16.sp,
                      ),
                    ),
                  ],
                )
              : Text(
                  text,
                  style: TextStyle(
                    color: textColor,
                    fontWeight: FontWeightUtils.Regular,
                    fontSize: 16.sp,
                  ),
                ),
        ),
      ),
    );
  }
}
