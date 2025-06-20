import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:fl_chart/fl_chart.dart';

class StatisticsScreen extends StatefulWidget {
  @override
  State<StatisticsScreen> createState() => _StatisticsScreenState();
}

class _StatisticsScreenState extends State<StatisticsScreen>
    with SingleTickerProviderStateMixin {
  late TabController _mainTabController;
  int _selectedTimeFrame = 0;
  int _selectedLeaderboardTimeFrame = 0;
  List<bool> _customExpenseChecks = [false, false, true, false];

  final TextEditingController _startDateController = TextEditingController();
  final TextEditingController _endDateController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _mainTabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _mainTabController.dispose();
    _startDateController.dispose();
    _endDateController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: null,
        backgroundColor: ColorUtils.Purple50,
        elevation: 0,
        leading: IconButton(
          icon: Icon(
            Icons.keyboard_arrow_left,
            color: ColorUtils.PrimaryColor,
          ),
          onPressed: () => Get.back(),
        ),
        bottom: TabBar(
          controller: _mainTabController,
          indicatorColor: ColorUtils.PrimaryColor,
          labelColor: ColorUtils.PrimaryColor,
          unselectedLabelColor: ColorUtils.Grey400,
          labelStyle: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeightUtils.Regular,
          ),
          tabs: [
            Tab(text: 'Statistics'),
            Tab(text: 'Leaderboard'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _mainTabController,
        children: [
          _buildStatisticsTab(),
          _buildLeaderboardTab(),
        ],
      ),
    );
  }

  Widget _buildStatisticsTab() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: 20.w,
            vertical: 16.h,
          ),
          child: Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(32.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilterTab(
                  label: 'Last Month',
                  isSelected: _selectedTimeFrame == 0,
                  onTap: () => setState(() => _selectedTimeFrame = 0),
                ),
                8.horizontalSpace,
                FilterTab(
                  label: 'Last 2 Months',
                  isSelected: _selectedTimeFrame == 1,
                  onTap: () => setState(() => _selectedTimeFrame = 1),
                ),
                8.horizontalSpace,
                FilterTab(
                  label: 'Custom',
                  isSelected: _selectedTimeFrame == 2,
                  onTap: () => setState(() => _selectedTimeFrame = 2),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _selectedTimeFrame,
            children: [
              _buildLastMonthContent(),
              _buildLastTwoMonthsContent(),
              _buildCustomContent(),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLastMonthContent() {
    return _buildTabContent(
      expenses: 300000.78,
      income: 1500000.00,
      incomeData: [
        DayData(50000, 20000),
        DayData(100000, 40000),
        DayData(150000, 60000),
        DayData(100000, 50000),
        DayData(50000, 30000),
        DayData(50000, 25000),
        DayData(0, 0),
      ],
      incomePieItems: [
        PieChartItem(
          category: 'Deposit',
          amountDisplay: '₦205,000,000',
          percentage: 72,
          color: ColorUtils.Blue50,
        ),
        PieChartItem(
          category: 'Rewards',
          amountDisplay: '₦300,000',
          percentage: 24,
          color: ColorUtils.BlueColor,
        ),
        PieChartItem(
          category: 'Others',
          amountDisplay: '₦30',
          percentage: 4,
          color: ColorUtils.Blue900,
        ),
      ],
      expensesPieItems: [
        PieChartItem(
          category: 'Transfer to bank',
          amountDisplay: '₦205,000,000',
          percentage: 72,
          color: ColorUtils.Blue50,
        ),
        PieChartItem(
          category: 'Airtime',
          amountDisplay: '₦100,000',
          percentage: 24,
          color: ColorUtils.BlueColor,
        ),
        PieChartItem(
          category: 'Others',
          amountDisplay: '₦0',
          percentage: 4,
          color: ColorUtils.Blue900,
        ),
      ],
    );
  }

  Widget _buildLastTwoMonthsContent() {
    return _buildTabContent(
      expenses: 300000.78,
      income: 50000.00,
      incomeData: [
        DayData(0, 0),
        DayData(20000, 10000),
        DayData(35000, 15000),
        DayData(50000, 30000),
        DayData(25000, 20000),
        DayData(10000, 5000),
        DayData(0, 0),
      ],
      incomePieItems: [
        PieChartItem(
          category: 'Deposit',
          amountDisplay: '₦100,000',
          percentage: 65,
          color: ColorUtils.Blue50,
        ),
        PieChartItem(
          category: 'Rewards',
          amountDisplay: '₦30,000',
          percentage: 30,
          color: ColorUtils.BlueColor,
        ),
        PieChartItem(
          category: 'Others',
          amountDisplay: '₦20',
          percentage: 5,
          color: ColorUtils.Blue900,
        ),
      ],
      expensesPieItems: [
        PieChartItem(
          category: 'Transfer',
          amountDisplay: '₦150,000',
          percentage: 50,
          color: ColorUtils.Blue50,
        ),
        PieChartItem(
          category: 'Airtime',
          amountDisplay: '₦80,000',
          percentage: 27,
          color: ColorUtils.BlueColor,
        ),
        PieChartItem(
          category: 'Others',
          amountDisplay: '₦70,000',
          percentage: 23,
          color: ColorUtils.Blue900,
        ),
      ],
    );
  }

  Widget _buildTabContent({
    required double expenses,
    required double income,
    required List<DayData> incomeData,
    required List<PieChartItem> incomePieItems,
    required List<PieChartItem> expensesPieItems,
  }) {
    bool isIncomeLessThanExpenses = income < expenses;
    double total = incomePieItems.fold(0, (sum, item) => sum + item.percentage);

    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            31.verticalSpace,
            Container(
              padding: EdgeInsets.all(8.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8.r),
                color: ColorUtils.WhiteColor,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Spendometer',
                        style: TextStyle(
                          color: ColorUtils.Grey400,
                          fontSize: 14.sp,
                          fontWeight: FontWeightUtils.LightRegular,
                        ),
                      ),
                      if (isIncomeLessThanExpenses) ...[
                        Container(
                          padding: EdgeInsets.symmetric(
                            vertical: 4.h,
                            horizontal: 4.w,
                          ),
                          decoration: BoxDecoration(
                            color: ColorUtils.Red50,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Row(
                            children: [
                              Icon(
                                Icons.warning_amber_rounded,
                                color: ColorUtils.Red500,
                                size: 18.sp,
                              ),
                              4.horizontalSpace,
                              Text(
                                'Income is less than expenses',
                                style: TextStyle(
                                  color: ColorUtils.Red500,
                                  fontSize: 12.sp,
                                  fontWeight: FontWeightUtils.Regular,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                  8.verticalSpace,
                  LinearProgressIndicator(
                    value: expenses / (income),
                    backgroundColor: ColorUtils.Purple50,
                    color: isIncomeLessThanExpenses
                        ? ColorUtils.Red500
                        : ColorUtils.PrimaryColor,
                    minHeight: 8.h,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                  8.verticalSpace,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Expenses: ',
                            style: TextStyle(
                              color: ColorUtils.Grey400,
                              fontSize: 14.sp,
                              fontWeight: FontWeightUtils.LightRegular,
                            ),
                          ),
                          8.horizontalSpace,
                          Text(
                            '₦${expenses.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: ColorUtils.Red500,
                              fontSize: 14.sp,
                              fontWeight: FontWeightUtils.Regular,
                            ),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          Text(
                            'Income: ',
                            style: TextStyle(
                              color: ColorUtils.Grey400,
                              fontSize: 14.sp,
                              fontWeight: FontWeightUtils.LightRegular,
                            ),
                          ),
                          Text(
                            '₦${income.toStringAsFixed(2)}',
                            style: TextStyle(
                              color: isIncomeLessThanExpenses
                                  ? ColorUtils.Red500
                                  : ColorUtils.Green500,
                              fontSize: 14.sp,
                              fontWeight: FontWeightUtils.Regular,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  24.verticalSpace,
                  Container(
                    height: 225.h,
                    child: BarChart(
                      BarChartData(
                        barTouchData: BarTouchData(enabled: true),
                        titlesData: FlTitlesData(
                          show: true,
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (double value, TitleMeta meta) {
                                const texts = [
                                  'Mon',
                                  'Tue',
                                  'Wed',
                                  'Thu',
                                  'Fri',
                                  'Sat',
                                  'Sun'
                                ];
                                return Text(
                                  texts[value.toInt()],
                                  style: TextStyle(
                                    color: ColorUtils.Grey400,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeightUtils.LightRegular,
                                  ),
                                );
                              },
                              reservedSize: 14.67.w,
                            ),
                          ),
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, meta) {
                                String text;
                                if (value == 0)
                                  text = '₦0';
                                else if (value == 50000)
                                  text = '₦50k';
                                else if (value == 100000)
                                  text = '₦100k';
                                else if (value == 150000)
                                  text = '₦150k';
                                else
                                  text = '';
                                return Text(
                                  text,
                                  style: TextStyle(
                                    color: ColorUtils.Grey900,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeightUtils.LightRegular,
                                  ),
                                );
                              },
                              reservedSize: 48.h,
                              interval: 50000,
                            ),
                          ),
                          topTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(
                              sideTitles: SideTitles(showTitles: false)),
                        ),
                        borderData: FlBorderData(show: false),
                        gridData: FlGridData(
                          show: true,
                          drawHorizontalLine: false,
                          drawVerticalLine: false,
                        ),
                        barGroups: List.generate(incomeData.length, (index) {
                          return BarChartGroupData(
                            x: index,
                            barsSpace: 1.w,
                            barRods: [
                              BarChartRodData(
                                toY: incomeData[index].income,
                                color: ColorUtils.Green500,
                                width: 12.w,
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.zero,
                                  top: Radius.circular(8.r),
                                ),
                              ),
                              BarChartRodData(
                                toY: incomeData[index].expenses,
                                color: ColorUtils.Red500,
                                width: 12.w,
                                borderRadius: BorderRadius.vertical(
                                  bottom: Radius.zero,
                                  top: Radius.circular(8.r),
                                ),
                              ),
                            ],
                          );
                        }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            24.verticalSpace,
            _buildPieChartSection('Income Distribution', incomePieItems, total),
            24.verticalSpace,
            _buildPieChartSection(
                'Expenses Distribution', expensesPieItems, total),
          ],
        ),
      ),
    );
  }

  Widget _buildPieChartSection(
    String title,
    List<PieChartItem> pieItems,
    double total,
  ) {
    return Container(
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        color: ColorUtils.WhiteColor,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontSize: 18.sp,
              fontWeight: FontWeightUtils.LightBold,
            ),
          ),
          8.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 200.w,
                height: 200.h,
                child: PieChart(
                  PieChartData(
                    sections: pieItems.map((item) {
                      return PieChartSectionData(
                        value: item.percentage,
                        color: item.color,
                        title: '${item.percentage}%',
                        radius: 42,
                        titleStyle: TextStyle(
                          fontSize: 12.sp,
                          fontWeight: FontWeightUtils.LightBold,
                        ),
                      );
                    }).toList(),
                    centerSpaceRadius: 36,
                  ),
                ),
              ),
              16.horizontalSpace,
              Expanded(
                child: Column(
                  // crossAxisAlignment: CrossAxisAlignment.start,
                  children: pieItems.map((item) {
                    return Padding(
                      padding: EdgeInsets.only(bottom: 12.h),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.amountDisplay,
                            style: TextStyle(
                              color: ColorUtils.Grey900,
                              fontSize: 14.sp,
                              fontWeight: FontWeightUtils.Regular,
                            ),
                          ),
                          4.horizontalSpace,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 16.w,
                                height: 16.h,
                                decoration: BoxDecoration(
                                  color: item.color,
                                  shape: BoxShape.rectangle,
                                  borderRadius: BorderRadius.circular(4.r),
                                ),
                              ),
                              4.horizontalSpace,
                              Text(
                                item.category,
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
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCustomContent() {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            16.verticalSpace,
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: ColorUtils.WhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                      hintText: 'mm/dd/yyyy',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: ColorUtils.Grey300),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 14.h),
                      suffixIcon: Icon(
                        Icons.calendar_month_outlined,
                        color: ColorUtils.PrimaryColor,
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
                    controller: _endDateController,
                    decoration: InputDecoration(
                      hintText: 'mm/dd/yyyy',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(8.r),
                        borderSide: BorderSide(color: ColorUtils.Grey300),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 14.h),
                      suffixIcon: Icon(
                        Icons.calendar_month_outlined,
                        color: ColorUtils.PrimaryColor,
                        size: 24.sp,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            24.verticalSpace,
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: ColorUtils.WhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Expenses',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 18.sp,
                      fontWeight: FontWeightUtils.LightBold,
                    ),
                  ),
                  16.verticalSpace,
                  _buildExpenseCheckbox('Transfer to bank', '₦205,000,000', 0),
                  _buildExpenseCheckbox('Airtime', '₦100,000', 1),
                  _buildExpenseCheckbox('Betting', '₦50,000', 2),
                  _buildExpenseCheckbox('Others', '₦0', 3),
                ],
              ),
            ),
            24.verticalSpace,
            Container(
              padding: EdgeInsets.all(16.w),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12.r),
                color: ColorUtils.WhiteColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  )
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Spendometer',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 14.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                  ),
                  8.verticalSpace,
                  Container(
                    height: 200.h,
                    decoration: BoxDecoration(
                      color: ColorUtils.Grey50,
                      borderRadius: BorderRadius.circular(8.r),
                    ),
                    child: Center(
                      child: Text(
                        'Data will appear after date selection',
                        style: TextStyle(
                          color: ColorUtils.Grey500,
                          fontSize: 14.sp,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildExpenseCheckbox(String title, String amount, int index) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Row(
        children: [
          SizedBox(
            width: 24.w,
            height: 24.h,
            child: Checkbox(
              value: _customExpenseChecks[index],
              onChanged: (value) {
                setState(() {
                  _customExpenseChecks[index] = value!;
                });
              },
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              activeColor: ColorUtils.PrimaryColor,
            ),
          ),
          12.horizontalSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: ColorUtils.Grey900,
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                ),
                Text(
                  amount,
                  style: TextStyle(
                    color: ColorUtils.Grey900,
                    fontSize: 14.sp,
                    fontWeight: FontWeightUtils.Regular,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardLastMonthContent() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.verticalSpace,
          Text(
            'Income',
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontWeight: FontWeightUtils.Regular,
              fontSize: 16.sp,
            ),
          ),
          8.verticalSpace,
          Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: ColorUtils.Purple50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.business_center_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "1",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Money to Wallet',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦205,000,000',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.real_estate_agent,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "2",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Aveno Loan',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦100,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Container(
                    width: 48.w,
                    height: 48.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorUtils().BackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.note_rounded,
                      color: ColorUtils.Purple400,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    'Others',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦0',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
              ],
            ),
          ),
          32.verticalSpace,
          Text(
            'Expenses',
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontWeight: FontWeightUtils.Regular,
              fontSize: 16.sp,
            ),
          ),
          8.verticalSpace,
          Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: ColorUtils.Purple50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.account_balance_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "1",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Transfer to bank',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦205,000,000',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.phone_android_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "2",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Airtime',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦100,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.sports_soccer_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "3",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Betting',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦50,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Container(
                    width: 48.w,
                    height: 48.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorUtils().BackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.note_rounded,
                      color: ColorUtils.Purple400,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    'Others',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦0',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardLastTwoMonthsContent() {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: 20.w,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          24.verticalSpace,
          Text(
            'Income',
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontWeight: FontWeightUtils.Regular,
              fontSize: 16.sp,
            ),
          ),
          8.verticalSpace,
          Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: ColorUtils.Purple50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.business_center_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "1",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Money to Wallet',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦205,000,000',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.real_estate_agent,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "2",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Aveno Loan',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦100,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Container(
                    width: 48.w,
                    height: 48.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorUtils().BackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.note_rounded,
                      color: ColorUtils.Purple400,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    'Others',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦0',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
              ],
            ),
          ),
          32.verticalSpace,
          Text(
            'Expenses',
            style: TextStyle(
              color: ColorUtils.Grey900,
              fontWeight: FontWeightUtils.Regular,
              fontSize: 16.sp,
            ),
          ),
          8.verticalSpace,
          Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Column(
              children: [
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        decoration: BoxDecoration(
                          color: ColorUtils.Purple50,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.account_balance_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "1",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Transfer to bank',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦205,000,000',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.phone_android_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "2",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Airtime',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦100,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Stack(
                    children: [
                      Container(
                        width: 48.w,
                        height: 48.h,
                        padding: EdgeInsets.symmetric(
                          horizontal: 12.w,
                          vertical: 12.h,
                        ),
                        decoration: BoxDecoration(
                          color: ColorUtils().BackgroundColor,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.sports_soccer_rounded,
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
                            border: Border.all(color: ColorUtils.WhiteColor),
                          ),
                          child: Container(
                            width: 12.w,
                            height: 12.h,
                            decoration: BoxDecoration(
                                color: ColorUtils().BackgroundColor,
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: ColorUtils.WhiteColor,
                                )),
                            alignment: Alignment.center,
                            child: Text(
                              "3",
                              style: TextStyle(
                                fontWeight: FontWeightUtils.LightRegular,
                                fontSize: 8.sp,
                                color: ColorUtils.Purple900,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  title: Text(
                    'Betting',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦50,000',
                    style: TextStyle(
                        color: ColorUtils.Grey400,
                        fontSize: 16.sp,
                        fontWeight: FontWeightUtils.Regular),
                  ),
                ),
                ListTile(
                  leading: Container(
                    width: 48.w,
                    height: 48.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.w,
                      vertical: 12.h,
                    ),
                    decoration: BoxDecoration(
                      color: ColorUtils().BackgroundColor,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.note_rounded,
                      color: ColorUtils.Purple400,
                      size: 24.sp,
                    ),
                  ),
                  title: Text(
                    'Others',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                  trailing: Text(
                    '₦0',
                    style: TextStyle(
                      color: ColorUtils.Grey400,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.Regular,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderboardTab() {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
          child: Container(
            decoration: BoxDecoration(
              color: ColorUtils.WhiteColor,
              borderRadius: BorderRadius.circular(32.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FilterTab(
                  label: 'Last Month',
                  isSelected: _selectedLeaderboardTimeFrame == 0,
                  onTap: () =>
                      setState(() => _selectedLeaderboardTimeFrame = 0),
                ),
                8.horizontalSpace,
                FilterTab(
                  label: 'Last 2 Months',
                  isSelected: _selectedLeaderboardTimeFrame == 1,
                  onTap: () =>
                      setState(() => _selectedLeaderboardTimeFrame = 1),
                ),
                8.horizontalSpace,
                FilterTab(
                  label: 'Custom',
                  isSelected: _selectedLeaderboardTimeFrame == 2,
                  onTap: () =>
                      setState(() => _selectedLeaderboardTimeFrame = 2),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          child: IndexedStack(
            index: _selectedLeaderboardTimeFrame,
            children: [
              _buildLeaderboardLastMonthContent(),
              _buildLeaderboardLastTwoMonthsContent(),
              _buildCustomContent(),
            ],
          ),
        ),
      ],
    );
  }
}

class FilterTab extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final BorderRadius? radius;

  const FilterTab({
    required this.label,
    required this.isSelected,
    required this.onTap,
    this.radius,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: 12.h,
          horizontal: 16.w,
        ),
        decoration: BoxDecoration(
          color: isSelected ? ColorUtils.Purple50 : Colors.transparent,
          border: isSelected
              ? Border.all(
                  color: ColorUtils.PrimaryColor,
                )
              : null,
          borderRadius: BorderRadius.circular(32.r),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? ColorUtils.PrimaryColor : ColorUtils.Grey400,
              fontSize: 14.sp,
              fontWeight: FontWeightUtils.LightRegular,
            ),
          ),
        ),
      ),
    );
  }
}

class PieChartItem {
  final String category;
  final String amountDisplay;
  final double percentage;
  final Color color;

  PieChartItem({
    required this.category,
    required this.amountDisplay,
    required this.percentage,
    required this.color,
  });
}

class DayData {
  final double income;
  final double expenses;

  DayData(this.income, this.expenses);
}
