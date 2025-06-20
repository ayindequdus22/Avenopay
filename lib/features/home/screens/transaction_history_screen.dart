import 'package:avenotrust/controllers/home_controller.dart';
import 'package:avenotrust/features/home/screens/download_statement_screen.dart';
import 'package:avenotrust/features/home/screens/statistics_screen.dart';
import 'package:avenotrust/features/home/widgets/transaction_widget.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class TransactionHistoryScreen extends StatefulWidget {
  final HomeController homeController = Get.find<HomeController>();

  @override
  _TransactionHistoryScreenState createState() =>
      _TransactionHistoryScreenState();
}

class _TransactionHistoryScreenState extends State<TransactionHistoryScreen> {
  String _selectedFilter = 'ALL';

  Map<String, List<Map<String, dynamic>>> _groupTransactionsByDate(
      List<Map<String, dynamic>> transactions) {
    Map<String, List<Map<String, dynamic>>> grouped = {};
    for (var transaction in transactions) {
      String dateKey;
      if (transaction['date'].contains('Mar 12th')) {
        dateKey = 'Today';
      } else if (transaction['date'].contains('Mar 11th')) {
        dateKey = 'Yesterday';
      } else {
        dateKey = 'Last Week';
      }
      grouped.putIfAbsent(dateKey, () => []).add(transaction);
    }
    return grouped;
  }

  List<Map<String, dynamic>> _filterTransactions(
      List<Map<String, dynamic>> transactions) {
    if (_selectedFilter == 'ALL') return transactions;
    return transactions
        .where((transaction) => transaction['status'] == _selectedFilter)
        .toList();
  }

  void _showBottomSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: EdgeInsets.symmetric(
          horizontal: 20.w,
          vertical: 24.h,
        ),
        decoration: BoxDecoration(
            color: ColorUtils.WhiteColor,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24.r),
              topRight: Radius.circular(24.r),
            )),
        child: Wrap(
          children: <Widget>[
            ListTile(
              leading: Container(
                width: 48.w,
                height: 48.h,
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Icon(
                  CupertinoIcons.chart_bar_alt_fill,
                  color: ColorUtils.Grey400,
                  size: 24.sp,
                ),
                decoration: BoxDecoration(
                    border: Border.all(color: ColorUtils.Grey50),
                    borderRadius: BorderRadius.circular(100.r)),
              ),
              title: Text(
                'Statistics',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
              subtitle: Text(
                'View Income and Expenses Data',
                style: TextStyle(
                  color: ColorUtils.Grey400,
                  fontSize: 12.sp,
                  fontWeight: FontWeightUtils.LightRegular,
                ),
              ),
              onTap: () {
                Get.back();
                Get.to(() => StatisticsScreen());
              },
            ),
            8.verticalSpace,
            ListTile(
              leading: Container(
                width: 48.w,
                height: 48.h,
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Icon(
                  Icons.sim_card_download,
                  color: ColorUtils.Grey400,
                  size: 24.sp,
                ),
                decoration: BoxDecoration(
                    border: Border.all(color: ColorUtils.Grey50),
                    borderRadius: BorderRadius.circular(100.r)),
              ),
              title: Text(
                'Download Statement',
                style: TextStyle(
                  color: ColorUtils.Grey900,
                  fontSize: 16.sp,
                  fontWeight: FontWeightUtils.Regular,
                ),
              ),
              subtitle: Text(
                'Generate account statement for naira account',
                style: TextStyle(
                  color: ColorUtils.Grey400,
                  fontSize: 12.sp,
                  fontWeight: FontWeightUtils.LightRegular,
                ),
              ),
              onTap: () {
                Get.back();
                Get.to(() => DownloadStatementScreen());
              },
            ),
          ],
        ),
      ),
      backgroundColor: Colors.transparent,
      isDismissible: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var allTransactions = widget.homeController.transactions;
    var filteredTransactions = _filterTransactions(allTransactions);
    var groupedTransactions = _groupTransactionsByDate(filteredTransactions);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            color: ColorUtils.WhiteColor,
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
                      'Transactions',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => _showBottomSheet(context),
                  child: Icon(
                    Icons.more_vert,
                    color: ColorUtils.Grey400,
                    size: 24.sp,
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
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  child: Row(
                    children: [
                      FilterTab(
                        label: 'ALL',
                        isSelected: _selectedFilter == 'ALL',
                        onTap: () {
                          setState(() {
                            _selectedFilter = 'ALL';
                          });
                        },
                      ),
                      8.horizontalSpace,
                      FilterTab(
                        label: 'Successful',
                        isSelected: _selectedFilter == 'Successful',
                        onTap: () {
                          setState(() {
                            _selectedFilter = 'Successful';
                          });
                        },
                      ),
                      8.horizontalSpace,
                      FilterTab(
                        label: 'Pending',
                        isSelected: _selectedFilter == 'Pending',
                        onTap: () {
                          setState(() {
                            _selectedFilter = 'Pending';
                          });
                        },
                      ),
                      8.horizontalSpace,
                      FilterTab(
                        label: 'Cancelled',
                        isSelected: _selectedFilter == 'Cancelled',
                        onTap: () {
                          setState(() {
                            _selectedFilter = 'Cancelled';
                          });
                        },
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                ...groupedTransactions.entries.map((entry) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        entry.key.toUpperCase(),
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                      8.verticalSpace,
                      TransactionWidget(transactions: entry.value),
                      16.verticalSpace,
                    ],
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class FilterTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final BorderRadius? radius;

  const FilterTab({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.radius,
  });

  Color _getTextColor() {
    switch (label) {
      case 'All':
        return ColorUtils.Purple900;
      case 'Successful':
        return ColorUtils.Green700;
      case 'Pending':
        return Colors.orange;
      case 'Cancelled':
        return Colors.red;
      default:
        return ColorUtils.Grey400;
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
          vertical: 12.h,
        ),
        decoration: BoxDecoration(
            color: isSelected ? ColorUtils.Purple50 : Colors.transparent,
            borderRadius: radius ?? BorderRadius.circular(8.r),
            border: isSelected
                ? Border.all(
                    color: ColorUtils.PrimaryColor,
                  )
                : null),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? ColorUtils.PrimaryColor : _getTextColor(),
            fontSize: 14.sp,
            fontWeight: FontWeightUtils.Regular,
          ),
        ),
      ),
    );
  }
}
