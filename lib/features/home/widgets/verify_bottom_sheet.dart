import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VerifyBottomSheet extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 32.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 100.w,
            height: 100.h,
            decoration: BoxDecoration(
              color: ColorUtils.Purple400,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.verified_user,
              color: Colors.white,
              size: 48.sp,
            ),
          ),
          32.verticalSpace,
          Text(
            'Verify your account',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeightUtils.Regular,
              color: ColorUtils.Grey900,
            ),
            textAlign: TextAlign.center,
          ),
          8.verticalSpace,
          Text(
            'Verify your account to start enjoying all the features on Avenotrust app.',
            style: TextStyle(
              fontSize: 16.sp,
              fontWeight: FontWeightUtils.LightRegular,
              color: ColorUtils.Grey400,
            ),
            textAlign: TextAlign.center,
          ),
          32.verticalSpace,
          CommonViewUtils.buildOnboardingButton(
            onClick: () {
              Get.back();
              Get.snackbar(
                "Verification Incoming....",
                "Please have the necessary documents",
                snackPosition: SnackPosition.BOTTOM,
                backgroundColor: const Color.fromARGB(120, 106, 0, 101),
                colorText: ColorUtils.WhiteColor,
              );
            },
            text: "Verify now",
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
    );
  }
}
