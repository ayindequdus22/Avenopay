import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/common/view/common_widget_utils.dart';
import 'package:avenotrust/features/auth/signup/signup.dart';
import 'package:avenotrust/features/auth/signup/signup_view_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  final SignupViewModel viewModel = Get.put(SignupViewModel());
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            CommonViewUtils.buildCommonPadding(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  20.verticalSpace,
                  Text(
                    'NEW USERS',
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: ColorUtils.Grey400,
                    ),
                  ),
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
                            recognizer: TapGestureRecognizer()
                              ..onTap =
                                  () => Get.toNamed(RouteConstants.SIGNIN),
                            style: TextStyle(
                              color: ColorUtils.BlueColor,
                              fontWeight: FontWeightUtils.LightRegular,
                              fontSize: 16.sp,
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
                  Hero(
                    tag: "get-started-ref",
                    child: CommonViewUtils.buildOnboardingButton(
                      onClick: () => Get.to(() => Signup()),
                      text: "Continue",
                      color: ColorUtils.PrimaryColor,
                      textColor: ColorUtils.WhiteColor,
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
}
