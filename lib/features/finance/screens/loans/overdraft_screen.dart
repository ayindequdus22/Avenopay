import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/controllers/loans_controller.dart';
import 'package:avenotrust/features/finance/screens/loans/loan_requests/success.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:permission_handler/permission_handler.dart';
import 'package:get/get.dart';

class Overdraft extends StatefulWidget {
  const Overdraft({super.key});

  @override
  State<Overdraft> createState() => _OverdraftState();
}

class _OverdraftState extends State<Overdraft> {
  final LoansController loansController = Get.put(LoansController());

  void RequestSMSPermission() async {
    PermissionStatus status = await Permission.sms.status;

    if (status.isDenied) {
      status = await Permission.sms.request();
      if (status.isGranted) {
        Get.snackbar(
          "Permission Granted",
          "SMS access has been granted successfully.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: ColorUtils.Purple50,
          colorText: ColorUtils.Grey900,
        );
        await loansController.fetchSMSMessages();
      } else if (status.isDenied) {
        Get.snackbar(
          "Permission Denied",
          "SMS access is required to set your credit limit. Please allow access.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: ColorUtils.Red50,
          colorText: ColorUtils.Grey50,
        );
      }
    } else if (status.isPermanentlyDenied) {
      await openAppSettings();
      Get.snackbar(
        "Permission Required",
        "Please enable SMS access in app settings to continue.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorUtils.Orange50,
        colorText: ColorUtils.Grey900,
      );
    } else if (status.isGranted) {
      Get.snackbar(
        "Permission Granted",
        "SMS access is already enabled.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorUtils.Purple50,
        colorText: ColorUtils.Grey900,
      );
      await loansController.fetchSMSMessages();
    }
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'SMS Permission Access',
        transitionDuration: Duration(milliseconds: 300),
        pageBuilder: (context, anim1, anim2) {
          return Material(
            type: MaterialType.transparency,
            child: Center(
              child: IntrinsicHeight(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 32.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(
                      8.r,
                    ),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.sms_outlined,
                        color: ColorUtils.Purple400,
                        size: 64.sp,
                      ),
                      32.verticalSpace,
                      Text(
                        "Permission to Access SMS",
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 20.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                      8.verticalSpace,
                      Text(
                        "We'll read your bank alerts to understand your finances and set the right credit limit.",
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      32.verticalSpace,
                      CommonViewUtils.buildOnboardingButton(
                        onClick: () {
                          RequestSMSPermission();
                        },
                        text: "Allow",
                        color: ColorUtils.PrimaryColor,
                        textColor: ColorUtils.WhiteColor,
                      ),
                      8.verticalSpace,
                      CommonViewUtils.buildOnboardingButton(
                        text: "Cancel",
                        color: Colors.transparent,
                        textColor: ColorUtils.PrimaryColor,
                        onClick: () {
                          Get.back();
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    });
  }

  bool isChecked = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.keyboard_arrow_left_rounded,
                        size: 24.sp,
                        color: ColorUtils.PrimaryColor,
                      ),
                    ),
                    8.horizontalSpace,
                    Text(
                      'Overdraft',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.history,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                    16.horizontalSpace,
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.settings,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            32.verticalSpace,
            Image(
              image: AssetImage("assets/loan-bg.png"),
              height: 0.45.sh,
            ),
            30.verticalSpace,
            Text(
              "Help Us Set the Credit Limit for You",
              style: TextStyle(
                color: ColorUtils.BlackColor,
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
              ),
              textAlign: TextAlign.center,
            ),
            8.verticalSpace,
            Text(
              "Allow access to SMS alerts from your bank so we can offer a credit limit that fits your finances.",
              style: TextStyle(
                color: ColorUtils.Grey400,
                fontSize: 16.sp,
                fontWeight: FontWeightUtils.LightRegular,
              ),
              textAlign: TextAlign.center,
            ),
            39.verticalSpace,
            Row(
              children: [
                Checkbox(
                  checkColor: ColorUtils.Purple400,
                  activeColor: ColorUtils.Purple400,
                  focusColor: ColorUtils.Purple400,
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                24.horizontalSpace,
                RichText(
                  text: TextSpan(
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                    children: [
                      TextSpan(text: "By continuing, I agree to the "),
                      TextSpan(
                        text: "Privacy Policy",
                        style: TextStyle(
                          color: ColorUtils.BlueColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                      TextSpan(
                        text: " and ",
                      ),
                      TextSpan(
                        text: "End User License Agreement",
                        style: TextStyle(
                          color: ColorUtils.BlueColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ],
                  ),
                )
              ],
            ),
            24.verticalSpace,
            // CommonViewUtils.buildOnboardingButton(
            //   text: 'Continue',
            //   color: ColorUtils.PrimaryColor,
            //   textColor: ColorUtils.WhiteColor,
            //   onClick: () {
            //     if (isChecked) {
            //       RequestSMSPermission();
            //     } else {
            //       Get.snackbar(
            //         "Agreement Required",
            //         "Please agree to the terms to continue.",
            //         snackPosition: SnackPosition.BOTTOM,
            //         backgroundColor: ColorUtils.Red50,
            //         colorText: ColorUtils.Grey50,
            //       );
            //     }
            //   },
            // ),
            TextButton(
                onPressed: () => Get.to(LoanRequestSuccess()),
                child: Text("Helloe")),
            24.verticalSpace,
          ],
        ),
      ),
    );
  }
}
