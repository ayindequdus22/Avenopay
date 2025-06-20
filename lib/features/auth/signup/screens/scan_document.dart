import 'dart:async';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:camera/camera.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ScanDocumentScreen extends StatefulWidget {
  const ScanDocumentScreen({Key? key}) : super(key: key);

  @override
  State<ScanDocumentScreen> createState() => _ScanDocumentScreenState();
}

class _ScanDocumentScreenState extends State<ScanDocumentScreen>
    with SingleTickerProviderStateMixin {
  CameraController? _cameraController;
  late AnimationController _animationController;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _setupAnimation();
  }

  Future<void> _initializeCamera() async {
    final cameras = await availableCameras();
    final backCamera = cameras.firstWhere(
        (camera) => camera.lensDirection == CameraLensDirection.back);
    _cameraController = CameraController(backCamera, ResolutionPreset.high);
    await _cameraController!.initialize();
    if (mounted) setState(() {});
  }

  void _setupAnimation() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: false);

    _animation =
        Tween<double>(begin: 0, end: 200.h - 2.h).animate(_animationController);
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 📸 Camera Preview
          if (_cameraController != null &&
              _cameraController!.value.isInitialized)
            CameraPreview(_cameraController!)
          else
            Container(
              color: Colors.black,
              child: const Center(
                child: CupertinoActivityIndicator(),
              ),
            ),

          // 🧭 Top AppBar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24.r),
                  bottomRight: Radius.circular(24.r),
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Icon(Icons.arrow_back_ios, size: 20.sp),
                    ),
                    Text(
                      'Done',
                      style: TextStyle(
                        color: Color(0xFF5A189A), // Purple700
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔲 Scanner Frame + Red Laser
          Align(
            alignment: Alignment.center,
            child: SizedBox(
              width: 280.w,
              height: 200.h,
              child: Stack(
                children: [
                  // Frame
                  CustomPaint(
                    size: Size(280.w, 200.h),
                    painter: FramePainter(),
                  ),
                  // Animated Red Laser
                  AnimatedBuilder(
                    animation: _animationController,
                    builder: (_, __) => Positioned(
                      top: _animation.value,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 2.h,
                        color: Colors.redAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 📄 Instruction Text
          Positioned(
            bottom: 160.h,
            left: 0,
            right: 0,
            child: Center(
              child: Text(
                "Move the ID card within the frame",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 14.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ),
          ),

          // 🔘 Capture Button
          Positioned(
            bottom: 40.h,
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () async {
                  // Show a loading indicator or capture logic here
                  Get.snackbar("Scan", "Scanning document...");

                  // Simulate successful upload (you can replace with actual upload logic)
                  await Future.delayed(const Duration(seconds: 2));

                  // Show success dialog
                  showUploadSuccessDialog(context);
                },
                child: Container(
                  height: 72.w,
                  width: 72.w,
                  decoration: BoxDecoration(
                    color: Color(0xFF5A189A), // Purple700
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.document_scanner,
                    size: 28.sp,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showUploadSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
        backgroundColor: Colors.white,
        child: Padding(
          padding: EdgeInsets.symmetric(
            vertical: 32.h,
            horizontal: 16.w,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                height: 100.w,
                width: 100.w,
                decoration: BoxDecoration(
                    color: ColorUtils.PrimaryColor, // Green
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        offset: Offset(-28, 0),
                        color: ColorUtils.Purple50,
                      )
                    ]),
                child: Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 32.sp,
                ),
              ),
              32.verticalSpace,
              Text(
                "Scan Complete",
                style: TextStyle(
                  fontSize: 20.sp,
                  fontWeight: FontWeightUtils.Regular,
                  color: ColorUtils.Grey900,
                ),
                textAlign: TextAlign.center,
              ),
              8.verticalSpace,
              Text(
                "Your document has been uploaded successfully. Next, capture face for your profile.",
                style: TextStyle(
                  fontSize: 16.sp,
                  color: ColorUtils.Grey400,
                  fontWeight: FontWeightUtils.LightRegular,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 20.h),
              CommonViewUtils.buildOnboardingButton(
                text: "Take a selfie",
                color: ColorUtils.PrimaryColor,
                textColor: ColorUtils.WhiteColor,
                onClick: () {},
              ),
              CommonViewUtils.buildOnboardingButton(
                text: "Go to home",
                color: ColorUtils.WhiteColor,
                textColor: ColorUtils.PrimaryColor,
                onClick: () {},
              ),
              // // 🔘 Continue Button
              // SizedBox(
              //   width: double.infinity,
              //   child: ElevatedButton(
              //     style: ElevatedButton.styleFrom(
              //       backgroundColor: const Color(0xFF5A189A),
              //       shape: RoundedRectangleBorder(
              //         borderRadius: BorderRadius.circular(12.r),
              //       ),
              //       padding: EdgeInsets.symmetric(vertical: 12.h),
              //     ),
              //     onPressed: () => Navigator.pop(context),
              //     child: Text(
              //       "Continue",
              //       style: TextStyle(
              //         fontSize: 16.sp,
              //         fontWeight: FontWeight.w500,
              //         color: Colors.white,
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

// 🧩 Frame Painter for scanner corners
class FramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    double cornerLength = 20;

    // Top-left corner
    canvas.drawLine(Offset(0, 0), Offset(cornerLength, 0), paint);
    canvas.drawLine(Offset(0, 0), Offset(0, cornerLength), paint);

    // Top-right
    canvas.drawLine(
        Offset(size.width, 0), Offset(size.width - cornerLength, 0), paint);
    canvas.drawLine(
        Offset(size.width, 0), Offset(size.width, cornerLength), paint);

    // Bottom-left
    canvas.drawLine(
        Offset(0, size.height), Offset(cornerLength, size.height), paint);
    canvas.drawLine(
        Offset(0, size.height), Offset(0, size.height - cornerLength), paint);

    // Bottom-right
    canvas.drawLine(Offset(size.width, size.height),
        Offset(size.width - cornerLength, size.height), paint);
    canvas.drawLine(Offset(size.width, size.height),
        Offset(size.width, size.height - cornerLength), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
