import 'package:avenotrust/base/base_view_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:logger/logger.dart';

class OnboardingViewModel extends BaseViewModel {
  PageController pageController = PageController();
  RxInt currentPageIndex = 0.obs;

  double getProgressIndent(int currentPageIndex) {
    Logger().f(currentPageIndex == 2);
    if (currentPageIndex == 0)
      return 0.6;
    else if (currentPageIndex == 1)
      return 0.3;
    else if (currentPageIndex == 2)
      return 0;
    else
      return 0;
  }
}
