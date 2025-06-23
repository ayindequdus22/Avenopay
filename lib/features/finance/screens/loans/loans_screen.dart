import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/controllers/loans_controller.dart';
import 'package:avenotrust/features/finance/screens/loans/loan_offers_screen.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/models/loan_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class LoansScreen extends StatelessWidget {
  const LoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoansController controller = Get.put(LoansController());

    return Scaffold(
      backgroundColor: ColorUtils.Purple50,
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
                      'Loans',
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
      body: Stack(
        children: [
          Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    32.verticalSpace,
                    Text(
                      'You owe',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtils.Grey400,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                    4.verticalSpace,
                    Obx(() => Text(
                          '₦${NumberFormat('#,##0.00', 'en_US').format(controller.totalOwed)}',
                          style: TextStyle(
                            fontSize: 32.sp,
                            fontWeight: FontWeightUtils.Bold,
                            color: ColorUtils.Grey900,
                          ),
                        )),
                    129.verticalSpace,
                  ],
                ),
              ),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: ColorUtils().BackgroundColor,
                  ),
                ),
              ),
            ],
          ),
          Positioned(
            top: 123.h,
            left: 0,
            right: 0,
            bottom: 0,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Obx(() {
                if (controller.loans.isEmpty) {
                  return Column(
                    children: [
                      _buildEmptyState(),
                      Spacer(),
                      _buildLoanOfferSection(),
                    ],
                  );
                } else {
                  return Column(
                    children: [
                      _buildLoanHeader(),
                      16.verticalSpace,
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            children: [
                              ...controller.loans
                                  .map((loan) => _buildLoanItem(loan)),
                            ],
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      _buildLoanOfferSection(),
                    ],
                  );
                }
              }),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 32.h,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: ColorUtils.WhiteColor,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'assets/Loan.png',
            width: 64.w,
            height: 64.h,
          ),
          32.verticalSpace,
          Text(
            'No active loans',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeightUtils.Regular,
              color: ColorUtils.Grey900,
            ),
          ),
          8.verticalSpace,
          Text(
            "You haven't taken any loans. Check loan offers to view loans",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              color: ColorUtils.Grey400,
              fontWeight: FontWeightUtils.LightRegular,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoanHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Recent Loans',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeightUtils.Regular,
            color: ColorUtils.Grey900,
          ),
        ),
        InkWell(
          onTap: () {},
          child: Icon(
            Icons.trending_flat,
            size: 24.sp,
            color: ColorUtils.Purple400,
          ),
        ),
      ],
    );
  }

  Widget _buildLoanItem(Loan loan) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 16.h,
      ),
      decoration: BoxDecoration(
        color: ColorUtils.WhiteColor,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: ColorUtils().BackgroundColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Icon(
              Icons.paragliding_outlined,
              size: 24.sp,
              color: ColorUtils.Purple400,
            ),
          ),
          16.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          loan.type,
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                        4.verticalSpace,
                        RichText(
                          text: TextSpan(
                            text: 'Paid ',
                            children: [
                              TextSpan(
                                  text: loan.amountPaid,
                                  style: TextStyle(
                                    color: ColorUtils.Grey400,
                                    fontWeight: FontWeightUtils.LightRegular,
                                    fontSize: 12.sp,
                                    fontFamily: FontFamily.sfprodisplay,
                                  ),
                                  children: [
                                    TextSpan(
                                      text: ' out of ${loan.totalAmount}',
                                      style: TextStyle(
                                        fontSize: 12.sp,
                                        color: ColorUtils.Grey400,
                                        fontWeight: FontWeightUtils.Regular,
                                        fontFamily: FontFamily.sfprodisplay,
                                      ),
                                    )
                                  ]),
                            ],
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: ColorUtils.Grey400,
                              fontWeight: FontWeightUtils.Regular,
                              fontFamily: FontFamily.sfprodisplay,
                            ),
                          ),
                        ),
                      ],
                    ),
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.arrow_forward_ios,
                        size: 24.sp,
                        color: ColorUtils.Grey400,
                      ),
                    ),
                  ],
                ),
                16.verticalSpace,
                Divider(height: 1, color: Color(0xFFF2F4F7)),
                16.verticalSpace,
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      loan.dueDate,
                      style: TextStyle(
                        fontSize: 12.sp,
                        color: ColorUtils.Grey400,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                    Text(
                      loan.status,
                      style: TextStyle(
                        fontSize: 12.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                        color: loan.status == 'Overdue'
                            ? ColorUtils.Red500
                            : ColorUtils.Green700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoanOfferSection() {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Get a loan',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeightUtils.Regular,
              color: ColorUtils.Grey900,
            ),
          ),
          10.verticalSpace,
          Text(
            'Access quick loans to handle your urgent needs or grab new opportunities.',
            style: TextStyle(
              color: ColorUtils.Grey400,
              fontWeight: FontWeightUtils.LightRegular,
              fontSize: 16.sp,
            ),
          ),
          25.verticalSpace,
          CommonViewUtils.buildOnboardingButton(
            text: 'Check loan offers',
            color: ColorUtils.PrimaryColor,
            textColor: ColorUtils.WhiteColor,
            onClick: () => Get.to(() => LoanOffersScreen()),
          ),
          24.verticalSpace,
        ],
      ),
    );
  }
}
