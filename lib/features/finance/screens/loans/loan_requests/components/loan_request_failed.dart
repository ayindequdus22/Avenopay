  import 'package:avenotrust/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Column loanRequestFailed(String header, String details) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: 80.w,
          height: 80.w,
          decoration: BoxDecoration(
              color: ColorUtils.FlushbarErrorColor,
              borderRadius: BorderRadius.circular(10.r)),
          child: Icon(
            Icons.close,
            color: ColorUtils.WhiteColor,
            size: 40.r,
          ),
        ),
        40.verticalSpace,
        Text(
          header,
          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w500),
        ),
        13.verticalSpace,
        Text(
          details,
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
                style: TextStyle(color: ColorUtils.WhiteColor, fontSize: 16.sp),
              ),
              style: ButtonStyle(
                  backgroundColor:
                      WidgetStatePropertyAll(ColorUtils.PrimaryColor))),
        ),
      ],
    );
  }

