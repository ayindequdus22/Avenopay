import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:blur/blur.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../utils/color_utils.dart';

class DialogViewUtils {
  static CustomModalDialog(
      {required BuildContext context,
      required Alignment alignment,
      double? margin,
      required bool showDecoration,
      required Widget child}) {
    return Get.dialog(Material(
        color: Colors.transparent,
        child: Stack(
          alignment: alignment,
          children: [
            InkWell(
              splashFactory: NoSplash.splashFactory,
              onTap: () {
                Get.back();
              },
              child: Blur(
                blur: 1.8.dm,
                blurColor: ColorUtils.BlackColor,
                colorOpacity: 0.1,
                child: SafeArea(
                    child: SizedBox(height: Get.height, width: Get.width)),
              ),
            ),
            SafeArea(
                child: Container(
                    margin: EdgeInsets.symmetric(
                        horizontal: 20.w, vertical: margin ?? 0.0),
                    decoration: (showDecoration)
                        ? BoxDecoration(
                            borderRadius:
                                BorderRadius.all(Radius.circular(42.r)),
                            color: ColorUtils().BottomSheetBackgroundColor)
                        : null,
                    width: Get.width,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [child],
                    )))
          ],
        )));
  }

  static Widget showDecisionDialog(
      BuildContext context,
      Alignment alignment,
      String title,
      String subTitle,
      String? declineText,
      String? acceptText,
      Color? acceptColor,
      Function onDecline,
      Function onAccept) {
    return CustomModalDialog(
      context: context,
      alignment: alignment,
      showDecoration: false,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 25.h, horizontal: 30.w),
        decoration: BoxDecoration(
            color: ColorUtils().BackgroundColor,
            borderRadius: BorderRadius.circular(10.r)),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                  padding: EdgeInsets.symmetric(vertical: 15.6.h),
                  child: Container(
                    width: 68,
                    height: 68,
                    padding: 7.padA,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                            image: AssetImage("assets/bmm_mobile_logo.png"),
                            fit: BoxFit.contain),
                        color: ColorUtils.PrimaryColor.withOpacity(0.15)),
                  )),
              Text(title,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontWeight: FontWeightUtils.LightBold,
                      fontFamily: FontFamily.sfprodisplay,
                      fontSize: 17.sp)),
              SizedBox(height: 6.h),
              Text(subTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                      fontSize: 15.sp, color: ColorUtils().InActiveColor)),
              SizedBox(height: 25.h),
              Row(children: [
                Expanded(
                  child: CommonViewUtils.buildCustomButton(
                    context: context,
                    backgroundColor: ColorUtils().BackgroundOverlayColor,
                    radius: 99.r,
                    onClick: () {
                      Get.back();
                      onDecline();
                    },
                    child: Text(
                      declineText ?? "No",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightBold),
                    ),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: CommonViewUtils.buildCustomButton(
                      context: context,
                      backgroundColor: acceptColor ?? ColorUtils.PrimaryColor,
                      radius: 99.r,
                      onClick: () {
                        Get.back();
                        onAccept();
                      },
                      child: Text(acceptText ?? "Yes",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                              fontSize: 14.sp,
                              color: ColorUtils.WhiteColor,
                              fontWeight: FontWeightUtils.LightBold))),
                )
              ])
            ]),
      ),
    );
  }
}
