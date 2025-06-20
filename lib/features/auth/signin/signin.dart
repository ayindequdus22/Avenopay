import 'package:avenotrust/base/base_view.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/common/view/common_widget_utils.dart';
import 'package:avenotrust/features/auth/signin/screens/forgot_password_screen.dart';
import 'package:avenotrust/features/auth/signin/screens/welcome_screen.dart';
import 'package:avenotrust/features/auth/signup/signup_view_model.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SignIn extends StatelessWidget {
  const SignIn({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, SignupViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CommonViewUtils.buildCommonPadding(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  20.verticalSpace,
                  Text(
                    'RETURNING USERS',
                    style: TextStyle(
                      fontSize: 12.sp,
                      color: ColorUtils.Grey400,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                  ),
                  8.verticalSpace,
                  Expanded(
                    child: Visibility(
                      visible: true,
                      child: _buildDetailsEntry(context, viewModel),
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: 0,
              width: MediaQuery.of(context).size.width,
              child: Image.asset(
                'assets/auth_ellipse.png',
                fit: BoxFit.cover,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailsEntry(BuildContext context, SignupViewModel viewModel) {
    final isChecked = ValueNotifier<bool>(false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          'Sign in to your account',
          style: TextStyle(
            fontWeight: FontWeightUtils.Regular,
            fontSize: 28.sp,
            color: ColorUtils.Grey900,
          ),
        ),
        4.verticalSpace,
        GestureDetector(
          onTap: () => Get.toNamed(RouteConstants.SIGNUP),
          child: RichText(
            text: TextSpan(
              text: 'If you don\'t have an account? ',
              children: [
                TextSpan(
                  text: 'Create Account',
                  recognizer: TapGestureRecognizer()
                    ..onTap = () => Get.toNamed(RouteConstants.SIGNUP),
                  style: TextStyle(
                    color: ColorUtils.BlueColor,
                    fontWeight: FontWeightUtils.Regular,
                    fontSize: 16.sp,
                  ),
                ),
              ],
              style: TextStyle(
                fontSize: 16.sp,
                color: ColorUtils.Grey400,
                fontWeight: FontWeightUtils.LightRegular,
                fontFamily: FontFamily.sfprodisplay,
              ),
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
        8.verticalSpace,
        _buildRememberMeAndForgotPassword(context, viewModel, isChecked),
        32.verticalSpace,
        CommonViewUtils.buildOnboardingButton(
          onClick: () {
            Get.to(() => WelcomeBackScreen());
          },
          text: 'Continue',
          color: ColorUtils.PrimaryColor,
          textColor: ColorUtils.WhiteColor,
        ),
        Spacer(),
      ],
    );
  }

  Widget _buildRememberMeAndForgotPassword(BuildContext context,
      SignupViewModel viewModel, ValueNotifier<bool> isChecked) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            GestureDetector(
              onTap: () {
                isChecked.value = !isChecked.value;
              },
              child: Icon(
                isChecked.value
                    ? CupertinoIcons.checkmark_square
                    : CupertinoIcons.square,
                size: 24.sp,
                color: ColorUtils.Grey400,
              ),
            ),
            8.horizontalSpace,
            Text(
              'Remember Me',
              style: TextStyle(
                fontSize: 16.sp,
                color: ColorUtils.Grey400,
                fontWeight: FontWeightUtils.LightRegular,
              ),
            ),
          ],
        ),
        GestureDetector(
          onTap: () => Get.to(() => ForgotPasswordScreen()),
          child: Text(
            'Forgot password',
            style: TextStyle(
              fontSize: 16.sp,
              color: ColorUtils.PrimaryColor,
              fontWeight: FontWeightUtils.LightRegular,
            ),
          ),
        ),
      ],
    );
  }
}
