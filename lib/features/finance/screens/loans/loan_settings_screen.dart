import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoanSettingsScreen extends StatelessWidget {
  const LoanSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            32.verticalSpace,
            InkWell(
              onTap: () {
                Get.back();
              },
              child: Row(
                children: [
                  Icon(
                    Icons.keyboard_backspace_rounded,
                    size: 16.sp,
                    color: ColorUtils.Grey400,
                  ),
                  12.horizontalSpace,
                  Text(
                    'Back',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                  ),
                ],
              ),
            ),
            8.verticalSpace,
            Text(
              "Loan Settings",
              style:
                  TextStyle(fontSize: 28.sp, fontWeight: FontWeightUtils.Bold),
            ),
            20.verticalSpace,
            Container(
              padding: EdgeInsets.all(8.sp),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  border:
                      Border.all(width: 1.r, color: ColorUtils.GrayDarkColor)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Allow AI Reminders",
                    style:
                        TextStyle(fontSize: 16.sp, color: ColorUtils.Grey400),
                  ),
                  Switch(
                    value: true,
                    onChanged: (value) {},
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
