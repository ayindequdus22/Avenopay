import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/auth/signup/screens/verify_email.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:lottie/lottie.dart';

class VerifyPasswordScreen extends StatefulWidget {
  final String enteredPassword;

  const VerifyPasswordScreen({super.key, required this.enteredPassword});

  @override
  State<VerifyPasswordScreen> createState() => _VerifyPasswordScreenState();
}

class _VerifyPasswordScreenState extends State<VerifyPasswordScreen> {
  final TextEditingController _pinController = TextEditingController();
  bool _isLoading = false;
  bool _showError = false;

  void _onKeyboardTap(String value) {
    if (_pinController.text.length < 6) {
      setState(() {
        _pinController.text += value;
        _showError = false;
      });
    }
  }

  void _onBackspace() {
    if (_pinController.text.isNotEmpty) {
      setState(() {
        _pinController.text =
            _pinController.text.substring(0, _pinController.text.length - 1);
        _showError = false;
      });
    }
  }

  Widget _buildLoadingDialog() {
    return Center(
      child: Container(
        width: 271.w,
        height: 99.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF00000099),
            ),
          ],
        ),
        child: Lottie.asset(
          'assets/animations/loading.json',
          width: 200.w,
          height: 150.h,
          fit: BoxFit.contain,
        ),
      ),
    );
  }

  Widget _buildNumberButton({
    String? text,
    Icon? icon,
    VoidCallback? onTap,
    Color? textColor,
    double? textSize,
    FontWeight? textWeight,
  }) {
    return GestureDetector(
      onTap: onTap ?? () => _onKeyboardTap(text!),
      child: Container(
        margin: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        height: 60.h,
        width: 111.33.w,
        decoration: BoxDecoration(
          color: ColorUtils.WhiteColor,
          borderRadius: BorderRadius.circular(4.r),
          boxShadow: const [
            BoxShadow(
              color: Color.fromARGB(26, 0, 0, 0),
              blurRadius: 1,
              offset: Offset(0, 1),
            ),
          ],
        ),
        alignment: Alignment.center,
        child: icon ??
            Text(
              text!,
              style: TextStyle(
                fontSize: textSize ?? 20.sp,
                color: textColor ?? ColorUtils.Grey900,
                fontWeight: textWeight ?? FontWeightUtils.LightRegular,
              ),
            ),
      ),
    );
  }

  Widget _buildKeypad() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(child: _buildNumberButton(text: '1')),
            Expanded(child: _buildNumberButton(text: '2')),
            Expanded(child: _buildNumberButton(text: '3')),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildNumberButton(text: '4')),
            Expanded(child: _buildNumberButton(text: '5')),
            Expanded(child: _buildNumberButton(text: '6')),
          ],
        ),
        Row(
          children: [
            Expanded(child: _buildNumberButton(text: '7')),
            Expanded(child: _buildNumberButton(text: '8')),
            Expanded(child: _buildNumberButton(text: '9')),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _buildNumberButton(
                text: 'Sign out',
                textSize: 16.sp,
                textWeight: FontWeightUtils.Regular,
                textColor: ColorUtils.Purple700,
                onTap: () => Get.back(),
              ),
            ),
            Expanded(child: _buildNumberButton(text: '0', textSize: 24.sp)),
            Expanded(
              child: _buildNumberButton(
                icon: Icon(
                  Icons.backspace_outlined,
                  color: ColorUtils.Grey400,
                  size: 19.sp,
                ),
                onTap: _onBackspace,
              ),
            ),
          ],
        ),
        12.verticalSpace,
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/encrypted.png'),
            SizedBox(width: 11.sp),
            Text(
              "Avenotrust secure numeric keypad",
              style: TextStyle(color: ColorUtils.PrimaryColor, fontSize: 13.sp),
            ),
          ],
        ),
        20.verticalSpace,
      ],
    );
  }

  Future<void> _verifyPassword() async {
    if (_pinController.text.length != 6) return;

    setState(() => _isLoading = true);

    await Future.delayed(const Duration(seconds: 2));

    setState(() => _isLoading = false);

    if (_pinController.text == widget.enteredPassword) {
      Get.to(() => const VerifyEmailScreen());
    } else {
      setState(() => _showError = true);
      Get.snackbar(
        'Password Mismatch',
        'The passwords you entered do not match',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                    "Verify password",
                    style: TextStyle(
                      fontWeight: FontWeightUtils.Regular,
                      fontSize: 28.sp,
                      color: ColorUtils.Grey900,
                    ),
                  ),
                  RichText(
                    text: TextSpan(
                      text:
                          "Enter a secret PIN to keep your transactions safe. Do not share with anybody. ",
                      children: [
                        TextSpan(
                          text: "Learn more.",
                          recognizer: TapGestureRecognizer()..onTap = null,
                          style: TextStyle(
                            color: ColorUtils.BlueColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                        )
                      ],
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: _showError
                            ? ColorUtils.RedColor
                            : ColorUtils.Grey400,
                        fontFamily: FontFamily.sfprodisplay,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ),
                  64.verticalSpace,
                  Center(
                    child: Pinput(
                      controller: _pinController,
                      length: 6,
                      showCursor: true,
                      obscureText: true,
                      useNativeKeyboard: false,
                      defaultPinTheme: PinTheme(
                        width: 48.w,
                        height: 48.w,
                        textStyle: TextStyle(fontSize: 20.sp),
                        decoration: BoxDecoration(
                          color: ColorUtils.Purple50,
                          borderRadius: BorderRadius.circular(8.r),
                          border: _showError
                              ? Border.all(color: ColorUtils.RedColor)
                              : null,
                        ),
                      ),
                    ),
                  ),
                  72.verticalSpace,
                  Hero(
                    tag: "get-started-ref",
                    child: CommonViewUtils.buildOnboardingButton(
                      onClick: _verifyPassword,
                      text: "Continue",
                      color: _pinController.text.length == 6
                          ? ColorUtils.PrimaryColor
                          : ColorUtils.Grey500,
                      textColor: ColorUtils.WhiteColor,
                    ),
                  ),
                  const Spacer(),
                  _buildKeypad(),
                ],
              ),
            ),
          ),
          if (_isLoading)
            Container(
              color: Colors.black54,
              child: _buildLoadingDialog(),
            ),
        ],
      ),
    );
  }
}
