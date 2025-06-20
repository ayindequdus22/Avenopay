// lib/features/finance/screens/loans/loan_offers_screen.dart
import 'package:avenopay/controllers/loans_controller.dart';
import 'package:avenopay/features/auth/signin/screens/welcome_screen.dart';
import 'package:avenopay/features/finance/screens/loans/overdraft_screen.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoanOffersScreen extends StatelessWidget {
  const LoanOffersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final LoansController controller = Get.find<LoansController>();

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
                      'Offers',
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            24.verticalSpace,
            Text(
              'What type of loan so you like?',
              style: TextStyle(
                fontSize: 18.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            8.verticalSpace,
            Expanded(
              child: Obx(() => ListView.separated(
                    itemCount: controller.loanOffers.length,
                    separatorBuilder: (context, index) => 16.verticalSpace,
                    itemBuilder: (context, index) {
                      final offer = controller.loanOffers[index];
                      return _buildLoanOfferCard(offer);
                    },
                  )),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoanOfferCard(LoanOffer offer) {
    return GestureDetector(
      onTap: () {
        Get.to(() => Overdraft());
      },
      child: Container(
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
                offer.icon,
                size: 24.sp,
                color: ColorUtils.Purple400,
              ),
            ),
            16.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    offer.title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                      color: ColorUtils.Grey900,
                    ),
                  ),
                  4.verticalSpace,
                  Text(
                    offer.description,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                      color: ColorUtils.Grey400,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right,
              size: 24.sp,
              color: ColorUtils.Grey500,
            ),
          ],
        ),
      ),
    );
  }
}
