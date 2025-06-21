import 'package:flutter/material.dart';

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
