import 'package:avenotrust/controllers/savings_controller.dart';
import 'package:avenotrust/features/finance/screens/savings/save_money_screen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PocketDetailsScreen extends StatelessWidget {
  final String title;
  final double percentage;
  final String amountSaved;
  final String targetAmount;
  final String deadline;
  final Color color;
  final String reminder;

  const PocketDetailsScreen({
    super.key,
    required this.title,
    required this.percentage,
    required this.amountSaved,
    required this.targetAmount,
    required this.deadline,
    required this.color,
    required this.reminder,
  });

  void _showSafelockSnackbar() {
    Get.snackbar(
      '',
      '',
      titleText: const SizedBox.shrink(),
      messageText: Stack(
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 16.h,
            ),
            decoration: BoxDecoration(
              color: ColorUtils.Red50,
              border: BorderDirectional(
                start: BorderSide(
                  color: ColorUtils.Red500,
                  width: 8.w,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'This account is set to Safelock.',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      Text(
                        'Update Pocket Settings to withdraw.',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '1s ago',
                  style: TextStyle(
                    color: ColorUtils.Grey400,
                    fontSize: 12.sp,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      backgroundColor: Colors.transparent,
      margin: EdgeInsets.only(
        top: 10.h,
        left: 20.w,
        right: 20.w,
      ),
      padding: EdgeInsets.zero,
      borderRadius: 8.r,
      duration: const Duration(seconds: 3),
      isDismissible: true,
      forwardAnimationCurve: Curves.easeOut,
      reverseAnimationCurve: Curves.easeIn,
    );
  }

  @override
  Widget build(BuildContext context) {
    final SavingsController controller = Get.put(SavingsController());

    return Scaffold(
      backgroundColor: ColorUtils.WhiteColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              32.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  InkWell(
                    onTap: () => Get.back(),
                    child: Icon(
                      Icons.keyboard_arrow_left_rounded,
                      size: 24.sp,
                      color: ColorUtils.PrimaryColor,
                    ),
                  ),
                  80.horizontalSpace,
                  Center(
                    child: Text(
                      title,
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ),
                ],
              ),
              24.verticalSpace,
              Container(
                padding: EdgeInsets.all(16.w),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorUtils.Grey50),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: 64.w,
                      height: 64.h,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            width: 64.w,
                            height: 64.h,
                            child: CircularProgressIndicator(
                              value: percentage / 100,
                              backgroundColor: ColorUtils.Grey50,
                              color: color,
                              strokeWidth: 17.w,
                            ),
                          ),
                          Text(
                            '${(percentage).toStringAsFixed(0)}%',
                            style: TextStyle(
                              fontSize: 12.sp,
                              fontWeight: FontWeightUtils.Regular,
                              color: color,
                            ),
                          ),
                        ],
                      ),
                    ),
                    24.horizontalSpace,
                    Expanded(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Amount saved',
                                    style: TextStyle(
                                      color: ColorUtils.Grey400,
                                      fontWeight: FontWeightUtils.LightRegular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  4.verticalSpace,
                                  Text(
                                    amountSaved,
                                    style: TextStyle(
                                      color: color,
                                      fontWeight: FontWeightUtils.Regular,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                ],
                              ),
                              16.verticalSpace,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Deadline:',
                                    style: TextStyle(
                                      color: ColorUtils.Grey400,
                                      fontWeight: FontWeightUtils.LightRegular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  4.verticalSpace,
                                  Text(
                                    deadline,
                                    style: TextStyle(
                                      color: ColorUtils.Grey900,
                                      fontWeight: FontWeightUtils.Regular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Target Amount',
                                    style: TextStyle(
                                      color: ColorUtils.Grey400,
                                      fontWeight: FontWeightUtils.LightRegular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  4.verticalSpace,
                                  Text(
                                    targetAmount,
                                    style: TextStyle(
                                      color: ColorUtils.Grey900,
                                      fontWeight: FontWeightUtils.Regular,
                                      fontSize: 16.sp,
                                    ),
                                  ),
                                ],
                              ),
                              16.verticalSpace,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    'Reminder:',
                                    style: TextStyle(
                                      color: ColorUtils.Grey400,
                                      fontWeight: FontWeightUtils.LightRegular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                  4.verticalSpace,
                                  Text(
                                    reminder,
                                    style: TextStyle(
                                      color: ColorUtils.Grey900,
                                      fontWeight: FontWeightUtils.Regular,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              24.verticalSpace,
              Padding(
                padding: EdgeInsets.symmetric(vertical: 16.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          controller.updateSelectedPocket(title);
                          Get.to(() => SaveMoneyScreen());
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: ColorUtils.PrimaryColor,
                          padding: EdgeInsets.symmetric(
                            vertical: 16.h,
                            horizontal: 16.w,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          'Save Money',
                          style: TextStyle(
                            color: ColorUtils.WhiteColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                          ),
                        ),
                      ),
                    ),
                    16.horizontalSpace,
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          _showSafelockSnackbar();
                          Get.dialog(
                            SuccessWithdrawalDialog(
                              onDone: () {
                                Get.back();
                              },
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: BorderSide(color: ColorUtils.Purple600),
                          padding: EdgeInsets.symmetric(
                            vertical: 16.h,
                            horizontal: 16.w,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                        ),
                        child: Text(
                          'Withdraw',
                          style: TextStyle(
                            color: ColorUtils.PrimaryColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                          ),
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
}

class SuccessWithdrawalDialog extends StatelessWidget {
  final VoidCallback onDone;

  const SuccessWithdrawalDialog({super.key, required this.onDone});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 60.w,
              height: 60.h,
              decoration: BoxDecoration(
                color: ColorUtils.Purple400,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.check,
                size: 40.sp,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 32.h),
            Text(
              'Successful Withdrawal',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Funds from this pocket have been moved to your Naira account.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeightUtils.LightRegular,
                color: ColorUtils.Grey400,
              ),
            ),
            SizedBox(height: 32.h),
            Container(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onDone,
                style: ElevatedButton.styleFrom(
                  backgroundColor: ColorUtils.Purple400,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(24.r),
                  ),
                ),
                child: Text(
                  'Done',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.Regular,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
