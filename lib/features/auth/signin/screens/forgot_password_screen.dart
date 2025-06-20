import 'package:avenotrust/base/base_view.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/common/view/common_widget_utils.dart';
import 'package:avenotrust/features/auth/signup/signup_view_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, SignupViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              32.verticalSpace,
              GestureDetector(
                onTap: () => Get.back(),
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
                    )
                  ],
                ),
              ),
              8.verticalSpace,
              Text(
                "Forgot Password",
                style: TextStyle(
                  fontWeight: FontWeightUtils.Regular,
                  fontSize: 28.sp,
                  color: ColorUtils.Grey900,
                ),
              ),
              4.verticalSpace,
              RichText(
                text: TextSpan(
                  text:
                      "No need to panic, we will send a reset link to your email address: ",
                  children: [
                    TextSpan(
                      text: "jtobechukwu223@yahoo.com",
                      recognizer: TapGestureRecognizer()..onTap = null,
                      style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular,
                      ),
                    )
                  ],
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorUtils.Grey400,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                ),
              ),
              32.verticalSpace,
              CommonWidgetUtils().buildCreateAccountTextField(
                context,
                viewModel,
                "Email address",
                "*",
                true,
                "example@yahoo.com",
                viewModel.emailController,
                TextInputType.emailAddress,
                null,
              ),
              32.verticalSpace,
              CommonViewUtils.buildOnboardingButton(
                onClick: () {
                  Get.snackbar(
                    '',
                    '',
                    titleText: Text(
                      'Recovery Sent',
                      style: TextStyle(
                        fontSize: 13.sp,
                        color: ColorUtils.Grey900,
                        fontWeight: FontWeightUtils.LightBold,
                      ),
                    ),
                    messageText: Text(
                      'Check your email for the reset link.',
                      style: TextStyle(
                        color: ColorUtils.Grey900,
                        fontSize: 12.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: ColorUtils.Grey50,
                    colorText: ColorUtils.WhiteColor,
                    duration: Duration(seconds: 3),
                    margin: EdgeInsets.all(16),
                    animationDuration: Duration(milliseconds: 500),
                  );
                },
                text: "Recover account",
                color: ColorUtils.PrimaryColor,
                textColor: ColorUtils.WhiteColor,
              ),
              Spacer(),
              48.verticalSpace
            ],
          ),
        ),
      ),
    );
  }
}
