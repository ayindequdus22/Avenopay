import 'package:avenotrust/controllers/savings_controller.dart';
import 'package:avenotrust/features/finance/screens/savings/create_pocket_screen.dart';
import 'package:avenotrust/features/finance/screens/savings/pocket_details_screen.dart';
import 'package:avenotrust/features/finance/screens/savings/pocket_settings_screen.dart';
import 'package:avenotrust/gen/fonts.gen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class SavingsScreen extends StatelessWidget {
  SavingsScreen({super.key});

  final SavingsController controller = Get.put(SavingsController());

  Widget buildPocketItem({
    required String name,
    required double percentage,
    required String amountSaved,
    required String targetAmount,
    required String deadline,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
        decoration: BoxDecoration(
          border: Border(
              bottom:
                  BorderSide(color: ColorUtils().BackgroundColor, width: 4.w)),
          color: ColorUtils.WhiteColor,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                SizedBox(
                  width: 64.w,
                  height: 64.h,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 64.w,
                        height: 64.h,
                        child: CircularProgressIndicator(
                          value: percentage / 100,
                          backgroundColor: ColorUtils.Grey50,
                          color: color,
                          strokeWidth: 15.w,
                        ),
                      ),
                      Text(
                        '${(percentage).toStringAsFixed(0)}%',
                        style: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeightUtils.Regular,
                          color: color,
                        ),
                      ),
                    ],
                  ),
                ),
                24.horizontalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: TextStyle(
                        color: ColorUtils.Grey900,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular,
                      ),
                    ),
                    4.verticalSpace,
                    RichText(
                      text: TextSpan(
                        text: '$amountSaved ',
                        children: [
                          TextSpan(
                            text: 'of $targetAmount',
                            style: TextStyle(
                              color: ColorUtils.Grey400,
                              fontWeight: FontWeightUtils.LightRegular,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                        style: TextStyle(
                          fontSize: 16.sp,
                          color: color,
                          fontWeight: FontWeightUtils.Regular,
                          fontFamily: FontFamily.sfprodisplay,
                        ),
                      ),
                    ),
                    16.verticalSpace,
                    Text(
                      'Deadline: $deadline',
                      style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 12.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            Icon(
              Icons.chevron_right,
              color: ColorUtils.Grey400,
              size: 24.sp,
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils.WhiteColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                      'Savings',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => Get.to(() => PocketSettingsScreen()),
                  child: Icon(
                    Icons.settings,
                    color: ColorUtils.Grey400,
                    size: 24.sp,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: Obx(() => ListView(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            children: [
              16.verticalSpace,
              Container(
                padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 24.h),
                width: double.infinity,
                decoration: BoxDecoration(
                  border: Border.all(color: ColorUtils.Grey50),
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        3.verticalSpace,
                        Text(
                          'Total Savings',
                          style: TextStyle(
                            color: ColorUtils.Grey400,
                            fontWeight: FontWeightUtils.LightRegular,
                            fontSize: 14.sp,
                          ),
                        ),
                        4.verticalSpace,
                        Text(
                          '₦1,000,000.00',
                          style: TextStyle(
                            color: ColorUtils.Grey900,
                            fontWeight: FontWeightUtils.Bold,
                            fontSize: 28.sp,
                          ),
                        ),
                      ],
                    ),
                    Image.asset(
                      'assets/savemoney.png',
                      width: 64.w,
                      height: 64.h,
                    ),
                  ],
                ),
              ),
              32.verticalSpace,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Pockets (${controller.pockets.length})',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 18.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  8.verticalSpace,
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 4.h),
                    decoration: BoxDecoration(
                      color: ColorUtils().BackgroundColor,
                    ),
                    child: ListView.builder(
                      shrinkWrap: true,
                      physics: const ClampingScrollPhysics(),
                      itemCount: controller.pockets.length,
                      itemBuilder: (context, index) {
                        final pocket = controller.pockets[index];
                        return buildPocketItem(
                          name: pocket['name'],
                          percentage: pocket['percentage'],
                          amountSaved: pocket['amountSaved'],
                          targetAmount: pocket['targetAmount'],
                          deadline: pocket['deadline'],
                          color: pocket['color'],
                          onTap: () => Get.to(() => PocketDetailsScreen(
                                title: pocket['name'],
                                percentage: pocket['percentage'],
                                amountSaved: pocket['amountSaved'],
                                targetAmount: pocket['targetAmount'],
                                deadline: pocket['deadline'],
                                color: pocket['color'],
                                reminder: 'Weekly',
                              )),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ],
          )),
      floatingActionButton: InkWell(
        onTap: () => Get.to(() => CreatePocketScreen()),
        child: Container(
          width: 100.w,
          height: 100.h,
          decoration: BoxDecoration(
            color: ColorUtils.Purple400,
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.add,
            size: 42.sp,
            color: ColorUtils.WhiteColor,
          ),
        ),
      ),
    );
  }
}
