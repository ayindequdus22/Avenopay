import 'package:avenotrust/features/home/widgets/service_card_widget.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ServicesScreen extends StatelessWidget {
  const ServicesScreen({Key? key}) : super(key: key);

  final List<Map<String, dynamic>> recentlyUsedServices = const [
    {'icon': Icons.phone_android, 'label': 'Airtime', 'hot': true},
    {'icon': Icons.signal_cellular_alt, 'label': 'Data', 'hot': true},
    {'icon': Icons.bolt, 'label': 'Electricity', 'hot': false},
    {'icon': Icons.live_tv_rounded, 'label': 'TV', 'hot': false},
  ];

  final List<Map<String, dynamic>> toPayBillsServices = const [
    {'icon': Icons.phone_android, 'label': 'Airtime', 'hot': true},
    {'icon': Icons.signal_cellular_alt, 'label': 'Data', 'hot': true},
    {'icon': Icons.bolt, 'label': 'Electricity', 'hot': false},
    {'icon': Icons.live_tv_rounded, 'label': 'TV', 'hot': false},
    {'icon': Icons.flight_takeoff_rounded, 'label': 'Travels', 'hot': false},
    {'icon': Icons.fiber_pin_rounded, 'label': 'Exams PIN', 'hot': false},
    {'icon': Icons.sports_soccer_rounded, 'label': 'Betting', 'hot': false},
  ];

  final List<Map<String, dynamic>> businessServices = const [
    {'icon': Icons.savings, 'label': 'Savings', 'hot': false},
    {'icon': Icons.real_estate_agent, 'label': 'Loan', 'hot': false},
    {'icon': Icons.branding_watermark, 'label': 'NIN/BVN', 'hot': true},
    {'icon': Icons.redeem, 'label': 'Giftcards', 'hot': false},
    {'icon': Icons.five_g_outlined, 'label': 'Data Card', 'hot': false},
    {'icon': Icons.fiber_pin_rounded, 'label': 'Exams PIN', 'hot': false},
    {'icon': Icons.credit_card, 'label': 'Cards', 'hot': false},
    {'icon': Icons.sms, 'label': 'Bulk SMS', 'hot': true},
    {'icon': Icons.diamond_rounded, 'label': 'Rewards', 'hot': false},
    {'icon': Icons.group, 'label': 'Invite', 'hot': false},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            color: ColorUtils.WhiteColor,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Icon(
                  Icons.chevron_left_rounded,
                  size: 24.sp,
                  color: ColorUtils.PrimaryColor,
                ),
                8.horizontalSpace,
                Text(
                  'Services',
                  style: TextStyle(
                    fontSize: 24.sp,
                    fontWeight: FontWeightUtils.Bold,
                    color: ColorUtils.Grey900,
                  ),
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
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 16.w),
                        child: Text(
                          'Recently Used',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeightUtils.Bold,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: recentlyUsedServices.length,
                        itemBuilder: (context, index) {
                          var service = recentlyUsedServices[index];
                          return ServiceCardWidget(
                            icon: service['icon'],
                            label: service['label'],
                            isHot: service['hot'],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 16.w),
                        child: Text(
                          'To Pay Bills',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeightUtils.Bold,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: toPayBillsServices.length,
                        itemBuilder: (context, index) {
                          var service = toPayBillsServices[index];
                          return ServiceCardWidget(
                            icon: service['icon'],
                            label: service['label'],
                            isHot: service['hot'],
                          );
                        },
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                Container(
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(left: 16.w),
                        child: Text(
                          'Business',
                          style: TextStyle(
                            fontSize: 18.sp,
                            fontWeight: FontWeightUtils.Bold,
                            color: ColorUtils.Grey900,
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 8,
                        ),
                        itemCount: businessServices.length,
                        itemBuilder: (context, index) {
                          var service = businessServices[index];
                          return ServiceCardWidget(
                            icon: service['icon'],
                            label: service['label'],
                            isHot: service['hot'],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
