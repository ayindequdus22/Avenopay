import 'package:avenotrust/models/loan_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_sms_inbox/flutter_sms_inbox.dart';
import 'package:get/get.dart';

class LoansController extends GetxController {
  var loans = <Loan>[].obs;
  var loanOffers = <LoanOffer>[].obs;
  final RxList<SmsMessage> smsMessages = <SmsMessage>[].obs;
  final RxDouble totalCredits = 0.0.obs;

  final amount = 0.0.obs;
  final duration = 0.0.obs;
  final interestRate = 0.00;
  final isChecked = false.obs;

  double get totalDue => amount.value * (1 + interestRate);

  @override
  void onInit() {
    super.onInit();

    loans.value = [
      Loan(
        type: 'Overdraft (3)',
        amountPaid: '₦200,000',
        totalAmount: '₦300,000',
        dueDate: 'Due on Mar 3, 2025',
        status: 'Overdue',
      ),
      Loan(
        type: 'Overdraft (2)',
        amountPaid: '₦300,000',
        totalAmount: '₦300,000',
        dueDate: 'Due on Mar 3, 2024',
        status: 'Paid',
      ),
    ];

    loanOffers.value = [
      LoanOffer(
        title: 'Overdraft',
        description:
            'Spend whenever your account is low and repay whenever you get paid',
        icon: Icons.account_balance_wallet,
      ),
      LoanOffer(
        title: 'Health Loan',
        description:
            'Cover unexpected expenses like medicals or repairs and pay back at your pace',
        icon: Icons.medical_services,
      ),
      LoanOffer(
        title: 'Education Loan',
        description:
            'Struggling to pay fees? Borrow to sort school fees and repay later',
        icon: Icons.school,
      ),
      LoanOffer(
        title: 'Business Loan',
        description:
            'Borrow for your business goals and repay as your hustle thrives',
        icon: Icons.business,
      ),
      LoanOffer(
        title: 'Personal Loan',
        description: 'Apply for a low interest loan. Get money in minutes',
        icon: Icons.person,
      ),
    ];
  }

  double get totalOwed {
    return loans.isEmpty
        ? 0.0
        : loans.map((loan) {
            final total = double.tryParse(
                    loan.totalAmount.replaceAll('₦', '').replaceAll(',', '')) ??
                0.0;
            final paid = double.tryParse(
                    loan.amountPaid.replaceAll('₦', '').replaceAll(',', '')) ??
                0.0;
            return total - paid;
          }).reduce((a, b) => a + b);
  }

  Future<void> fetchSMSMessages() async {
    try {
      final SmsQuery smsQuery = SmsQuery();
      final messages = await smsQuery.getAllSms;
      smsMessages.assignAll(messages);
      processSMSData(smsMessages);
    } catch (e) {
      print("Error fetching SMS: $e");
      Get.snackbar(
        "Error",
        "Failed to fetch SMS messages.",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: ColorUtils.Red50,
        colorText: ColorUtils.Grey50,
      );
    }
  }

  void processSMSData(List<SmsMessage> smsMessages) {
    final bankAlerts = smsMessages.where((sms) {
      final address = sms.address?.toUpperCase() ?? '';
      return address.contains('BANK') ||
          address.contains('CREDIT') ||
          address.contains('DEBIT');
    }).toList();

    print("Found ${bankAlerts.length} bank-related SMS messages:");
    for (var sms in bankAlerts) {
      print("From: ${sms.address}, Body: ${sms.body}, Date: ${sms.date}");
    }

    double credits = 0.0;
    for (var sms in bankAlerts) {
      final body = sms.body ?? '';
      final creditMatch =
          RegExp(r'credited with NGN (\d+\.\d+)').firstMatch(body);
      if (creditMatch != null) {
        credits += double.parse(creditMatch.group(1)!);
      }
    }
    totalCredits.value = credits;
  }
}
