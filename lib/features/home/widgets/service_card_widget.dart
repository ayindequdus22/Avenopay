import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServiceCardWidget extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isHot;

  const ServiceCardWidget({
    Key? key,
    required this.icon,
    required this.label,
    this.isHot = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Card Container
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                color: ColorUtils.Purple50,
                borderRadius: BorderRadius.circular(8.r),
              ),
              child: Column(
                children: [
                  // "HOT" Label (if applicable)
                  if (isHot)
                    Container(
                      width: double.infinity, // Full width of the card
                      padding: EdgeInsets.symmetric(
                        vertical: 2.h,
                      ),
                      decoration: BoxDecoration(
                        color: ColorUtils.Red500,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(8.r),
                          topRight: Radius.circular(8.r),
                        ),
                      ),
                      child: Text(
                        'HOT',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 8.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  // Icon (adjust spacing based on HOT label)
                  Expanded(
                    child: Center(
                      child: Icon(
                        icon,
                        color: ColorUtils.Purple400,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        8.verticalSpace,
        Text(
          label,
          style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeightUtils.LightRegular,
            color: ColorUtils.Grey400,
          ),
        ),
      ],
    );
  }
}
