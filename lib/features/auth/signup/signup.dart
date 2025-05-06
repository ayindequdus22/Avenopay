import 'package:avenopay/base/base_view.dart';
import 'package:avenopay/common/view/bottom_sheet_view_utils.dart';
import 'package:avenopay/common/view/common_view_utils.dart';
import 'package:avenopay/common/view/common_widget_utils.dart';
import 'package:avenopay/features/auth/signup/screens/enter_password.dart';
import 'package:avenopay/features/auth/signup/signup_view_model.dart';
import 'package:avenopay/gen/assets.gen.dart';
import 'package:avenopay/gen/fonts.gen.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/data_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:avenopay/utils/route_constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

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
                    20.sbH,
                    Text(
                      'NEW USERS',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtils.Grey400,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                    8.sbH,
                    Expanded(
                      child: Visibility(
                          visible: viewModel.signUpStep.value == 1,
                          child: _buildDetailsEntry(context, viewModel)),
                    )
                  ]),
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
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Let's set up your account",
          style: TextStyle(
            fontWeight: FontWeightUtils.Regular,
            fontSize: 28.sp,
            color: ColorUtils.Grey900,
          ),
        ),
        GestureDetector(
          onTap: () => Get.toNamed(RouteConstants.SIGNIN),
          child: RichText(
            text: TextSpan(
                text: "Already have an account? ",
                children: [
                  TextSpan(
                      text: "Login",
                      recognizer: TapGestureRecognizer()..onTap = null,
                      style: TextStyle(
                        color: ColorUtils.BlueColor,
                        fontWeight: FontWeightUtils.LightRegular,
                        fontSize: 16.sp,
                      ))
                ],
                style: TextStyle(
                  fontSize: 16.sp,
                  color: ColorUtils.Grey400,
                  fontWeight: FontWeightUtils.LightRegular,
                  fontFamily: FontFamily.sfprodisplay
                )),
          ),
        ),
        25.sbH,
        _buildUserDetailEntry(context, viewModel),
        32.sbH,
        _buildTermsView(context, viewModel),
        32.sbH,
        _buildGoogleSignupBox(context),
        Spacer(),
      ],
    );
  }

  Widget _buildUserDetailEntry(
      BuildContext context, SignupViewModel viewModel) {
    return Column(
      children: [
        CommonWidgetUtils().buildCreateAccountTextField(
            context,
            viewModel,
            "First Name",
            "*",
            true,
            "First Name",
            viewModel.firstnameController,
            TextInputType.text,
            null),
        16.sbH,
        CommonWidgetUtils().buildCreateAccountTextField(
            context,
            viewModel,
            "Last Name",
            "*",
            true,
            "Last Name",
            viewModel.lastnameController,
            TextInputType.text,
            null),
        16.sbH,
        CommonWidgetUtils().buildPhoneNumberTextField(
          context,
          viewModel,
          "Phone number",
          null,
          "Enter mobile number",
          viewModel.phoneNumberController,
          true,
          null,
        ),
      ],
    );
  }

  Widget _buildTermsView(BuildContext context, SignupViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        RichText(
            text: TextSpan(
                text: 'By continuing, you agree to Avenotrust\'s "',
                style: TextStyle(
                    fontFamily: FontFamily.sfprodisplay,
                    fontSize: 14.sp,
                    color: ColorUtils().InActiveColor),
                children: [
              TextSpan(
                  text: 'Privacy Policy',
                  style: TextStyle(color: ColorUtils.BlueColor)),
              TextSpan(text: ' and '),
              TextSpan(
                  text: 'Terms of Use',
                  style: TextStyle(color: ColorUtils.BlueColor)),
            ])),
        // ),
        //   ],
        // ),
        20.sbH,
        Hero(
          tag: "get-started-ref",
          child: CommonViewUtils.buildOnboardingButton(
            onClick: () => Get.to(() => EnterPasswordScreen()),
            text: "Continue",
            color: ColorUtils.PrimaryColor,
            textColor: ColorUtils.WhiteColor,
          ),
        )
      ],
    );
  }

  Widget _buildGoogleSignupBox(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      decoration: BoxDecoration(
          color: ColorUtils.WhiteColor,
          borderRadius: BorderRadius.circular(8.r),
          boxShadow: [
            BoxShadow(
              offset: Offset(0, 5),
              blurRadius: 20,
              spreadRadius: 0,
              color: Color.fromARGB(10, 141, 89, 181),
            )
          ]),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Image.asset('assets/devicon_google.png'),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sign up with Google',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
              Text(
                'Use your personals details to create an \naccount with Avenotrust',
                style: TextStyle(
                  color: ColorUtils.Grey400,
                  fontSize: 12.sp,
                  fontWeight: FontWeightUtils.LightRegular,
                ),
              ),
            ],
          ),
          Icon(
            Icons.arrow_forward_ios_rounded,
            color: ColorUtils.Grey900,
            size: 24.sp,
          )
        ],
      ),
    );
  }
}
