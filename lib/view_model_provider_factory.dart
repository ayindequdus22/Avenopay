import 'package:avenopay/features/onboarding/onboarding_view_model.dart';
import 'package:get/get.dart';

import 'base/base_view_model.dart';

class ViewModelProviderFactory implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<BaseViewModel>(() => BaseViewModel(), fenix: true);
    Get.lazyPut<OnboardingViewModel>(() => OnboardingViewModel(), fenix: true);
  }
}
