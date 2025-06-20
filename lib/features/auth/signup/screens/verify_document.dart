import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/auth/signup/screens/scan_document.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class VerifyDocumentScreen extends StatefulWidget {
  const VerifyDocumentScreen({super.key});

  @override
  State<VerifyDocumentScreen> createState() => _VerifyDocumentScreenState();
}

class _VerifyDocumentScreenState extends State<VerifyDocumentScreen> {
  String selectedOption = 'bvn';

  final List<Map<String, String>> documentOptions = [
    {'label': 'Permanent Voters Card', 'value': 'pvc'},
    {'label': 'Driver\'s License', 'value': 'license'},
    {'label': 'International Passport', 'value': 'passport'},
    {'label': 'BVN', 'value': 'bvn'},
    {'label': 'NIN Slip', 'value': 'nin'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.WhiteColor,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: ListView(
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
              "Choose your verification document",
              style: TextStyle(
                fontWeight: FontWeightUtils.Regular,
                fontSize: 28.sp,
                color: ColorUtils.Grey900,
              ),
            ),
            Text(
              "Select your preferred verification document.",
              style: TextStyle(
                fontSize: 16.sp,
                color: ColorUtils.Grey400,
                fontWeight: FontWeightUtils.LightRegular,
              ),
            ),
            32.verticalSpace,
            ...documentOptions.map((doc) {
              return Padding(
                padding: EdgeInsets.only(bottom: 16.h),
                child: _buildRadioTile(
                  label: doc['label']!,
                  value: doc['value']!,
                ),
              );
            }).toList(),
            32.verticalSpace,
            Hero(
              tag: 'scan-document',
              child: CommonViewUtils.buildOnboardingButton(
                  color: selectedOption.isNotEmpty
                      ? ColorUtils.Purple700
                      : ColorUtils.Grey500,
                  textColor: ColorUtils.WhiteColor,
                  text: 'Scan document',
                  onClick: () {
                    if (selectedOption.isNotEmpty) {
                      // Get.snackbar(
                      //     'Info', 'Scanning ${selectedOption.toUpperCase()}');
                      Get.to(() => ScanDocumentScreen());
                    } else {
                      Get.snackbar('Oops', 'Please select a document first.');
                    }
                  }),
            ),
            Spacer(),
          ],
        ),
      ),
    );
  }

  Widget _buildRadioTile({required String label, required String value}) {
    return InkWell(
      onTap: () {
        setState(() {
          selectedOption = value;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
            color: ColorUtils.Grey50,
            width: 1.w,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                label,
                style: TextStyle(
                  color: ColorUtils.Grey400,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
            ),
            Icon(
              selectedOption == value
                  ? Icons.radio_button_checked
                  : Icons.radio_button_off,
              color: ColorUtils.Grey400,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }
}
