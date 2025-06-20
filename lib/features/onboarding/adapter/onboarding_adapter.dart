import 'package:avenotrust/features/onboarding/model/onboarding_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OnboardingAdapter extends StatelessWidget {
  final OnboardingModel onboardingModel;
  const OnboardingAdapter({super.key, required this.onboardingModel});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(onboardingModel.title,
            style: TextStyle(
                fontWeight: FontWeightUtils.Regular,
                fontSize: 28.sp,
                color: ColorUtils.Grey900)),
        Text(onboardingModel.description,
            style: TextStyle(fontSize: 16.sp, color: ColorUtils.Grey500)),
        80.verticalSpace,
        Image.asset(onboardingModel.image, width: 240.w, height: 238.h),
        80.verticalSpace,
      ],
    );
  }
}
