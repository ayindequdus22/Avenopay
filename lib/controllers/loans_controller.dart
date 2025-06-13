// lib/controllers/loans_controller.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoanOffer {
  final String title;
  final String description;
  final IconData icon;

  LoanOffer({
    required this.title,
    required this.description,
    required this.icon,
  });
}

class Loan {
  final String type;
  final String amountPaid;
  final String totalAmount;
  final String dueDate;
  final String status;

  Loan({
    required this.type,
    required this.amountPaid,
    required this.totalAmount,
    required this.dueDate,
    required this.status,
  });
}

class LoansController extends GetxController {
  var loans = <Loan>[].obs;
  var loanOffers = <LoanOffer>[].obs;

  @override
  void onInit() {
    super.onInit();

    // Initialize loan history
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

    // Initialize loan offers
    loanOffers.value = [
      LoanOffer(
        title: 'Overdraft',
        description: 'Spend whenever your account is low and repay whenever you get paid',
        icon: Icons.account_balance_wallet,
      ),
      LoanOffer(
        title: 'Health Loan',
        description: 'Cover unexpected expenses like medicals or repairs and pay back at your pace',
        icon: Icons.medical_services,
      ),
      LoanOffer(
        title: 'Education Loan',
        description: 'Struggling to pay fees? Borrow to sort school fees and repay later',
        icon: Icons.school,
      ),
      LoanOffer(
        title: 'Business Loan',
        description: 'Borrow for your business goals and repay as your hustle thrives',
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
}