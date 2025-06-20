import 'package:avenotrust/base/base_view.dart';
import 'package:avenotrust/common/view/bottom_sheet_view_utils.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';

class VerificationCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const VerificationCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(16.w),
        decoration: BoxDecoration(
          color: ColorUtils().CardBackgroundColor,
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Row(
          children: [
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: ColorUtils.WhiteColor,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Icon(
                icon,
                size: 24.sp,
                color: ColorUtils.PrimaryColor,
              ),
            ),
            16.horizontalSpace,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                      color: ColorUtils.Grey900,
                    ),
                  ),
                  4.verticalSpace,
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                      color: ColorUtils.Grey400,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CameraPreviewScreen extends StatefulWidget {
  const CameraPreviewScreen({super.key});

  @override
  _CameraPreviewScreenState createState() => _CameraPreviewScreenState();
}

class _CameraPreviewScreenState extends State<CameraPreviewScreen> {
  CameraController? _controller;
  Future<void>? _initializeControllerFuture;
  List<CameraDescription>? cameras;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      cameras = await availableCameras();

      if (cameras == null || cameras!.isEmpty) {
        Get.snackbar(
          '',
          '',
          titleText: Text(
            'No Cameras Available',
            style: TextStyle(
              fontSize: 13.sp,
              color: ColorUtils.Grey900,
              fontWeight: FontWeightUtils.LightBold,
            ),
          ),
          messageText: Text(
            'No cameras were found on this device.',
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
        return;
      }

      print("Available cameras: ${cameras!.length}");
      for (var camera in cameras!) {
        print(
            "Camera: ${camera.name}, Lens Direction: ${camera.lensDirection}");
      }

      CameraDescription? frontCamera;
      try {
        frontCamera = cameras!.firstWhere(
          (camera) => camera.lensDirection == CameraLensDirection.front,
          orElse: () => cameras![0],
        );
      } catch (e) {
        frontCamera = cameras![0];
      }

      _controller = CameraController(
        frontCamera,
        ResolutionPreset.high,
      );
      _initializeControllerFuture = _controller!.initialize();
      setState(() {});
    } catch (e) {
      Get.snackbar(
        '',
        '',
        titleText: Text(
          'Camera Error',
          style: TextStyle(
            fontSize: 13.sp,
            color: ColorUtils.Grey900,
            fontWeight: FontWeightUtils.LightBold,
          ),
        ),
        messageText: Text(
          'Failed to initialize camera: $e',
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
    }
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: FutureBuilder<void>(
        future: _initializeControllerFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.done) {
            if (_controller != null && _controller!.value.isInitialized) {
              return Stack(
                fit: StackFit.expand,
                children: [
                  Positioned.fill(
                    child: CameraPreview(_controller!),
                  ),
                  Positioned(
                    top: 20.h,
                    left: 20.w,
                    child: IconButton(
                      icon: Icon(
                        Icons.close,
                        color: ColorUtils.WhiteColor,
                        size: 30.sp,
                      ),
                      onPressed: () => Get.back(),
                    ),
                  ),
                  Positioned(
                    bottom: 40.h,
                    left: 0,
                    right: 0,
                    child: Center(
                      child: GestureDetector(
                        onTap: () async {
                          try {
                            await _controller!.takePicture();
                            Get.back();
                            Get.snackbar(
                              '',
                              '',
                              titleText: Text(
                                'Face Captured',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtils.Grey900,
                                  fontWeight: FontWeightUtils.LightBold,
                                ),
                              ),
                              messageText: Text(
                                'Face verification successful.',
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
                            Get.offAllNamed(RouteConstants.DASHBOARD);
                          } catch (e) {
                            Get.snackbar(
                              '',
                              '',
                              titleText: Text(
                                'Capture Failed',
                                style: TextStyle(
                                  fontSize: 13.sp,
                                  color: ColorUtils.Grey900,
                                  fontWeight: FontWeightUtils.LightBold,
                                ),
                              ),
                              messageText: Text(
                                'Failed to capture photo: $e',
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
                          }
                        },
                        child: Container(
                          width: 70.w,
                          height: 70.h,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: ColorUtils.PrimaryColor,
                            border: Border.all(
                                color: ColorUtils.WhiteColor, width: 4),
                          ),
                          child: Icon(
                            Icons.camera_alt,
                            color: ColorUtils.WhiteColor,
                            size: 30.sp,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            } else {
              return Center(
                child: Text(
                  'Camera not available',
                  style: TextStyle(color: ColorUtils.WhiteColor),
                ),
              );
            }
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: TextStyle(color: ColorUtils.WhiteColor),
              ),
            );
          } else {
            return Center(
              child: CircularProgressIndicator(color: ColorUtils.PrimaryColor),
            );
          }
        },
      ),
    );
  }
}

class OTPBottomSheetController extends GetxController {
  final TextEditingController otpController = TextEditingController();
  var showError = false.obs;
  var attemptsRemaining = 5.obs;
  var isAccountLocked = false.obs;

  void onKeyboardTap(String value) {
    if (isAccountLocked.value || otpController.text.length >= 6) return;

    otpController.text += value;
    showError.value = false;
  }

  void onBackspace() {
    if (isAccountLocked.value || otpController.text.isEmpty) return;

    otpController.text =
        otpController.text.substring(0, otpController.text.length - 1);
    showError.value = false;
  }

  void clearPin({bool showError = false}) {
    if (!isAccountLocked.value) {
      otpController.clear();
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
                'Your account is locked for 2 hours due to 5 failed attempts.',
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
    otpController.clear();
    attemptsRemaining.value = 5;
    isAccountLocked.value = false;
    showError.value = false;
  }

  String getErrorMessage() {
    if (isAccountLocked.value) {
      return "Your account is locked for 2 hours due to 5 failed attempts. Please try again later.";
    } else if (showError.value) {
      return "You have ${attemptsRemaining.value} more chance${attemptsRemaining.value != 1 ? 's' : ''} to enter correct OTP before your account is locked for 2 hours.";
    }
    return "";
  }
}

class OTPBottomSheetBase extends StatelessWidget {
  final String title;
  final void Function(String pin, Function({bool showError}) clearPinCallback)?
      onOTPComplete;
  final VoidCallback onReopenBottomSheet;

  const OTPBottomSheetBase({
    super.key,
    required this.title,
    this.onOTPComplete,
    required this.onReopenBottomSheet,
  });

  Widget _buildNumberButton({
    required OTPBottomSheetController controller,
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

  Widget _buildKeypad(OTPBottomSheetController controller) {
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
            Icon(Icons.lock, size: 16.sp, color: ColorUtils.PrimaryColor),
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
    final OTPBottomSheetController controller =
        Get.put(OTPBottomSheetController());

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeightUtils.Bold,
              color: ColorUtils.Grey900,
            ),
          ),
          Text(
            title,
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeightUtils.Bold,
              color: ColorUtils.Grey900,
            ),
          ),
          16.verticalSpace,
          Obx(() {
            return controller.showError.value ||
                    controller.isAccountLocked.value
                ? Column(
                    children: [
                      SizedBox(height: 16.h),
                      Container(
                        height: 50.h,
                        child: Text(
                          controller.getErrorMessage(),
                          style: TextStyle(
                            color: ColorUtils.Red500,
                            fontSize: 12.sp,
                            fontWeight: FontWeightUtils.Regular,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  )
                : SizedBox.shrink();
          }),
          16.verticalSpace,
          Obx(() => Center(
                child: Pinput(
                  controller: controller.otpController,
                  length: 6,
                  showCursor: true,
                  obscureText: false,
                  useNativeKeyboard: false,
                  enabled: !controller.isAccountLocked.value,
                  onCompleted: (pin) {
                    if (onOTPComplete != null) {
                      onOTPComplete!(pin, controller.clearPin);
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
          24.verticalSpace,
          Obx(() => controller.isAccountLocked.value
              ? SizedBox.shrink()
              : _buildKeypad(controller)),
        ],
      ),
    );
  }
}

class VerifyIdentityScreen extends StatelessWidget {
  const VerifyIdentityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, dynamic viewModel) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              32.verticalSpace,
              _buildBackButton(),
              24.verticalSpace,
              _buildTitle(),
              16.verticalSpace,
              _buildSubtitle(),
              32.verticalSpace,
              _buildVerificationOptions(context),
              Spacer(),
              48.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return GestureDetector(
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
    );
  }

  Widget _buildTitle() {
    return Text(
      'Verify your identity',
      style: TextStyle(
        fontSize: 28.sp,
        fontWeight: FontWeightUtils.Regular,
        color: ColorUtils.Grey900,
      ),
    );
  }

  Widget _buildSubtitle() {
    return Text(
      'This device is unknown. Please select a verification method to verify your identity',
      style: TextStyle(
        fontSize: 16.sp,
        fontWeight: FontWeightUtils.LightRegular,
        color: ColorUtils.Grey400,
      ),
    );
  }

  Widget _buildVerificationOptions(BuildContext context) {
    return Column(
      children: [
        VerificationCard(
          icon: Icons.center_focus_strong,
          title: 'Face Verification',
          subtitle: 'Please take a photograph to capture face',
          onTap: () {
            Get.to(() => CameraPreviewScreen());
          },
        ),
        16.verticalSpace,
        VerificationCard(
          icon: Icons.mail,
          title: 'Send an OTP to email address',
          subtitle: 'An OTP will be sent to your email address',
          onTap: () {
            BottomSheetViewUtils.CustomModalBottomSheet(
              context: context,
              showFullBottomSheet: true,
              enabledDrag: false,
              child: OTPBottomSheetBase(
                title: 'Enter OTP',
                onOTPComplete: (pin, clearPinCallback) {
                  if (pin == "123456") {
                    Get.find<OTPBottomSheetController>().resetAttempts();
                    Get.back();
                    Get.snackbar(
                      '',
                      '',
                      titleText: Text(
                        'Verification Successful',
                        style: TextStyle(
                          fontSize: 13.sp,
                          color: ColorUtils.Grey900,
                          fontWeight: FontWeightUtils.LightBold,
                        ),
                      ),
                      messageText: Text(
                        'OTP verified successfully.',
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
                  } else {
                    clearPinCallback(showError: true);
                  }
                },
                onReopenBottomSheet: () {
                  BottomSheetViewUtils.CustomModalBottomSheet(
                    context: context,
                    showFullBottomSheet: true,
                    enabledDrag: false,
                    child: OTPBottomSheetBase(
                      title: 'Enter OTP',
                      onReopenBottomSheet: () {},
                    ),
                  );
                },
              ),
            );
          },
        ),
      ],
    );
  }
}
