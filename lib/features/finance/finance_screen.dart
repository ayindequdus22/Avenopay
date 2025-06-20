import 'package:avenotrust/features/finance/screens/loans/loans_screen.dart';
import 'package:avenotrust/features/finance/screens/savings/savings_screen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class FinanceScreen extends StatelessWidget {
  const FinanceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.WhiteColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: 16.h,
            horizontal: 20.w,
          ),
          child: Column(
            children: [
              16.verticalSpace,
              Container(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Finance',
                      style: TextStyle(
                        fontSize: 28.sp,
                        color: ColorUtils.Grey900,
                        fontWeight: FontWeightUtils.Regular,
                      ),
                    ),
                    4.verticalSpace,
                    Text(
                      'Whether you’re saving for later or need a little extra now, choose what works for you.',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtils.Grey400,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ],
                ),
              ),
              32.verticalSpace,
              Container(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () => Get.to(() => SavingsScreen()),
                      child: Container(
                        width: 167.w,
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: ColorUtils.Green50,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            49.verticalSpace,
                            Icon(
                              Icons.savings,
                              color: ColorUtils.Green700,
                              size: 24.sp,
                            ),
                            16.verticalSpace,
                            Text(
                              'Savings',
                              style: TextStyle(
                                color: ColorUtils.Grey900,
                                fontSize: 16.sp,
                                fontWeight: FontWeightUtils.Regular,
                              ),
                            ),
                            4.verticalSpace,
                            Text(
                              'Got a big goal? Save towards it',
                              style: TextStyle(
                                color: ColorUtils.Grey400,
                                fontSize: 12.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    16.horizontalSpace,
                    InkWell(
                      onTap: () => Get.to(() => LoansScreen()),
                      child: Container(
                        width: 167.w,
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16.r),
                          color: ColorUtils.Orange50,
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            49.verticalSpace,
                            Icon(
                              Icons.real_estate_agent,
                              color: ColorUtils.Orange600,
                              size: 24.sp,
                            ),
                            16.verticalSpace,
                            Text(
                              'Loan',
                              style: TextStyle(
                                color: ColorUtils.Grey900,
                                fontSize: 16.sp,
                                fontWeight: FontWeightUtils.Regular,
                              ),
                            ),
                            4.verticalSpace,
                            Text(
                              'Never run out of money for your business',
                              style: TextStyle(
                                color: ColorUtils.Grey400,
                                fontSize: 12.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} // TODO Implement this library.
