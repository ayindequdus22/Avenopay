import 'package:avenotrust/features/auth/signup/model/detail_entry_selection_model.dart';
import 'package:avenotrust/features/onboarding/model/onboarding_model.dart';
import 'package:avenotrust/gen/assets.gen.dart';
import 'package:flutter/material.dart';

class DataUtils {
  static List<OnboardingModel> onboardingList = [
    OnboardingModel(
        image: Assets.onboarding_side_1,
        title: "Enjoy all round smooth payments",
        description:
            "No more using multiple apps, you can use Aveno for transfers, bill payments, business or savings."),
    OnboardingModel(
        image: Assets.onboarding_slide_2,
        title: "Buy airtime and mobile data with ease",
        description:
            "Instantly recharge your phone or top up data for yourself and others—anytime, anywhere."),
    OnboardingModel(
        image: Assets.onboarding_slide_3,
        title: "Shop anywhere, cancel subscriptions anytime",
        description:
            "Subscribe to your favorite services, and retain total control over your payments."),
  ];

  static List<DetailEntrySelectionModel> userDetailEntryTypeList = [
    DetailEntrySelectionModel(
        hint: "Mobile number", value: "phone", icon: Icons.phone_android),
    DetailEntrySelectionModel(
        hint: "Email address", value: "email", icon: Icons.email_outlined),
  ];
}
