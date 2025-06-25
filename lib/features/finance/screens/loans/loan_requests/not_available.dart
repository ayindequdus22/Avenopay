import 'package:avenotrust/features/finance/screens/loans/loan_requests/components/loan_request_failed.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoanRequestNotAvailable extends StatelessWidget {
  const LoanRequestNotAvailable({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
                      'Loan Request',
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
      body: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
        ),
        child: loanRequestFailed("Personal loans aren’t available now",
            "We’re still preparing this feature. Check back soon to get access to quick loans."),
      ),
    );
  }
}
