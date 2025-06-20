import 'dart:async';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/auth/signup/screens/take_selfie.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:pinput/pinput.dart';

// VerifyEmailScreen: Main screen for email verification
class VerifyEmailScreen extends StatefulWidget {
  const VerifyEmailScreen({super.key});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  final TextEditingController _pinController = TextEditingController();
  final int _countdownDuration = 60;
  late int _remainingSeconds;
  late Timer _timer;
  bool _isLoading = false;
  bool _showError = false;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = _countdownDuration;
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() => _remainingSeconds--);
      } else {
        _timer.cancel();
      }
    });
  }

  String _formatTime(int seconds) =>
      '${(seconds ~/ 60).toString().padLeft(2, '0')}:${(seconds % 60).toString().padLeft(2, '0')}';

  void _resendCode() {
    if (_remainingSeconds == 0) {
      setState(() {
        _remainingSeconds = _countdownDuration;
        _startTimer();
      });
      Get.snackbar('Code Sent', 'New verification code sent to your email');
    }
  }

  Future<void> _verifyEmail() async {
    if (_pinController.text.length != 6) return;

    setState(() => _isLoading = true);
    await Future.delayed(const Duration(seconds: 1));
    setState(() => _isLoading = false);

    Get.bottomSheet(const EnterPinBottomSheet(), isScrollControlled: true);
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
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
                        ),
                      ],
                    ),
                  ),
                  8.verticalSpace,
                  Text(
                    "Verify email address",
                    style: TextStyle(
                      fontWeight: FontWeightUtils.Regular,
                      fontSize: 28.sp,
                      color: ColorUtils.Grey900,
                    ),
                  ),
                  Text(
                    "Enter the 6-digit verification code sent to your email address johnchukwu8977@gmail.com",
                    style: TextStyle(
                      fontSize: 16.sp,
                      color: ColorUtils.Grey400,
                      fontFamily: FontFamily.sfprodisplay,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                  ),
                  24.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        _formatTime(_remainingSeconds),
                        style: TextStyle(
                          fontWeight: FontWeightUtils.Regular,
                          fontSize: 16.sp,
                          color: ColorUtils.Grey900,
                        ),
                      ),
                    ],
                  ),
                  16.verticalSpace,
                  Center(
                    child: Pinput(
                      controller: _pinController,
                      length: 6,
                      showCursor: true,
                      obscureText: true,
                      useNativeKeyboard: true,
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
                  48.verticalSpace,
                  InkWell(
                    onTap: _remainingSeconds == 0 ? _resendCode : null,
                    child: Text(
                      'Resend code',
                      style: TextStyle(
                        color: _remainingSeconds == 0
                            ? ColorUtils.BlueColor
                            : ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ),
                  16.verticalSpace,
                  InkWell(
                    onTap: null,
                    child: Text(
                      'Change email address',
                      style: TextStyle(
                        color: ColorUtils.BlueColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ),
                  32.verticalSpace,
                  Hero(
                    tag: "get-started-ref",
                    child: CommonViewUtils.buildOnboardingButton(
                      onClick: _verifyEmail,
                      text: "Continue",
                      color: _pinController.text.length == 6
                          ? ColorUtils.PrimaryColor
                          : ColorUtils.Grey500,
                      textColor: ColorUtils.WhiteColor,
                    ),
                  ),
                  const Spacer(),
                ],
              ),
            ),
          ),
          if (_isLoading) _buildLoadingDialog(),
        ],
      ),
    );
  }

  Widget _buildLoadingDialog() {
    return Center(
      child: Container(
        width: 271.w,
        height: 99.h,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16.r),
          boxShadow: const [
            BoxShadow(color: Color(0xFF00000099)),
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
}

// PinBottomSheetBase: Shared keypad logic with PIN passing
class PinBottomSheetBase extends StatefulWidget {
  final String title;
  final void Function(String pin)? onPinComplete;

  const PinBottomSheetBase({
    super.key,
    required this.title,
    this.onPinComplete,
  });

  @override
  State<PinBottomSheetBase> createState() => _PinBottomSheetBaseState();
}

class _PinBottomSheetBaseState extends State<PinBottomSheetBase> {
  final TextEditingController _pinController = TextEditingController();
  bool _showError = false;

  void _onKeyboardTap(String value) {
    if (_pinController.text.length < 4) {
      setState(() {
        _pinController.text += value;
        _showError = false;
      });
      if (_pinController.text.length == 4 && widget.onPinComplete != null) {
        widget.onPinComplete!(_pinController.text);
      }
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

  void clearPin({bool showError = false}) {
    setState(() {
      _pinController.clear();
      _showError = showError;
    });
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
                icon: Icon(
                  Icons.fingerprint,
                  color: ColorUtils.PrimaryColor,
                  size: 19.sp,
                ),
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
        12.verticalSpace,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.65,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        children: [
          Text(
            widget.title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: ColorUtils.Grey900,
            ),
          ),
          24.verticalSpace,
          Center(
            child: Pinput(
              controller: _pinController,
              length: 4,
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
          _buildKeypad(),
        ],
      ),
    );
  }
}

// EnterPinBottomSheet: For entering the transaction PIN
class EnterPinBottomSheet extends StatelessWidget {
  const EnterPinBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return PinBottomSheetBase(
      title: "Enter Transaction PIN",
      onPinComplete: (enteredPin) {
        Get.back();
        Get.bottomSheet(
          VerifyPinBottomSheet(originalPin: enteredPin),
          isScrollControlled: true,
        );
      },
    );
  }
}

// VerifyPinBottomSheet: For verifying the transaction PIN
class VerifyPinBottomSheet extends StatefulWidget {
  final String originalPin;

  const VerifyPinBottomSheet({super.key, required this.originalPin});

  @override
  State<VerifyPinBottomSheet> createState() => _VerifyPinBottomSheetState();
}

class _VerifyPinBottomSheetState extends State<VerifyPinBottomSheet> {
  final GlobalKey<_PinBottomSheetBaseState> _pinKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return PinBottomSheetBase(
      key: _pinKey,
      title: "Verify Transaction PIN",
      onPinComplete: (verifyPin) {
        if (verifyPin == widget.originalPin) {
          Get.back();
          Get.generalDialog(
            pageBuilder: (context, anim1, anim2) => SuccessDialog(
              onContinue: () {
                Get.back();
                Get.bottomSheet(
                  const FingerprintEnableBottomSheet(),
                  isScrollControlled: true,
                  enterBottomSheetDuration: const Duration(milliseconds: 300),
                  exitBottomSheetDuration: const Duration(milliseconds: 300),
                );
              },
            ),
            transitionBuilder: (context, anim1, anim2, child) {
              return ScaleTransition(
                scale: CurvedAnimation(
                  parent: anim1,
                  curve: Curves.easeInOut,
                ),
                child: child,
              );
            },
            transitionDuration: const Duration(milliseconds: 300),
          );
        } else {
          _pinKey.currentState?.clearPin(showError: true);
          Get.snackbar('Error', 'PIN does not match. Please try again.');
        }
      },
    );
  }
}

// SuccessDialog: Displays success message after PIN verification
class SuccessDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const SuccessDialog({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 32.h, horizontal: 16.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.check_circle,
              color: ColorUtils.Purple400,
              size: 64.sp,
            ),
            SizedBox(height: 32.h),
            Text(
              'Successful',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Your transaction PIN was created successfully',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeightUtils.LightRegular,
                color: ColorUtils.Grey400,
              ),
            ),
            SizedBox(height: 32.h),
            CommonViewUtils.buildOnboardingButton(
              onClick: onContinue,
              text: 'Continue',
              color: ColorUtils.PrimaryColor,
              textColor: ColorUtils.WhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}

// FingerprintEnableBottomSheet: Prompts for enabling fingerprint login
class FingerprintEnableBottomSheet extends StatelessWidget {
  const FingerprintEnableBottomSheet({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 24.h, 20.w, 54.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.fingerprint,
            size: 80.sp,
            color: ColorUtils.PrimaryColor,
          ),
          SizedBox(height: 24.h),
          Text(
            'Enable fingerprint login?',
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeightUtils.Regular,
              color: ColorUtils.Grey900,
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Use of fingerprint as a convenient and secure way of logging in to this Avenotrust App',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeightUtils.Light,
              color: ColorUtils.Grey400,
            ),
          ),
          SizedBox(height: 24.h),
          CommonViewUtils.buildOnboardingButton(
            onClick: () {
              Get.back();
              Get.snackbar('Fingerprint Enabled', 'Fingerprint login enabled.');
              // Add actual fingerprint enabling logic here (e.g., local_auth)
            },
            text: 'Yes, enable fingerprint login',
            color: ColorUtils.PrimaryColor,
            textColor: ColorUtils.WhiteColor,
          ),
          SizedBox(height: 16.h),
          CommonViewUtils.buildOnboardingButton(
            text: "Not now",
            color: Colors.transparent,
            textColor: ColorUtils.PrimaryColor,
            onClick: () {
              Get.to(() => ProfilePhotoScreen());
            },
          ),
        ],
      ),
    );
  }
}
