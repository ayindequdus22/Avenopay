import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransactionWidget extends StatelessWidget {
  final List<Map<String, dynamic>> transactions;

  const TransactionWidget({
    super.key,
    required this.transactions,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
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
                  4.sbW,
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
        8.sbH,
        transactions.isEmpty
            ? Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  vertical: 51.h,
                  horizontal: 108.w,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                alignment: Alignment.center,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 12.w,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(24.r),
                        color: ColorUtils.Purple50,
                      ),
                      child: Icon(
                        Icons.wallet_rounded,
                        color: ColorUtils.Grey900,
                        size: 24.sp,
                      ),
                    ),
                    8.sbH,
                    Text(
                      'No transactions yet',
                      style: TextStyle(
                        color: ColorUtils.Grey900,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.LightRegular,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              )
            : Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.r),
                ),
                child: ListView.builder(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount: transactions.length > 3 ? 3 : transactions.length,
                  itemBuilder: (context, index) {
                    var transaction = transactions[index];
                    return Padding(
                      padding: EdgeInsets.symmetric(
                        vertical: 12.h,
                        horizontal: 16.w,
                      ),
                      child: Row(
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
                                  color: ColorUtils.Purple50,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  transaction['type'] == 'credit'
                                      ? Icons.arrow_downward_rounded
                                      : Icons.arrow_upward_rounded,
                                  color: ColorUtils.Purple400,
                                  size: 24.sp,
                                ),
                              ),
                              Positioned(
                                bottom: 0.h,
                                right: 0.w,
                                child: Container(
                                  width: 16.w,
                                  height: 16.h,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: ColorUtils.Purple50,
                                    border: Border.all(
                                      color: ColorUtils.WhiteColor,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.person_rounded,
                                    size: 12.sp,
                                    color: ColorUtils.Purple400,
                                  ),
                                ),
                              )
                            ],
                          ),
                          16.sbW,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  transaction['title'],
                                  style: TextStyle(
                                    fontSize: 16.sp,
                                    fontWeight: FontWeightUtils.Regular,
                                    color: ColorUtils.Grey900,
                                  ),
                                ),
                                4.sbH,
                                Text(
                                  transaction['date'],
                                  style: TextStyle(
                                    fontSize: 12.sp,
                                    fontWeight: FontWeightUtils.LightRegular,
                                    color: ColorUtils.Grey400,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                transaction['amount'],
                                style: TextStyle(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeightUtils.Regular,
                                  color: ColorUtils.Grey900,
                                ),
                              ),
                              4.sbH,
                              Text(
                                transaction['status'],
                                style: TextStyle(
                                  fontSize: 12.sp,
                                  fontWeight: FontWeightUtils.LightRegular,
                                  color: ColorUtils.Green700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
      ],
    );
  }
}
