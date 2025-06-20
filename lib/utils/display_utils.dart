// import 'package:avenotrust/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:get/get.dart';
import 'package:percent_indicator/linear_percent_indicator.dart';
import 'package:smart_snackbars/enums/animate_from.dart';
import 'package:smart_snackbars/smart_snackbars.dart';
import '../common/view/loading_overlay.dart';
import 'color_utils.dart';
import 'font_weight_utils.dart';

class DisplayUtils {
  static void showCustomSnackbar(
      BuildContext context,
      String message,
      IconData icon,
      Color backgroundcolor,
      Color messagecolor,
      Duration duration) {
    SmartSnackBars.showCustomSnackBar(
        context: context,
        persist: false,
        distanceToTravel: 0,
        duration: Duration(milliseconds: 700),
        animateFrom: AnimateFrom.fromTop,
        outerPadding: EdgeInsets.zero,
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 15.h),
          decoration: BoxDecoration(
              color: backgroundcolor,
              border: Border.all(color: backgroundcolor, width: 2)),
          child: Row(mainAxisAlignment: MainAxisAlignment.start, children: [
            Icon(icon, color: messagecolor, size: 24.dm),
            10.horizontalSpace,
            Flexible(
                child: Text(message,
                    style: TextStyle(
                        fontWeight: FontWeightUtils.LightBold,
                        color: messagecolor)))
          ]),
        ));
  }

  static void showErrorSnackbar(BuildContext context, String message) {
    DisplayUtils.showCustomSnackbar(
        context,
        message,
        Icons.close_rounded,
        ColorUtils.FlushbarErrorColor,
        ColorUtils.FlushbarTextColor,
        1200.milliseconds);
  }

  static void showInternetSnackbar(BuildContext context) {
    DisplayUtils.showCustomSnackbar(
        context,
        "Back online",
        Icons.wifi_outlined,
        ColorUtils.FlushbarSuccessColor,
        ColorUtils.FlushbarTextColor,
        Duration(seconds: 4));
  }

  static void showNoInternetSnackbar(BuildContext context) {
    DisplayUtils.showCustomSnackbar(
        context,
        "No internet connection",
        Icons.wifi_off_outlined,
        ColorUtils.FlushbarErrorColor,
        ColorUtils.FlushbarTextColor,
        Duration(seconds: 4));
  }

  static void showSuccessSnackbar(BuildContext context, String message) {
    DisplayUtils.showCustomSnackbar(
        context,
        message,
        Icons.check_circle_outline_rounded,
        ColorUtils.FlushbarSuccessColor,
        ColorUtils.FlushbarTextColor,
        Duration(seconds: 4));
  }

  static void showWarningSnackbar(BuildContext context, String message) {
    DisplayUtils.showCustomSnackbar(
        context,
        message,
        Icons.cancel_outlined,
        ColorUtils.FlushbarWarningColor,
        ColorUtils.FlushbarTextColor,
        Duration(seconds: 4));
  }

  static Widget showCustomLoading(
      {required BuildContext context,
      required bool isFullScreen,
      required Widget child,
      required bool isLoading,
      required int? progressPercent}) {
    return LoadingOverlay(
      isLoading: isLoading,
      addBlur: false,
      opacity: 0.789,
      progressIndicator: Container(
        width: 55,
        height: 55,
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
            color: ColorUtils().BackgroundOverlayColor.withOpacity(0.745),
            borderRadius: BorderRadius.circular(5.r)),
        child: SpinKitWave(color: ColorUtils.PrimaryColor, size: 24),
      ),
      child: child,
    );
  }
}
