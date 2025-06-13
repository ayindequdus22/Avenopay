import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ColorUtils {
  static const SplashColor = Color(0xFF11002C);
  static const PrimaryColor = Color(0xFF6A0065);
  static const PrimaryLightColor = Color(0xFFf0e6f0);
  static const SecondaryColor = Color(0xFF080808);
  static const LoadingOverlayColor = Color(0xFFEAEAEA);
  Color AppBarBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0xFF010E0E);
  Color BackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFCFBFC) : Color(0xFF323232);
  Color BackgroundOverlayColor =
      (!Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0xFF000000);

  Color InverseBackgroundColor =
      (Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0xFF080808);
  Color InverseActiveTextColor =
      (Get.isDarkMode) ? Color(0xFF010E0E) : Color(0xFFFFFFFF);

  Color SystemNavigationBarColor =
      (!Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0XFF171717);
  Color CardBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFCFCFC) : Color(0xFF171717);
  Color BottomSheetBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0xFF161616);
  Color ActiveColor = (!Get.isDarkMode) ? Color(0xFF010E0E) : Color(0xFFFFFFFF);
  Color OutlineColor =
      (!Get.isDarkMode) ? Color(0xFFEB5C25) : Color(0xFFB5B5B5);
  Color InActiveColor =
      (!Get.isDarkMode) ? Color(0xFF848484) : Color(0xFF9C9C9C);
  Color TextFieldTitleColor =
      (!Get.isDarkMode) ? Color(0xFF616161) : Color(0xFFE4E4E4);
  Color TextFieldHintColor =
      (!Get.isDarkMode) ? Color(0xFFAAAAAA) : Color(0xFFE4E4E4);
  Color ButtonBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFAAAAAA) : Color(0xFF171717);
  Color TextFieldBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFFFFFF) : Color(0xFF171717);
  Color TextFieldBorderColor =
      (!Get.isDarkMode) ? Color(0xFFE2E2E2) : Color(0xFF171717);
  Color TextFieldDisableBackgroundColor =
      (!Get.isDarkMode) ? Color(0xFFFAFAFA) : Color(0xFF282828);
  Color TextFieldErrorColor =
      (!Get.isDarkMode) ? Color(0xFFCF000F) : Color(0xFFCF000F);

  static const WhiteColor = Color(0xFFFFFFFF);
  static const BlackColor = Color(0xFF000000);
  static const GraySlightColor = Color(0xFFEDEDED);
  static const GrayDarkColor = Color(0xFFAAA9AB);
  static const BlueColor = Color(0xFF0065ff);
  static const GreenLightColor = Color(0xFF0EAC14);
  static const RedColor = Color(0xFFD01103);
  static const YellowColor = Color(0xFFF8C256);
  static const FocusedTextFieldBorder = Color(0xFF161616);

  static const Blue50 = Color(0xFFE6F0FF);
  static const Blue700 = Color(0xFF0048B5);
  static const Blue900 = Color(0xFF002A6B);
  static const Red50 = Color(0xFFFBECEC);
  static const Red500 = Color(0xFFD73D3D);
  static const Green50 = Color(0xFFEDFAF2);
  static const Green500 = Color(0xFF4ED17E);
  static const Green600 = Color(0xFF47BE73);
  static const Green700 = Color(0xFF379459);
  static const Green900 = Color(0xFF215835);
  static const Grey50 = Color(0xFFEEEEEE);
  static const Grey300 = Color(0xFF8A8A8A);
  static const Grey400 = Color(0xFF747474);
  static const Grey500 = Color(0xFF515151);
  static const Grey900 = Color(0xFF222222);
  static const Purple50 = Color(0xFFF9F2FF);
  static const Purple400 = Color(0xFF883384);
  static const Purple600 = Color(0xFF60005C);
  static const Purple700 = Color(0xFF8D59B5);
  static const Purple900 = Color(0xFF2D002A);
  static const Orange50 = Color(0xFFFFF5E6);
  static const Orange600 = Color(0xFFE88A00);
  static const Orange900 = Color(0xFF6B4000);

  //Custom Flushbar Colors
  static const FlushbarSuccessColor = Color(0xff2D6A4F);
  static const FlushbarInfoColor = Color(0xffFCA652);
  static const FlushbarErrorColor = Color(0xffc72c41);
  static const FlushbarWarningColor = Color(0xFFF0541E);
  static const FlushbarTextColor = Color(0xFFffffff);
}
