import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/finance/screens/loans/request_amount_screen.dart';
import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';

class FacialVerificationScreen extends StatefulWidget {
  const FacialVerificationScreen({super.key});

  @override
  State<FacialVerificationScreen> createState() =>
      _FacialVerificationScreenState();
}

class _FacialVerificationScreenState extends State<FacialVerificationScreen>
    with SingleTickerProviderStateMixin {
  late CameraController _controller;
  Future<void>? _initializeControllerFuture;
  bool _isPhotoTaken = false;
  late AnimationController _animationController;
  bool _isCameraReady = false;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    );
  }

  Future<void> _initializeCamera() async {
    try {
      final cameras = await availableCameras();
      if (cameras.isEmpty) throw Exception('No cameras available');
      _controller = CameraController(cameras[0], ResolutionPreset.medium);
      _initializeControllerFuture = _controller.initialize();
      await _initializeControllerFuture;
      if (mounted) {
        setState(() {
          _isCameraReady = true;
        });
      }
    } catch (e) {
      Get.snackbar('Camera Error', 'Failed to initialize camera: $e');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _animationController.dispose();
    super.dispose();
  }

  void _takePhoto() async {
    try {
      if (_isCameraReady) {
        _animationController
            .forward()
            .then((_) => _animationController.reverse());
        // final image = await _controller.takePicture();
        setState(() {
          _isPhotoTaken = true;
        });
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to take photo: $e');
    }
  }

  void _showFaceVerifiedDialog() {
    Get.generalDialog(
      pageBuilder: (context, anim1, anim2) {
        return const FaceVerifiedDialog();
      },
      barrierDismissible: false,
      transitionDuration: const Duration(milliseconds: 300),
      transitionBuilder: (context, anim1, anim2, child) {
        return FadeTransition(
          opacity: anim1,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.9, end: 1.0).animate(
              CurvedAnimation(parent: anim1, curve: Curves.easeOut),
            ),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final cameraPreviewHeight = screenHeight * 0.8; // 80% of screen height
    final whiteSpaceHeight = screenHeight * 0.2; // 20% of screen height

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: Padding(
          padding: EdgeInsets.only(top: 16.h),
          child: IconButton(
            icon: Icon(
              Icons.arrow_back_ios_rounded,
              color: ColorUtils.Grey400,
              size: 24.sp,
            ),
            onPressed: () => Get.back(),
          ),
        ),
        title: Padding(
          padding: EdgeInsets.only(top: 16.h),
          child: Text(
            'Facial Verification',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeightUtils.Bold,
              color: ColorUtils.Grey900,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(top: 16.h, right: 20.w),
            child: TextButton(
              onPressed: _isPhotoTaken ? _showFaceVerifiedDialog : null,
              child: Text(
                'Done',
                style: TextStyle(
                  color: _isPhotoTaken
                      ? ColorUtils.PrimaryColor
                      : ColorUtils.Grey400,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Camera Preview with constrained height
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: cameraPreviewHeight,
              child: _initializeControllerFuture == null
                  ? const Center(child: CircularProgressIndicator())
                  : FutureBuilder<void>(
                      future: _initializeControllerFuture,
                      builder: (context, snapshot) {
                        if (snapshot.connectionState == ConnectionState.done) {
                          if (snapshot.hasError) {
                            return Center(
                                child: Text('Error: ${snapshot.error}'));
                          }
                          return CameraPreview(_controller);
                        } else {
                          return const Center(
                              child: CircularProgressIndicator());
                        }
                      },
                    ),
            ),
            // White space at the bottom
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              height: whiteSpaceHeight,
              child: Container(
                color: Colors.white,
              ),
            ),
            // Capture icon on the midway line
            if (_isCameraReady)
              Positioned(
                left: 0,
                right: 0,
                top: cameraPreviewHeight - 92.h, // Center on boundary
                child: Container(
                  width: 92.w,
                  height: 92.h,
                  padding: EdgeInsets.all(10.r),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: ColorUtils.Purple50,
                  ),
                  child: Center(
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 1.0, end: 0.95).animate(
                        CurvedAnimation(
                          parent: _animationController,
                          curve: Curves.easeInOut,
                        ),
                      ),
                      child: FloatingActionButton.large(
                        shape: const CircleBorder(),
                        onPressed: _takePhoto,
                        backgroundColor: ColorUtils.PrimaryColor,
                        child: Icon(
                          Icons.center_focus_strong,
                          color: ColorUtils.WhiteColor,
                          size: 40.sp,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class FaceVerifiedDialog extends StatelessWidget {
  const FaceVerifiedDialog({super.key});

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
              'Face verified',
              style: TextStyle(
                fontSize: 20.sp,
                fontWeight: FontWeightUtils.Regular,
                color: ColorUtils.Grey900,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Your face has been verified successfully.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16.sp,
                fontWeight: FontWeightUtils.LightRegular,
                color: ColorUtils.Grey400,
              ),
            ),
            SizedBox(height: 32.h),
            CommonViewUtils.buildOnboardingButton(
              onClick: () => Get.to(() => RequestAmountScreen()),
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
