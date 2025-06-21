import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/controllers/loans_controller.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class RequestAmountScreen extends StatefulWidget {
  const RequestAmountScreen({super.key});

  @override
  State<RequestAmountScreen> createState() => _RequestAmountScreenState();
}

class _RequestAmountScreenState extends State<RequestAmountScreen> {
  @override
  Widget build(BuildContext context) {
    final LoansController controller = Get.put(LoansController());

    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.keyboard_arrow_left_rounded,
                        size: 24.sp,
                        color: ColorUtils.PrimaryColor,
                      ),
                    ),
                    8.horizontalSpace,
                    Text(
                      'Request Amount',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.history,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                    16.horizontalSpace,
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.settings,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: 16.h,
          horizontal: 20.w,
        ),
        child: Column(
          children: [
            Text(
              "How much do you want to borrow and for how long? ",
              style: TextStyle(
                color: ColorUtils.Grey900,
                fontSize: 16.sp,
                fontWeight: FontWeightUtils.LightRegular,
              ),
            ),
            25.verticalSpace,
            Obx(() => _buildCustomSlider(
                  label: 'Amount',
                  value: controller.amount.value,
                  min: 0,
                  max: 200000,
                  onChanged: (value) => controller.amount.value = value,
                  displayValue:
                      '₦${controller.amount.value.toStringAsFixed(0)}',
                )),
            48.verticalSpace,
            Obx(() => _buildCustomSlider(
                  label: 'Duration',
                  value: controller.duration.value,
                  min: 0,
                  max: 12,
                  onChanged: (value) => controller.duration.value = value,
                  displayValue:
                      '${controller.duration.value.toStringAsFixed(0)} months',
                )),
            48.verticalSpace,
            Container(
              padding: EdgeInsets.symmetric(
                vertical: 16.h,
                horizontal: 16.w,
              ),
              decoration: BoxDecoration(
                color: ColorUtils.Blue50,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Amount',
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      Text(
                        '₦${controller.amount.value.toStringAsFixed(0)}',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                    ],
                  ),
                  8.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Duration',
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      Text(
                        '',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                    ],
                  ),
                  8.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Interest',
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      Text(
                        '',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                    ],
                  ),
                  8.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total Due',
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      Text(
                        '',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            24.verticalSpace,
            Row(
              children: [
                Obx(
                  () => Checkbox(
                    value: controller.isChecked.value,
                    onChanged: (value) =>
                        controller.isChecked.value = value ?? false,
                    checkColor: ColorUtils.WhiteColor,
                    activeColor: ColorUtils.Purple400,
                  ),
                ),
                16.horizontalSpace,
                Text(
                  "I acknowledge my responsibility to repay this loan on time and in full.",
                  style: TextStyle(
                    color: ColorUtils.Grey400,
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                )
              ],
            ),
            16.verticalSpace,
            CommonViewUtils.buildOnboardingButton(
              text: 'Apply',
              color: ColorUtils.PrimaryColor,
              textColor: ColorUtils.WhiteColor,
              onClick: () {},
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomSlider({
    required String label,
    required double value,
    required double min,
    required double max,
    required Function(double) onChanged,
    required String displayValue,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: TextStyle(fontSize: 16.sp, color: Colors.black)),
        SizedBox(height: 8.h),
        LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            final bubbleWidth = 80.w;
            final thumbPosition = (value - min) / (max - min) * width;
            final adjustedPosition =
                thumbPosition.clamp(bubbleWidth / 2, width - bubbleWidth / 2);

            return Stack(
              alignment: Alignment.center,
              children: [
                Slider(
                  value: value,
                  min: min,
                  max: max,
                  onChanged: onChanged,
                  activeColor: Colors.purple,
                  inactiveColor: Colors.grey[300],
                ),
                Positioned(
                  top: -30.h,
                  left: adjustedPosition - bubbleWidth / 2,
                  child: Container(
                    width: bubbleWidth,
                    height: 25.h,
                    decoration: BoxDecoration(
                      color: Colors.purple,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        displayValue,
                        style: TextStyle(color: Colors.white, fontSize: 12.sp),
                      ),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('$min ${label == 'Amount' ? '₦' : 'month'}',
                style: TextStyle(fontSize: 12.sp)),
            Text('$max ${label == 'Amount' ? '₦' : 'months'}',
                style: TextStyle(fontSize: 12.sp)),
          ],
        ),
      ],
    );
  }
}
