import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CreatePocketScreen extends StatefulWidget {
  const CreatePocketScreen({super.key});

  @override
  State<CreatePocketScreen> createState() => _CreatePocketScreenState();
}

class _CreatePocketScreenState extends State<CreatePocketScreen> {
  final TextEditingController _goalController = TextEditingController();
  final TextEditingController _targetAmountController = TextEditingController();
  final TextEditingController _deadlineController = TextEditingController();
  String _selectedReminderOption = 'Weekly';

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

  Widget buildTextField({
    required TextEditingController controller,
    required String hintText,
    Widget? suffixIcon,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      readOnly: readOnly,
      onTap: onTap,
      decoration: InputDecoration(
        filled: false,
        hintText: hintText,
        hintStyle: TextStyle(
          color: ColorUtils.Grey400,
          fontSize: 14.sp,
          fontWeight: FontWeightUtils.LightRegular,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: ColorUtils.Grey50),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: ColorUtils.Grey50),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8.r),
          borderSide: const BorderSide(color: ColorUtils.Grey50),
        ),
        suffixIcon: suffixIcon,
      ),
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _deadlineController.text = DateFormat('MM/dd/yyyy').format(picked);
      });
    }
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
                'Create a Pocket',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 28.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
              4.verticalSpace,
              Text(
                'Save with intention. Create a pocket for anything you\'re working towards.',
                style: TextStyle(
                  color: ColorUtils.Grey400,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.LightRegular,
                ),
              ),
              32.verticalSpace,
              buildInputSection(
                label: 'Goal',
                inputWidget: buildTextField(
                  controller: _goalController,
                  hintText: 'What you\'re saving for?',
                ),
              ),
              16.verticalSpace,
              buildInputSection(
                label: 'Target Amount',
                inputWidget: buildTextField(
                  controller: _targetAmountController,
                  hintText: 'How much do you want to save?',
                ),
              ),
              16.verticalSpace,
              buildInputSection(
                label: 'Deadline',
                inputWidget: buildTextField(
                  controller: _deadlineController,
                  hintText: 'mm/dd/yyyy',
                  readOnly: true,
                  onTap: () => _selectDate(context),
                  suffixIcon: Icon(
                    Icons.calendar_today,
                    color: ColorUtils.Grey400,
                    size: 24.sp,
                  ),
                ),
              ),
              16.verticalSpace,
              buildInputSection(
                label: 'Set reminder',
                inputWidget: DropdownButtonFormField<String>(
                  value: _selectedReminderOption,
                  decoration: InputDecoration(
                    filled: false,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: ColorUtils.Grey400),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: ColorUtils.Grey50),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8.r),
                      borderSide: const BorderSide(color: ColorUtils.Grey50),
                    ),
                  ),
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: ColorUtils.Grey400,
                    size: 24.sp,
                  ),
                  items: ['Weekly', 'Monthly', 'Yearly'].map((String value) {
                    return DropdownMenuItem<String>(
                      value: value,
                      child: Text(
                        value,
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedReminderOption = value!;
                    });
                  },
                ),
              ),
              32.verticalSpace,
              CommonViewUtils.buildOnboardingButton(
                text: 'Create Pocket',
                color: ColorUtils.PrimaryColor,
                textColor: ColorUtils.WhiteColor,
                onClick: () {},
              ),
            ],
          ),
        ),
      ),
    );
  }
}
