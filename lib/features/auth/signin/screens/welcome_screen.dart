import 'package:avenotrust/common/view/bottom_sheet_view_utils.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/auth/signin/screens/forgot_password_screen.dart';
import 'package:avenotrust/features/auth/signin/screens/verify_identity_screen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class PasswordBottomSheetController extends GetxController {
  final TextEditingController passwordController = TextEditingController();
  var showError = false.obs;
  var attemptsRemaining = 5.obs;
  var isAccountLocked = false.obs;
  var showPassword = false.obs;

  void onKeyboardTap(String value) {
    if (isAccountLocked.value || passwordController.text.length >= 6) return;
    passwordController.text += value;
  }

  void onBackspace() {
    if (isAccountLocked.value || passwordController.text.isEmpty) return;

    passwordController.text = passwordController.text
        .substring(0, passwordController.text.length - 1);
    showError.value = false;
  }

  void clearPin({bool showError = false}) {
    if (!isAccountLocked.value) {
      passwordController.clear();
      this.showError.value = false;
      if (showError) {
        attemptsRemaining.value--;
        this.showError.value = true;
        if (attemptsRemaining.value <= 0) {
          isAccountLocked.value = true;
          Future.delayed(Duration(milliseconds: 500), () {
            Get.back();
            Get.snackbar(
              '',
              '',
              titleText: Text(
                'Account Locked',
                style: TextStyle(
                  fontSize: 13.sp,
                  color: ColorUtils.Grey900,
                  fontWeight: FontWeightUtils.LightBold,
                ),
              ),
              messageText: Text(
                "Your account is locked for 2 hours due to 5 failed attempts.",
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
          });
        }
      } else {
        this.showError.value = false;
      }
    }
  }

  void resetAttempts() {
    passwordController.clear();
    attemptsRemaining.value = 5;
    isAccountLocked.value = false;
    showError.value = false;
    showPassword.value = false;
  }

  String getErrorMessage() {
    if (isAccountLocked.value) {
      return "Your account is locked for 2 hours due to 5 failed attempts. Please try again later.";
    }
    if (showError.value) {
      return "You have ${attemptsRemaining.value} more chance${attemptsRemaining.value != 1 ? 's' : ''} to enter correct password before your account is locked for 2 hours.";
    }
    return "";
  }
}

class WelcomeBackScreen extends StatefulWidget {
  const WelcomeBackScreen({super.key});

  @override
  State<WelcomeBackScreen> createState() => _WelcomeBackScreenState();
}

class _WelcomeBackScreenState extends State<WelcomeBackScreen> {
  final PasswordBottomSheetController controller =
      Get.put(PasswordBottomSheetController());

  void _showFingerprintDialog() {
    Get.dialog(
      FingerprintDialog(
        onContinue: () {
          Get.back();
          _showPasswordBottomSheet();
        },
      ),
      barrierDismissible: true,
    );
  }

  void _showPasswordBottomSheet() {
    BottomSheetViewUtils.CustomModalBottomSheet(
      context: context,
      showFullBottomSheet: true,
      enabledDrag: false,
      child: PasswordBottomSheetBase(
        title: 'Enter your password',
        onPasswordComplete: (pin, clearPinCallback) {
          if (pin == "123456") {
            controller.resetAttempts();
            // Get.offAllNamed(RouteConstants.DASHBOARD);
            Get.to(() => VerifyIdentityScreen());
          } else {
            clearPinCallback(showError: true);
          }
        },
        onReopenBottomSheet: _showPasswordBottomSheet,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              32.verticalSpace,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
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
                  InkWell(
                    onTap: () {
                      Get.snackbar(
                        '',
                        '',
                        titleText: Text(
                          'Switch Account',
                          style: TextStyle(
                            fontSize: 13.sp,
                            color: ColorUtils.Grey900,
                            fontWeight: FontWeightUtils.LightBold,
                          ),
                        ),
                        messageText: Text(
                          "Switching account is not implemented yet.",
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
                    child: Text(
                      'Switch Account',
                      style: TextStyle(
                        color: ColorUtils.PrimaryColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular,
                      ),
                    ),
                  ),
                ],
              ),
              8.verticalSpace,
              Text(
                "Welcome back",
                style: TextStyle(
                  fontSize: 28.sp,
                  fontWeight: FontWeightUtils.Bold,
                  color: ColorUtils.Grey900,
                ),
              ),
              4.verticalSpace,
              RichText(
                text: TextSpan(
                  text:
                      "Enter your password to access your account. Do not share with anybody. ",
                  children: [
                    TextSpan(
                      text: "Learn more.",
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Get.snackbar(
                            '',
                            '',
                            titleText: Text(
                              'Learn More',
                              style: TextStyle(
                                fontSize: 13.sp,
                                color: ColorUtils.Grey900,
                                fontWeight: FontWeightUtils.LightBold,
                              ),
                            ),
                            messageText: Text(
                              "Learn more functionality is not implemented yet.",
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
                      style: TextStyle(
                        color: ColorUtils.BlueColor,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ],
                  style: TextStyle(
                    fontSize: 16.sp,
                    color: ColorUtils.Grey400,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                ),
              ),
              48.verticalSpace,
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: ColorUtils().CardBackgroundColor,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 32.sp,
                      backgroundColor: ColorUtils.Grey400,
                    ),
                    16.horizontalSpace,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "JOHN DUMELU OZOUDJE",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                        Text(
                          "814****564",
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                            color: ColorUtils.Grey400,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Spacer(),
              CommonViewUtils.buildOnboardingButton(
                onClick: _showPasswordBottomSheet,
                text: 'Login with Password',
                color: ColorUtils.PrimaryColor,
                textColor: ColorUtils.WhiteColor,
              ),
              16.verticalSpace,
              CommonViewUtils.buildOnboardingButton(
                text: "Click to login with Fingerprint",
                color: Colors.transparent,
                textColor: ColorUtils.PrimaryColor,
                onClick: () => _showFingerprintDialog(),
              ),
              48.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}

class FingerprintDialog extends StatelessWidget {
  final VoidCallback onContinue;

  const FingerprintDialog({super.key, required this.onContinue});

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
              Icons.fingerprint,
              size: 100.sp,
              color: ColorUtils.PrimaryColor,
            ),
            SizedBox(height: 32.h),
            Text(
              'Scan your fingerprint',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Use fingerprint to login',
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
              text: 'Use Password Instead',
              color: ColorUtils.PrimaryColor,
              textColor: ColorUtils.WhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}

class PasswordBottomSheetBase extends StatelessWidget {
  final String title;
  final void Function(String pin, Function({bool showError}) clearPinCallback)?
      onPasswordComplete;
  final VoidCallback onReopenBottomSheet;

  const PasswordBottomSheetBase({
    super.key,
    required this.title,
    this.onPasswordComplete,
    required this.onReopenBottomSheet,
  });

  Widget _buildNumberButton({
    required PasswordBottomSheetController controller,
    String? text,
    Icon? icon,
    VoidCallback? onTap,
    Color? textColor,
    double? textSize,
    FontWeight? textWeight,
  }) {
    return GestureDetector(
      onTap: (onTap ?? () => controller.onKeyboardTap(text!)),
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

  Widget _buildKeypad(PasswordBottomSheetController controller) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
                child: _buildNumberButton(controller: controller, text: '1')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '2')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '3')),
          ],
        ),
        Row(
          children: [
            Expanded(
                child: _buildNumberButton(controller: controller, text: '4')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '5')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '6')),
          ],
        ),
        Row(
          children: [
            Expanded(
                child: _buildNumberButton(controller: controller, text: '7')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '8')),
            Expanded(
                child: _buildNumberButton(controller: controller, text: '9')),
          ],
        ),
        Row(
          children: [
            Expanded(
              child: _buildNumberButton(
                controller: controller,
                icon: Icon(
                  Icons.fingerprint,
                  color: ColorUtils.PrimaryColor,
                  size: 19.sp,
                ),
                onTap: () => Get.back(),
              ),
            ),
            Expanded(
                child: _buildNumberButton(
                    controller: controller, text: '0', textSize: 24.sp)),
            Expanded(
              child: _buildNumberButton(
                controller: controller,
                icon: Icon(
                  Icons.backspace_outlined,
                  color: ColorUtils.Grey400,
                  size: 19.sp,
                ),
                onTap: controller.onBackspace,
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
    final PasswordBottomSheetController controller =
        Get.find<PasswordBottomSheetController>();

    return Container(
      // height: controller.showError.value ? 0.81.sh : 0.77.sh,
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
        vertical: 10.h,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.bold,
              color: ColorUtils.Grey900,
            ),
          ),
          Obx(() {
            return controller.showError.value ||
                    controller.isAccountLocked.value
                ? Column(
                    children: [
                      16.verticalSpace,
                      Text(
                        controller.getErrorMessage(),
                        style: TextStyle(
                          color: ColorUtils.Red500,
                          fontSize: 12.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  )
                : SizedBox.shrink();
          }),
          16.verticalSpace,
          Obx(() => Center(
                child: Pinput(
                  controller: controller.passwordController,
                  length: 6,
                  showCursor: true,
                  obscureText: !controller.showPassword.value,
                  useNativeKeyboard: false,
                  enabled: !controller.isAccountLocked.value,
                  onCompleted: (pin) {
                    if (onPasswordComplete != null) {
                      onPasswordComplete!(pin, controller.clearPin);
                    }
                  },
                  defaultPinTheme: PinTheme(
                    width: 48.w,
                    height: 48.w,
                    textStyle: TextStyle(fontSize: 20.sp),
                    decoration: BoxDecoration(
                      color: controller.showError.value ||
                              controller.isAccountLocked.value
                          ? ColorUtils.Red50
                          : ColorUtils.Purple50,
                      borderRadius: BorderRadius.circular(8.r),
                      border: null,
                    ),
                  ),
                ),
              )),
          16.verticalSpace,
          Obx(() => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
                      Get.to(() => ForgotPasswordScreen());
                    },
                    child: Text(
                      'Forgot Password',
                      style: TextStyle(
                        fontSize: 16.sp,
                        color: ColorUtils.PrimaryColor,
                        fontWeight: FontWeightUtils.Regular,
                      ),
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      controller.showPassword.value =
                          !controller.showPassword.value;
                    },
                    child: Icon(
                      controller.showPassword.value
                          ? Icons.visibility
                          : Icons.visibility_off,
                      color: ColorUtils.Grey400,
                      size: 24.sp,
                    ),
                  ),
                ],
              )),
          24.verticalSpace,
          InkWell(
            onTap: () {
              Get.dialog(
                FingerprintDialog(
                  onContinue: () {
                    Get.back();
                    onReopenBottomSheet();
                  },
                ),
                barrierDismissible: true,
              );
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(
                horizontal: 16.w,
                vertical: 12.h,
              ),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: ColorUtils().CardBackgroundColor,
                borderRadius: BorderRadius.circular(16.r),
                border: Border.all(
                  color: ColorUtils.Grey50,
                ),
              ),
              child: Text(
                'Or Use Fingerprint',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
            ),
          ),
          24.verticalSpace,
          Obx(() => controller.isAccountLocked.value
              ? SizedBox.shrink()
              : _buildKeypad(controller)),
        ],
      ),
    );
  }
}
