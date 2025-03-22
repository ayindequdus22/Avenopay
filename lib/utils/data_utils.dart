
import 'package:avenopay/features/auth/signup/model/detail_entry_selection_model.dart';
import 'package:avenopay/features/onboarding/model/onboarding_model.dart';
import 'package:avenopay/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class DataUtils {
  static List<OnboardingModel> onboardingList = [
    OnboardingModel(image: Assets.onboarding_side_1, title: "One place for all finance needs", description: "Send money, pay bills, buy data, and even earn rewards"),
    OnboardingModel(image: Assets.onboarding_slide_2, title: "Reliable channel for bookings", description: "Betting, flight booking,  with all unique receipts on successful payments "),
    OnboardingModel(image: Assets.onboarding_slide_3, title: "Save funds, withdraw later", description: "Customers can save funds on the app and withdraw anytime they want"),
  ];

  static List<DetailEntrySelectionModel> userDetailEntryTypeList = [
    DetailEntrySelectionModel(hint: "Mobile number", value: "phone", icon: Icons.phone_android),
    DetailEntrySelectionModel(hint: "Email address", value:"email", icon: Icons.email_outlined),
  ];
}
