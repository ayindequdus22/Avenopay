import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class PocketSettingsScreen extends StatefulWidget {
  const PocketSettingsScreen({super.key});

  @override
  State<PocketSettingsScreen> createState() => _PocketSettingsScreenState();
}

class _PocketSettingsScreenState extends State<PocketSettingsScreen> {
  bool _allowAIReminders = true;
  bool _safelock = false;

  Widget buildSettingsContainer({
    required String label,
    required bool switchValue,
    required ValueChanged<bool> onSwitchChanged,
  }) {
    return Container(
      padding: EdgeInsets.all(16.w),
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: ColorUtils.Grey50),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: ColorUtils.Grey400,
              fontSize: 16.sp,
              fontWeight: FontWeightUtils.Regular,
            ),
          ),
          Switch(
            value: switchValue,
            onChanged: onSwitchChanged,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.WhiteColor,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              32.verticalSpace,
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
              8.verticalSpace,
              Text(
                'Pocket Settings',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 28.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
              24.verticalSpace,
              buildSettingsContainer(
                label: 'Allow AI Reminders',
                switchValue: _allowAIReminders,
                onSwitchChanged: (value) {
                  setState(() {
                    _allowAIReminders = value;
                  });
                },
              ),
              24.verticalSpace,
              buildSettingsContainer(
                label: 'Safelock',
                switchValue: _safelock,
                onSwitchChanged: (value) {
                  setState(() {
                    _safelock = value;
                  });
                },
              ),
              16.verticalSpace,
              Container(
                padding: EdgeInsets.all(16.w),
                decoration: BoxDecoration(
                  color: ColorUtils.Blue50,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.info,
                      size: 24.sp,
                      color: ColorUtils.Grey400,
                    ),
                    12.horizontalSpace,
                    Flexible(
                      child: Text(
                        'Turn on Safelock to restrict withdrawals until your target is met. This helps you avoid spending your savings on the wrong things.',
                        style: TextStyle(
                          color: ColorUtils.Grey500,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
