import 'package:avenopay/base/base_view.dart';
import 'package:avenopay/features/onboarding/onboarding_view_model.dart';
import 'package:flutter/material.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, OnboardingViewModel viewModel) {
    return Scaffold();
  }
}