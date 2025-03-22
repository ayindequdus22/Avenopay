import 'package:avenopay/features/auth/intro/intro.dart';
import 'package:avenopay/features/auth/signup/signup.dart';
import 'package:avenopay/features/onboarding/onboarding.dart';
import 'package:avenopay/utils/route_constants.dart';
import 'package:get/get.dart';

class Routes {
  static Duration duration = Duration(milliseconds: 200);
  static Transition transition = Transition.cupertino;
  static final List<GetPage> pageRouteDataList = [
    GetPage(name: RouteConstants.ONBOARDING, transition: transition, transitionDuration: duration, page: () => Onboarding()),
    GetPage(name: RouteConstants.INTRO, transition: transition, transitionDuration: duration, page: () => Intro()),
    GetPage(name: RouteConstants.SIGNUP, transition: transition, transitionDuration: duration, page: () => Signup()),
  ];
}
