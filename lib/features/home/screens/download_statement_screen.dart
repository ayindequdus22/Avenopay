import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/controllers/home_controller.dart';
import 'package:avenotrust/features/home/screens/transaction_history_screen.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:excel/excel.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:path_provider/path_provider.dart';
import 'dart:io';

class DownloadStatementScreen extends StatefulWidget {
  @override
  _DownloadStatementScreenState createState() =>
      _DownloadStatementScreenState();
}

class _DownloadStatementScreenState extends State<DownloadStatementScreen> {
  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  String _selectedFormat = 'Microsoft Excel';

  @override
  void dispose() {
    _startDateController.dispose();
    _endDateController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _exportToExcel(List<Map<String, dynamic>> transactions) async {
    var excel = Excel.createExcel();
    Sheet sheet = excel['Sheet1'];

    // Add header
    // sheet.appendRow(['Title', 'Date', 'Amount', 'Status']);
    // Add transaction data
    for (var transaction in transactions) {
      sheet.appendRow([
        transaction['title'],
        transaction['date'],
        transaction['amount'],
        transaction['status'],
      ]);
    }

    // Save the file
    final directory = await getApplicationDocumentsDirectory();
    final file = File('${directory.path}/statement.xlsx');
    await file.writeAsBytes(excel.encode()!);

    Get.snackbar('Success', 'Statement exported to ${file.path}',
        snackPosition: SnackPosition.BOTTOM);
  }

  @override
  Widget build(BuildContext context) {
    final homeController = Get.put(HomeController());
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
                      'Download Statement',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                InkWell(
                  onTap: () => (),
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
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Time frame',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.Regular,
                        ),
                      ),
                      16.verticalSpace,
                      Container(
                        decoration: BoxDecoration(
                          color: ColorUtils.Grey50,
                          borderRadius: BorderRadius.circular(32.r),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            FilterTab(
                              label: 'Last Month',
                              radius: BorderRadius.circular(32.r),
                              isSelected: true,
                              onTap: () {
                                setState(() {});
                              },
                            ),
                            FilterTab(
                              label: 'Last 2 Months',
                              isSelected: false,
                              onTap: () {
                                setState(() {});
                              },
                            ),
                            FilterTab(
                              label: 'Custom',
                              isSelected: false,
                              onTap: () {
                                setState(() {});
                              },
                            ),
                          ],
                        ),
                      ),
                      24.verticalSpace,
                      Text(
                        'Start Date',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      8.verticalSpace,
                      TextField(
                        controller: _startDateController,
                        decoration: InputDecoration(
                          filled: false,
                          enabled: true,
                          hintText: 'mm/dd/yyyy',
                          hintStyle: TextStyle(
                            color: ColorUtils.Grey400,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          suffixIcon: Icon(
                            Icons.calendar_month_outlined,
                            color: ColorUtils.Purple400,
                            size: 24.sp,
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      Text(
                        'End Date',
                        style: TextStyle(
                          color: ColorUtils.Grey900,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      8.verticalSpace,
                      TextField(
                        controller: _startDateController,
                        decoration: InputDecoration(
                          filled: false,
                          hintText: 'mm/dd/yyyy',
                          hintStyle: TextStyle(
                            color: ColorUtils.Grey400,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          suffixIcon: Icon(
                            Icons.calendar_month_outlined,
                            color: ColorUtils.Purple400,
                            size: 24.sp,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                16.verticalSpace,
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Email address',
                        style: TextStyle(
                          color: ColorUtils.BlackColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      8.verticalSpace,
                      TextField(
                        controller: _emailController,
                        decoration: InputDecoration(
                          filled: false,
                          hintText: 'example@mail.com',
                          hintStyle: TextStyle(
                            color: ColorUtils.Grey400,
                            fontSize: 14.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                16.verticalSpace,
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: ColorUtils.WhiteColor,
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Format',
                        style: TextStyle(
                          color: ColorUtils.BlackColor,
                          fontSize: 16.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      8.verticalSpace,
                      DropdownButtonFormField<String>(
                        value: _selectedFormat,
                        decoration: InputDecoration(
                          filled: false,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey400),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.r),
                            borderSide: BorderSide(color: ColorUtils.Grey50),
                          ),
                        ),
                        icon: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: ColorUtils.Grey400,
                          size: 24.sp,
                        ),
                        items: ['Microsoft Excel', 'PDF', 'CSV']
                            .map((String value) {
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
                            _selectedFormat = value!;
                          });
                        },
                      ),
                    ],
                  ),
                ),
                24.verticalSpace,
                CommonViewUtils.buildOnboardingButton(
                  text: 'Export to $_selectedFormat',
                  color: ColorUtils.PrimaryColor,
                  textColor: ColorUtils.WhiteColor,
                  onClick: () async {
                    await _exportToExcel(homeController.transactions);
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
