import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/controllers/savings_controller.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:intl/intl.dart';

class SaveMoneyScreen extends StatefulWidget {
  SaveMoneyScreen({super.key});

  @override
  State<SaveMoneyScreen> createState() => _SaveMoneyScreenState();
}

class _SaveMoneyScreenState extends State<SaveMoneyScreen> {
  final SavingsController controller = Get.put(SavingsController());
  final TextEditingController _amountController = TextEditingController();
  final NumberFormat numberFormat = NumberFormat("#,##0.##", "en_US");

  Widget buildInputSection({
    required String label,
    required Widget inputWidget,
  }) {
    return Container(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontSize: 16.sp,
              fontWeight: FontWeightUtils.LightRegular,
            ),
          ),
          8.verticalSpace,
          inputWidget,
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    _amountController.addListener(() {
      String rawText = _amountController.text.replaceAll(RegExp(r'[^\d.]'), '');
      if (rawText.isEmpty) {
        controller.updateAmount('');
        return;
      }

      var parts = rawText.split('.');
      String integerPart = parts[0];
      String decimalPart = parts.length > 1 ? parts[1] : '';

      if (integerPart.isNotEmpty) {
        double? parsedInteger = double.tryParse(integerPart);
        if (parsedInteger != null) {
          String formattedInteger =
              NumberFormat("#,##0", "en_US").format(parsedInteger);

          String formattedText = formattedInteger;
          if (decimalPart.isNotEmpty || rawText.endsWith('.')) {
            formattedText += '.';
            if (decimalPart.isNotEmpty) {
              decimalPart = decimalPart.length > 2
                  ? decimalPart.substring(0, 2)
                  : decimalPart;
              formattedText += decimalPart;
            }
          }

          int cursorPosition = _amountController.selection.baseOffset;
          int oldLength = _amountController.text.length;
          int newLength = formattedText.length;

          int newCursorPosition = cursorPosition + (newLength - oldLength);
          if (newCursorPosition < 0) newCursorPosition = 0;
          if (newCursorPosition > newLength) newCursorPosition = newLength;

          if (_amountController.text != formattedText) {
            _amountController.value = TextEditingValue(
              text: formattedText,
              selection: TextSelection.collapsed(offset: newCursorPosition),
            );
          }

          String cleanValue = rawText.replaceAll(',', '');
          controller.updateAmount(cleanValue);
        }
      }
    });
  }

  @override
  void dispose() {
    _amountController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,
      backgroundColor: ColorUtils.WhiteColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: MediaQuery.of(context).size.height - kToolbarHeight,
              ),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    32.verticalSpace,
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () => Get.back(),
                          child: Icon(
                            Icons.keyboard_arrow_left_rounded,
                            size: 24.sp,
                            color: ColorUtils.PrimaryColor,
                          ),
                        ),
                        80.horizontalSpace,
                        Center(
                          child: Text(
                            'Save Money',
                            style: TextStyle(
                              fontSize: 24.sp,
                              fontWeight: FontWeightUtils.Bold,
                              color: ColorUtils.Grey900,
                            ),
                          ),
                        ),
                      ],
                    ),
                    32.verticalSpace,
                    buildInputSection(
                      label: 'Transfer From',
                      inputWidget: Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorUtils.Grey50),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        width: double.infinity,
                        child: Row(
                          children: [
                            Image.asset('assets/ngn.png'),
                            4.horizontalSpace,
                            Text(
                              'NGN',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                                color: ColorUtils.Grey400,
                              ),
                            ),
                            SizedBox(
                              height: 32.h,
                              child: VerticalDivider(
                                color: ColorUtils.Grey50,
                              ),
                            ),
                            16.horizontalSpace,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Naira account',
                                  style: TextStyle(
                                    fontSize: 14.sp,
                                    fontWeight: FontWeightUtils.LightRegular,
                                    color: ColorUtils.Grey400,
                                  ),
                                ),
                                4.verticalSpace,
                                Obx(() => Text(
                                      '₦${controller.getFormattedBalance()}',
                                      style: TextStyle(
                                        fontSize: 16.sp,
                                        fontWeight:
                                            FontWeightUtils.LightRegular,
                                        color: ColorUtils.Grey900,
                                      ),
                                    )),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    32.verticalSpace,
                    buildInputSection(
                      label: 'Enter Amount',
                      inputWidget: Container(
                        padding: EdgeInsets.all(16.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: ColorUtils.Grey50),
                          borderRadius: BorderRadius.circular(8.r),
                        ),
                        width: double.infinity,
                        child: Row(
                          children: [
                            Image.asset('assets/ngn.png'),
                            4.horizontalSpace,
                            Text(
                              'NGN',
                              style: TextStyle(
                                fontSize: 16.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                                color: ColorUtils.Grey400,
                              ),
                            ),
                            SizedBox(
                              height: 32.h,
                              child: VerticalDivider(
                                color: ColorUtils.Grey50,
                              ),
                            ),
                            16.horizontalSpace,
                            Expanded(
                              child: TextField(
                                controller: _amountController,
                                decoration: InputDecoration(
                                  contentPadding:
                                      EdgeInsets.symmetric(vertical: 5.h),
                                  hintText: '0.00',
                                  prefixText: '₦',
                                  prefixStyle: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtils.Grey900,
                                    fontWeight: FontWeightUtils.Regular,
                                  ),
                                  border: InputBorder.none,
                                  filled: false,
                                  focusedBorder: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  hintStyle: TextStyle(
                                    fontSize: 16.sp,
                                    color: ColorUtils.Grey900,
                                    fontWeight: FontWeightUtils.LightRegular,
                                  ),
                                ),
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeightUtils.Regular,
                                  color: ColorUtils.Grey900,
                                ),
                                keyboardType: TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    32.verticalSpace,
                    buildInputSection(
                      label: 'Saved to:',
                      inputWidget: Obx(
                        () => DropdownButtonFormField<String>(
                          value: controller.selectedPocket.value,
                          decoration: InputDecoration(
                            filled: false,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide:
                                  const BorderSide(color: ColorUtils.Grey400),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide:
                                  const BorderSide(color: ColorUtils.Grey50),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8.r),
                              borderSide:
                                  const BorderSide(color: ColorUtils.Grey50),
                            ),
                          ),
                          icon: Icon(
                            Icons.keyboard_arrow_down_rounded,
                            color: ColorUtils.Grey400,
                            size: 24.sp,
                          ),
                          items: controller.pockets
                              .map((pocket) => pocket['name'] as String)
                              .toSet()
                              .map((String value) {
                            return DropdownMenuItem<String>(
                              value: value,
                              child: Text(
                                value,
                                style: TextStyle(
                                  color: ColorUtils.Grey900,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeightUtils.LightRegular,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (value) {
                            if (value != null)
                              controller.updateSelectedPocket(value);
                          },
                        ),
                      ),
                    ),
                    40.verticalSpace,
                    CommonViewUtils.buildOnboardingButton(
                      text: 'Continue',
                      color: controller.enteredAmount.value.isNotEmpty
                          ? ColorUtils.PrimaryColor
                          : ColorUtils.Grey500,
                      textColor: ColorUtils.WhiteColor,
                      onClick: () {
                        if (controller.enteredAmount.value.isNotEmpty) {
                          double enteredAmount =
                              double.tryParse(controller.enteredAmount.value) ??
                                  0.0;
                          if (enteredAmount <= 0) {
                            Get.snackbar(
                                'Error', 'Amount must be greater than zero.',
                                backgroundColor: ColorUtils.Purple400,
                                colorText: ColorUtils.WhiteColor);
                            return;
                          }
                          if (enteredAmount >
                              controller.availableBalance.value) {
                            Get.snackbar('Error',
                                'Insufficient balance. Available: ₦${controller.getFormattedBalance()}',
                                backgroundColor: ColorUtils.Purple400,
                                colorText: ColorUtils.WhiteColor);
                            return;
                          }
                          Get.bottomSheet(
                            EnterPinBottomSheet(),
                            isScrollControlled: true,
                          );
                        } else {
                          Get.snackbar('Error', 'Please enter an amount.',
                              backgroundColor: ColorUtils.Purple400,
                              colorText: ColorUtils.WhiteColor);
                        }
                      },
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class EnterPinBottomSheet extends StatelessWidget {
  const EnterPinBottomSheet({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final SavingsController controller = Get.put(SavingsController());

    return PinBottomSheetBase(
      title: "Enter Transaction PIN",
      onPinComplete: (enteredPin, clearPinCallback) {
        if (controller.validatePin(enteredPin)) {
          controller.saveAmount();
          Get.back();
          Get.generalDialog(
            pageBuilder: (context, anim1, anim2) => SuccessDialog(
              onContinue: () {
                Get.back();
                Get.bottomSheet(
                  FingerprintEnableBottomSheet(),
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
          clearPinCallback(showError: true);
        }
      },
      onReopenBottomSheet: () => Get.bottomSheet(
        EnterPinBottomSheet(),
        isScrollControlled: true,
      ),
    );
  }
}

class PinBottomSheetBase extends StatefulWidget {
  final String title;
  final void Function(String pin, Function({bool showError}) clearPinCallback)?
      onPinComplete;
  final VoidCallback onReopenBottomSheet;

  const PinBottomSheetBase({
    super.key,
    required this.title,
    required this.onPinComplete,
    required this.onReopenBottomSheet,
  });

  @override
  State<PinBottomSheetBase> createState() => _PinBottomSheetBaseState();
}

class _PinBottomSheetBaseState extends State<PinBottomSheetBase> {
  final TextEditingController _pinController = TextEditingController();
  final SavingsController controller = Get.put(SavingsController());

  bool _showError = false;

  void _onKeyboardTap(String value) {
    if (_pinController.text.length < 4) {
      setState(() {
        _pinController.text += value;
        _showError = false;
      });
      if (_pinController.text.length == 4) {
        widget.onPinComplete!(_pinController.text, clearPin);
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
        height: 50.h,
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
                onTap: () {
                  _pinController.text = '1234';
                  if (_pinController.text.length == 4) {
                    widget.onPinComplete!(_pinController.text, clearPin);
                  }
                },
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
        8.verticalSpace,
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: MediaQuery.of(context).size.height * 0.65,
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 24.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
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
          Obx(
            () => Center(
              child: Pinput(
                controller: _pinController,
                length: 4,
                showCursor: true,
                obscureText: !controller.showPassword.value,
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
          ),
          16.verticalSpace,
          Obx(
            () => Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () => (),
                  child: Text(
                    'Forgot Pin',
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
            ),
          ),
          24.verticalSpace,
          InkWell(
            onTap: () {
              Get.back();
              Get.dialog(
                FingerprintDialog(
                  onContinue: () {
                    Get.back();
                    widget.onReopenBottomSheet();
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
                color: ColorUtils().BackgroundColor,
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
          _buildKeypad(),
        ],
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

class SuccessDialog extends StatelessWidget {
  final VoidCallback onContinue;
  final SavingsController controller = Get.put(SavingsController());

  SuccessDialog({super.key, required this.onContinue});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.r),
      ),
      backgroundColor: Colors.white,
      insetPadding: EdgeInsets.symmetric(
        horizontal: 16.w,
        vertical: 0,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 32.h,
          horizontal: 16.w,
        ),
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
              'You just Saved ₦${controller.enteredAmount.value}',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'You just saved ₦${controller.enteredAmount.value} toward your "${controller.selectedPocket.value}" goal.',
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
              text: 'Done',
              color: ColorUtils.PrimaryColor,
              textColor: ColorUtils.WhiteColor,
            ),
          ],
        ),
      ),
    );
  }
}

class FingerprintEnableBottomSheet extends StatelessWidget {
  final SavingsController controller = Get.put(SavingsController());

  FingerprintEnableBottomSheet({super.key});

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
              Get.back();
            },
          ),
        ],
      ),
    );
  }
}
