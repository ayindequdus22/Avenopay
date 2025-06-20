import 'package:avenotrust/base/base_view.dart';
import 'package:avenotrust/common/view/bottom_sheet_view_utils.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/common/view/common_widget_utils.dart';
import 'package:avenotrust/features/auth/signup/screens/enter_password.dart';
import 'package:avenotrust/features/auth/signup/signup_view_model.dart';
import 'package:avenotrust/gen/assets.gen.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/data_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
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
                    20.verticalSpace,
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //   crossAxisAlignment: CrossAxisAlignment.center,
                    //   children: [
                    Text(
                      'NEW USERS',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: ColorUtils.Grey400,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                    // InkWell(
                    //   onTap: () => Get.back(),
                    //   child: Icon(Icons.close_rounded, size: 25.dm),
                    // ),
                    //   ],
                    // ),
                    8.verticalSpace,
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
                    fontFamily: FontFamily.sfprodisplay)),
          ),
        ),
        25.verticalSpace,
        _buildUserDetailEntry(context, viewModel),
        32.verticalSpace,
        _buildTermsView(context, viewModel),
        32.verticalSpace,
        _buildGoogleSignupBox(context),
        Spacer(),
      ],
    );
  }

  Widget _buildUserDetailEntry(
      BuildContext context, SignupViewModel viewModel) {
    return Column(
      children: [
        // CommonWidgetUtils<SignupViewModel>().buildGenericTextField(
        //     context,
        //     viewModel,
        //     null,
        //     null,
        //     viewModel.selectedDetailEntryTypeListener.value.hint,
        //     viewModel.userDetailsController,
        //     true,
        //     (viewModel.selectedDetailEntryTypeListener.value.value == "phone")
        //         ? TextInputType.phone
        //         : TextInputType.emailAddress,
        //     null,
        //     prefixIcon: Icon(
        //         viewModel.selectedDetailEntryTypeListener.value.icon,
        //         size: 20.dm),
        //     suffixIcon: InkWell(
        //       onTap: () {
        //         BottomSheetViewUtils.CustomModalBottomSheet(
        //             context: context,
        //             showFullBottomSheet: true,
        //             child: _buildUserDetailEntryBottomSheetView(
        //                 context, viewModel));
        //       },
        //       child: Icon(Icons.arrow_drop_down, size: 25.dm),
        //     )),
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
        16.verticalSpace,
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
        16.verticalSpace,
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
        // Row(
        //   crossAxisAlignment: CrossAxisAlignment.start,
        //   children: [
        //     Checkbox(
        //         value: viewModel.termsListener.value,
        //         side: BorderSide(color: ColorUtils.GrayDarkColor),
        //         activeColor: ColorUtils.PrimaryColor,
        //         onChanged: (value) => viewModel.termsListener.value = value!),
        //     7.horizontalSpace,
        // Expanded(
        //   child:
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
        20.verticalSpace,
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

  // Widget _buildUserDetailEntryBottomSheetView(
  //     BuildContext context, SignupViewModel viewModel) {
  //   return Padding(
  //     padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 18.w),
  //     child: Column(
  //       crossAxisAlignment: CrossAxisAlignment.stretch,
  //       children: [
  //         Text("Select verification method",
  //             textAlign: TextAlign.center,
  //             style: TextStyle(
  //                 fontSize: 22.sp, fontWeight: FontWeightUtils.LightBold)),
  //         25.verticalSpace,
  //         Column(
  //           crossAxisAlignment: CrossAxisAlignment.stretch,
  //           children: DataUtils.userDetailEntryTypeList.map((entryModel) {
  //             return InkWell(
  //               onTap: () {
  //                 viewModel.selectedDetailEntryTypeListener.value = entryModel;
  //                 Get.back();
  //               },
  //               child: Container(
  //                 decoration: BoxDecoration(
  //                     color: (viewModel.selectedDetailEntryTypeListener.value ==
  //                             entryModel)
  //                         ? ColorUtils.GraySlightColor
  //                         : Colors.transparent,
  //                     borderRadius: 10.rnd),
  //                 padding:
  //                     EdgeInsets.symmetric(vertical: 13.h, horizontal: 18.w),
  //                 margin: EdgeInsets.only(bottom: 14.h),
  //                 child: Row(
  //                   children: [
  //                     Icon(entryModel.icon,
  //                         size: 23.dm, color: ColorUtils().InActiveColor),
  //                     15.horizontalSpace,
  //                     Text(
  //                       entryModel.hint,
  //                       style: TextStyle(
  //                           fontSize: 18.sp, color: ColorUtils().InActiveColor),
  //                     )
  //                   ],
  //                 ),
  //               ),
  //             );
  //           }).toList(),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}
