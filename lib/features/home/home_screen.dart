import 'package:avenotrust/controllers/home_controller.dart';
import 'package:avenotrust/features/home/screens/transaction_history_screen.dart';
import 'package:avenotrust/features/home/widgets/currency_bottom_sheet.dart';
import 'package:avenotrust/features/home/widgets/service_card_widget.dart';
import 'package:avenotrust/features/home/widgets/transaction_widget.dart';
import 'package:avenotrust/features/home/widgets/verify_bottom_sheet.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  final List<Map<String, dynamic>> bank_services = [
    {'icon': Icons.business_center, 'label': 'To Aveno'},
    {'icon': Icons.account_balance_sharp, 'label': 'To bank'},
    {'icon': Icons.exit_to_app_rounded, 'label': 'Withdraw'},
    {'icon': Icons.group, 'label': 'Invite'},
  ];

  final List<Map<String, dynamic>> services = [
    {'icon': Icons.phone_android, 'label': 'Airtime', 'hot': true},
    {'icon': Icons.signal_cellular_alt, 'label': 'Data', 'hot': true},
    {'icon': Icons.bolt, 'label': 'Electricity'},
    {'icon': Icons.live_tv_rounded, 'label': 'TV'},
    {'icon': Icons.diamond_rounded, 'label': 'Rewards'},
    {'icon': Icons.fiber_pin_rounded, 'label': 'Exams PIN'},
    {'icon': Icons.sports_soccer_rounded, 'label': 'Betting'},
    {'icon': Icons.widgets_rounded, 'label': 'More'},
  ];

  final HomeController homeController = Get.put(HomeController());

  @override
  Widget build(BuildContext context) {
    bool isAccountVerified = false;

    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            color: ColorUtils.WhiteColor,
            padding: EdgeInsets.symmetric(
              horizontal: 21.5.w,
              vertical: 8.h,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundImage: AssetImage('assets/profile.png'),
                    ),
                    8.horizontalSpace,
                    Text(
                      'Hi John',
                      style: TextStyle(
                        fontSize: 20.sp,
                        fontWeight: FontWeightUtils.Regular,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Icon(
                      Icons.headset_mic,
                      color: ColorUtils.Grey400,
                      size: 24.sp,
                    ),
                    16.horizontalSpace,
                    Icon(
                      Icons.qr_code_scanner_outlined,
                      color: ColorUtils.Grey400,
                      size: 24.sp,
                    ),
                    16.horizontalSpace,
                    Icon(
                      Icons.notifications,
                      color: ColorUtils.Grey400,
                      size: 24.sp,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: 16.0.w,
              vertical: 16.0.h,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 8.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorUtils.Purple900,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Obx(
                                () => Text(
                                  '${homeController.selectedCurrency.value} Balance',
                                  style: TextStyle(
                                    color: ColorUtils.Grey50,
                                    fontSize: 16.sp,
                                    fontWeight: FontWeightUtils.LightRegular,
                                  ),
                                ),
                              ),
                              4.horizontalSpace,
                              GestureDetector(
                                onTap: () {
                                  homeController.toggleBalanceVisibility();
                                },
                                child: Obx(
                                  () => Icon(
                                    homeController.isBalanceVisible.value
                                        ? Icons.visibility_off_outlined
                                        : Icons.visibility_outlined,
                                    color: ColorUtils.Grey50,
                                    size: 16.sp,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              Get.bottomSheet(
                                CurrencyBottomSheet(),
                                backgroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(16.r),
                                  ),
                                ),
                              );
                            },
                            child: Obx(
                              () => Row(
                                children: [
                                  Image.asset(
                                    homeController.selectedCurrency.value ==
                                            'NGN'
                                        ? 'assets/ngn.png'
                                        : 'assets/usa.png',
                                  ),
                                  4.horizontalSpace,
                                  Text(
                                    homeController.selectedCurrency.value,
                                    style: TextStyle(
                                      color: ColorUtils.Grey50,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeightUtils.Regular,
                                    ),
                                  ),
                                  Icon(
                                    Icons.arrow_drop_down,
                                    size: 16.sp,
                                    color: ColorUtils.WhiteColor,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      4.verticalSpace,
                      Obx(
                        () => Text(
                          homeController.isBalanceVisible.value
                              ? (homeController.selectedCurrency.value == 'NGN'
                                  ? '₦1,000,000.00'
                                  : '\$1,632.00')
                              : '****',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 28.sp,
                            fontWeight: FontWeightUtils.Regular,
                          ),
                        ),
                      ),
                      4.verticalSpace,
                      Obx(
                        () => RichText(
                          text: TextSpan(
                            text: "Cashback: ",
                            children: [
                              TextSpan(
                                text: homeController.selectedCurrency.value ==
                                        'NGN'
                                    ? "₦100.12"
                                    : "--",
                                recognizer: TapGestureRecognizer()
                                  ..onTap = null,
                                style: TextStyle(
                                  color: Color(0xFF4ED17E),
                                  fontSize: 12.sp,
                                  fontWeight: FontWeightUtils.Regular,
                                ),
                              ),
                            ],
                            style: TextStyle(
                              color: ColorUtils.Grey400,
                              fontSize: 12.sp,
                              fontWeight: FontWeightUtils.LightRegular,
                            ),
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Text(
                                'Account details',
                                style: TextStyle(
                                  color: ColorUtils.Grey50,
                                  fontSize: 14.sp,
                                  fontWeight: FontWeightUtils.LightRegular,
                                ),
                              ),
                              4.horizontalSpace,
                              Icon(
                                Icons.keyboard_arrow_right,
                                size: 16.sp,
                                color: ColorUtils.Grey50,
                              ),
                            ],
                          ),
                          GestureDetector(
                            onTap: () {
                              if (isAccountVerified == false) {
                                Get.bottomSheet(
                                  VerifyBottomSheet(),
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.vertical(
                                      top: Radius.circular(16.r),
                                    ),
                                  ),
                                );
                              }

                              if (isAccountVerified == true) {
                                Get.snackbar(
                                  'Success',
                                  'Account is verified. Funding process started.',
                                  snackPosition: SnackPosition.BOTTOM,
                                  backgroundColor: ColorUtils.PrimaryColor,
                                  colorText: ColorUtils.WhiteColor,
                                );
                              }
                            },
                            child: Container(
                              padding: EdgeInsets.all(4.w),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: ColorUtils.WhiteColor,
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.add_circle_outline_rounded,
                                    size: 16.sp,
                                    color: ColorUtils.PrimaryColor,
                                  ),
                                  4.horizontalSpace,
                                  Text(
                                    'Fund account',
                                    style: TextStyle(
                                      color: ColorUtils.PrimaryColor,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeightUtils.LightRegular,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                GridView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    // childAspectRatio: 1.2,
                  ),
                  itemCount: bank_services.length,
                  itemBuilder: (context, index) {
                    var bankService = bank_services[index];
                    return Column(
                      children: [
                        Stack(
                          children: [
                            Container(
                              width: 48.w,
                              height: 48.h,
                              padding: EdgeInsets.symmetric(
                                horizontal: 12.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                color: ColorUtils.WhiteColor,
                                shape: BoxShape.rectangle,
                                borderRadius: BorderRadius.circular(8.r),
                              ),
                              child: Icon(
                                bankService['icon'],
                                color: ColorUtils.Purple400,
                                size: 24.sp,
                              ),
                            ),
                          ],
                        ),
                        8.verticalSpace,
                        Text(
                          bankService['label'],
                          style: TextStyle(
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                            color: ColorUtils.Grey400,
                          ),
                        ),
                      ],
                    );
                  },
                ),
                24.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: GridView.builder(
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      // childAspectRatio: 1.2,
                      // mainAxisSpacing: 24.h,
                    ),
                    itemCount: services.length,
                    itemBuilder: (context, index) {
                      var service = services[index];
                      return ServiceCardWidget(
                        icon: service['icon'],
                        label: service['label'],
                        isHot: service['hot'] == true,
                      );
                    },
                  ),
                ),
                24.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(
                    vertical: 16.h,
                    horizontal: 16.w,
                  ),
                  decoration: BoxDecoration(
                    color: ColorUtils.Blue50,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Row(
                    children: [
                      Image.asset(
                        'assets/Prize.png',
                        width: 48.w,
                        height: 48.h,
                      ),
                      16.horizontalSpace,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Win up to ₦100,000',
                              style: TextStyle(
                                fontWeight: FontWeightUtils.Regular,
                                fontSize: 16.sp,
                                color: ColorUtils.Grey900,
                              ),
                            ),
                            4.verticalSpace,
                            Text(
                              'Save up to ₦1m and get up to 100k interest',
                              style: TextStyle(
                                fontSize: 12.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                                color: ColorUtils.Grey400,
                              ),
                            ),
                          ],
                        ),
                      ),
                      32.horizontalSpace,
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 8.h,
                          ),
                          decoration: BoxDecoration(
                            color: ColorUtils.PrimaryColor,
                            borderRadius: BorderRadius.circular(24.r),
                          ),
                          child: Text(
                            'Start',
                            style: TextStyle(
                              color: ColorUtils.WhiteColor,
                              fontSize: 16.sp,
                              fontWeight: FontWeightUtils.Regular,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Transactions',
                          style: TextStyle(
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            Get.to(() => TransactionHistoryScreen());
                          },
                          child: Row(
                            children: [
                              Text(
                                'See all',
                                style: TextStyle(
                                  color: ColorUtils.Grey900,
                                  fontSize: 16.sp,
                                  fontWeight: FontWeightUtils.Regular,
                                ),
                              ),
                              4.horizontalSpace,
                              Icon(
                                Icons.keyboard_arrow_right,
                                color: ColorUtils.PrimaryColor,
                                size: 24.sp,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    8.verticalSpace,
                    TransactionWidget(
                      transactions:
                          homeController.transactions.take(3).toList(),
                    ),
                  ],
                ),
                8.verticalSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
