import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:rxdart/rxdart.dart';

import '../../../base/base_view_model.dart';
import '../../../utils/route_constants.dart';

class SignInViewModel extends BaseViewModel {
  RxBool rememberMeToggle = false.obs;

  String getInitialRoute() {
    bool hasUserLogin = getDataManager().getSaveLoginState();

    if (hasUserLogin) {
      return RouteConstants.DASHBOARD;
    } else {
      return RouteConstants.ONBOARDING;
    }
  }

  bool isDarkMode() {
    return getDataManager().getDarkModeState();
  }
}
