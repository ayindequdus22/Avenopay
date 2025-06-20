import 'package:avenotrust/features/auth/intro/intro.dart';
import 'package:avenotrust/features/auth/signin/signin.dart';
import 'package:avenotrust/features/auth/signup/signup.dart';
import 'package:avenotrust/features/onboarding/onboarding.dart';
import 'package:avenotrust/features/splash/splash_screen.dart';
import 'package:avenotrust/home.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Routes {
  static Duration duration = Duration(milliseconds: 200);
  static Transition transition = Transition.cupertino;
  static final List<GetPage> pageRouteDataList = [
    GetPage(
        name: RouteConstants.SPLASH,
        transition: Transition.zoom,
        transitionDuration: duration,
        page: () => SplashScreen()),
    GetPage(
        name: RouteConstants.ONBOARDING,
        transition: Transition.fadeIn,
        transitionDuration: Duration(milliseconds: 300),
        curve: Curves.bounceOut,
        page: () => Onboarding()),
    GetPage(
        name: RouteConstants.INTRO,
        transition: transition,
        transitionDuration: duration,
        page: () => Intro()),
    GetPage(
        name: RouteConstants.SIGNUP,
        transition: transition,
        transitionDuration: duration,
        page: () => Signup()),
    GetPage(
        name: RouteConstants.SIGNIN,
        transition: transition,
        transitionDuration: duration,
        page: () => SignIn()),
    GetPage(
        name: RouteConstants.DASHBOARD,
        transition: transition,
        transitionDuration: duration,
        page: () => Home()),
  ];
}
