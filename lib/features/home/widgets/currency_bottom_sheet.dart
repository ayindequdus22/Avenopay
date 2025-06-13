import 'package:avenopay/controllers/home_controller.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class CurrencyBottomSheet extends StatelessWidget {
  final HomeController controller = Get.find<HomeController>();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(
        top: 24.h,
        right: 20.w,
        bottom: 48.h,
        left: 20.w,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Select Currency',
            style: TextStyle(
              fontSize: 18.sp,
              fontWeight: FontWeightUtils.Regular,
              color: ColorUtils.Grey900,
            ),
          ),
          16.sbH,
          Obx(
            () => Column(
              children: controller.currencies.map((currency) {
                bool isSelected =
                    controller.selectedCurrency.value == currency['code'];
                return GestureDetector(
                  onTap: () {
                    controller.changeCurrency(currency['code']);
                    Get.back();
                  },
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.h),
                    child: Row(
                      children: [
                        // Flag Icon
                        Container(
                          width: 48.w,
                          height: 32.h,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4.r),
                            image: DecorationImage(
                              image: AssetImage(
                                currency['flag'],
                              ),
                            ),
                          ),
                        ),
                        16.sbW,
                        // Currency Name and Code
                        Expanded(
                          child: Text(
                            '${currency['name']}  (${currency['code']})',
                            style: TextStyle(
                              fontSize: 16.sp,
                              fontWeight: FontWeightUtils.LightRegular,
                              color: ColorUtils.Grey900,
                            ),
                          ),
                        ),
                        if (isSelected)
                          Icon(
                            Icons.check,
                            color: ColorUtils.PrimaryColor,
                            size: 24.sp,
                          ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
