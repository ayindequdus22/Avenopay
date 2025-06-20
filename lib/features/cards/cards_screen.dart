import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/gestures.dart';

class CardsController extends GetxController {
  var isChecked = false.obs;
}

class ReusableListTile extends StatelessWidget {
  final IconData icon;
  final Widget title;
  final String subtitle;
  final Color iconColor;

  const ReusableListTile({
    Key? key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.iconColor = ColorUtils.Purple400,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 16.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: ColorUtils.WhiteColor,
      ),
      child: ListTile(
        leading: Container(
          width: 48.w,
          height: 48.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Icon(
            icon,
            size: 24.sp,
            color: iconColor,
          ),
        ),
        title: title,
        subtitle: Text(
          subtitle,
          style: TextStyle(
            color: ColorUtils.Grey400,
            fontSize: 14.sp,
            fontWeight: FontWeightUtils.LightRegular,
          ),
        ),
      ),
    );
  }
}

class CardsScreen extends StatelessWidget {
  final CardsController controller = Get.put(CardsController());

  CardsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildBackButton(),
                Text(
                  'Subscriptions',
                  style: TextStyle(
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.LightRegular,
                    color: ColorUtils.PrimaryColor,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            children: [
              Image.asset('assets/no_virtual_card.png'),
              48.verticalSpace,
              ReusableListTile(
                icon: Icons.electric_bolt,
                title: Text(
                  'Instant access to global markets',
                  style: TextStyle(
                    color: ColorUtils.Grey900,
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.Regular,
                  ),
                ),
                subtitle:
                    'Shop from any online store and manage subscriptions.',
              ),
              8.verticalSpace,
              ReusableListTile(
                icon: Icons.point_of_sale,
                title: Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text: 'Accepted by ',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                      TextSpan(
                        text: '10,000+ ',
                        style: TextStyle(
                          color: ColorUtils.PrimaryColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                      TextSpan(
                        text: 'merchants',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                    ],
                  ),
                ),
                subtitle:
                    'Platform like Wise, Stripe, Open AI, Paypal Mobbins, Facebook, Twitter and Google',
              ),
              24.verticalSpace,
              GetBuilder<CardsController>(
                builder: (controller) => CheckboxListTile(
                  value: controller.isChecked.value,
                  onChanged: (bool? value) {
                    controller.isChecked.value = value ?? false;
                  },
                  title: RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: 'By applying, you agree to Avenotrust\'s ',
                          style: TextStyle(
                            color: ColorUtils.Grey900,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                        ),
                        TextSpan(
                          text: 'Card Policy',
                          style: TextStyle(
                            color: ColorUtils.PrimaryColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              print('Navigate to Card Policy');
                            },
                        ),
                        TextSpan(
                          text: ' and ',
                          style: TextStyle(
                            color: ColorUtils.Grey900,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                        ),
                        TextSpan(
                          text: 'Terms of Use',
                          style: TextStyle(
                            color: ColorUtils.PrimaryColor,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                            decoration: TextDecoration.underline,
                          ),
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              // TODO: Navigate to Terms of Use page
                              print('Navigate to Terms of Use');
                            },
                        ),
                        TextSpan(
                          text: '.',
                          style: TextStyle(
                            color: ColorUtils.Grey900,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                        ),
                      ],
                    ),
                  ),
                  controlAffinity: ListTileControlAffinity.leading,
                  activeColor: ColorUtils.PrimaryColor,
                  checkColor: ColorUtils.WhiteColor,
                ),
              ),
              24.verticalSpace,
              CommonViewUtils.buildOnboardingButton(
                onClick: () {
                  if (controller.isChecked.value) {
                    Get.back();
                    Get.snackbar(
                      "Applying for virtual card....",
                      "Please have the necessary documents",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: const Color.fromARGB(120, 106, 0, 101),
                      colorText: ColorUtils.WhiteColor,
                    );
                  } else {
                    Get.snackbar(
                      "Terms not accepted",
                      "Please agree to the terms to proceed",
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red,
                      colorText: ColorUtils.WhiteColor,
                    );
                  }
                },
                text: "Apply for virtual card",
                color: ColorUtils.PrimaryColor,
                textColor: ColorUtils.WhiteColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBackButton() {
    return Row(
      children: [
        Icon(
          Icons.chevron_left_rounded,
          size: 24.sp,
          color: ColorUtils.PrimaryColor,
        ),
        8.horizontalSpace,
        Text(
          'Cards',
          style: TextStyle(
            fontSize: 24.sp,
            fontWeight: FontWeightUtils.Bold,
            color: ColorUtils.Grey900,
          ),
        ),
      ],
    );
  }
}
