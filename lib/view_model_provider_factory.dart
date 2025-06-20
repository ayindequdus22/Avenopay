import 'package:avenotrust/features/auth/signup/signup_view_model.dart';
import 'package:avenotrust/features/onboarding/onboarding_view_model.dart';
import 'package:get/get.dart';

import 'base/base_view_model.dart';

class ViewModelProviderFactory implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BaseViewModel>(() => BaseViewModel(), fenix: true);
    Get.lazyPut<OnboardingViewModel>(() => OnboardingViewModel(), fenix: true);
    Get.lazyPut<SignupViewModel>(() => SignupViewModel(), fenix: true);
  }
}
