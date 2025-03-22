import 'package:avenopay/features/onboarding/model/onboarding_model.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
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
        Text(onboardingModel.title, style: TextStyle(fontWeight: FontWeightUtils.Bold, fontSize: 18.sp)),
        Text(onboardingModel.description, style: TextStyle(fontSize: 15.sp, color: ColorUtils().InActiveColor)),
        100.sbH,
        Image.asset(onboardingModel.image, width: 250, height: 300),
      ],
    );
  }
}
