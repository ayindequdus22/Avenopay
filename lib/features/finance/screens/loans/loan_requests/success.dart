import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class LoanRequestSuccess extends StatelessWidget {
  const LoanRequestSuccess({super.key});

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
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 80.w,
                height: 80.w,
                decoration: BoxDecoration(
                    color: ColorUtils.FlushbarErrorColor,
                    borderRadius: BorderRadius.circular(10.r)),
                child: Icon(
                  Icons.check_outlined,
                  color: ColorUtils.WhiteColor,
                  size: 40.r,
                ),
              ),
              40.verticalSpace,
              Text(
                "All done",
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
              ),
              13.verticalSpace,
              Text(
                "Your loan request was sent our successfully, and will be disbursed in few minutes.",
                style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w400,
                    color: ColorUtils.Grey400),
                textAlign: TextAlign.center,
              ),
              20.verticalSpace,
              SizedBox(
                height: 55.h,
                width: double.infinity,
                child: ElevatedButton(
                    onPressed: () {},
                    child: Text(
                      "Okay",
                      style: TextStyle(
                          color: ColorUtils.WhiteColor, fontSize: 16.sp),
                    ),
                    style: ButtonStyle(
                        backgroundColor:
                            WidgetStatePropertyAll(ColorUtils.PrimaryColor))),
              ),
            ],
          ),
        ));
  }
}
