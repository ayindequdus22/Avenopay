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

// Blue colors
  static const Blue50 = Color(0xFFE6F0FF);
  static const Blue100 = Color(0xFFB0CFFF);
  static const Blue200 = Color(0xFF8AB8FF);
  static const Blue300 = Color(0xFF5498FF);
  static const Blue400 = Color(0xFF3384FF);
  static const Blue500 = Color(0xFF0065FF);
  static const Blue600 = Color(0xFF005CE8);
  static const Blue700 = Color(0xFF0048B5);
  static const Blue800 = Color(0xFF00388C);
  static const Blue900 = Color(0xFF002A6B);

// Red colors
  static const Red50 = Color(0xFFFBECEC);
  static const Red100 = Color(0xFFF3C3C3);
  static const Red200 = Color(0xFFEDA6A6);
  static const Red300 = Color(0xFFE47D7D);
  static const Red400 = Color(0xFFDF6464);
  static const Red500 = Color(0xFFD73D3D);
  static const Red600 = Color(0xFFC43838);
  static const Red700 = Color(0xFF992B2B);
  static const Red800 = Color(0xFF762222);
  static const Red900 = Color(0xFF5A1A1A);

// Green colors
  static const Green50 = Color(0xFFEDFAF2);
  static const Green100 = Color(0xFFC8F1D7);
  static const Green200 = Color(0xFFAEEAC4);
  static const Green300 = Color(0xFF88E0A9);
  static const Green400 = Color(0xFF71DA98);
  static const Green500 = Color(0xFF4ED17E);
  static const Green600 = Color(0xFF47BE73);
  static const Green700 = Color(0xFF379459);
  static const Green800 = Color(0xFF2B7345);
  static const Green900 = Color(0xFF215835);

// Grey colors
  static const Grey50 = Color(0xFFEEEEEE);
  static const Grey100 = Color(0xFFC9C9C9);
  static const Grey200 = Color(0xFFAFAFAF);
  static const Grey300 = Color(0xFF8A8A8A);
  static const Grey400 = Color(0xFF747474);
  static const Grey500 = Color(0xFF515151);
  static const Grey600 = Color(0xFF4A4A4A);
  static const Grey700 = Color(0xFF3A3A3A);
  static const Grey800 = Color(0xFF2D2D2D);
  static const Grey900 = Color(0xFF222222);

// Purple colors
  static const Purple50 = Color(0xFFF0E6F0);
  static const Purple100 = Color(0xFFD1B0CF);
  static const Purple200 = Color(0xFFBA8AB8);
  static const Purple300 = Color(0xFF9B5498);
  static const Purple400 = Color(0xFF883384);
  static const Purple500 = Color(0xFF6A0065);
  static const Purple600 = Color(0xFF60005C);
  static const Purple700 = Color(0xFF4B0048);
  static const Purple800 = Color(0xFF3A0038);
  static const Purple900 = Color(0xFF2D002A);

// Orange colors
  static const Orange50 = Color(0xFFFFF5E6);
  static const Orange100 = Color(0xFFFFDFB0);
  static const Orange200 = Color(0xFFFFD08A);
  static const Orange300 = Color(0xFFFFBA54);
  static const Orange400 = Color(0xFFFFAD33);
  static const Orange500 = Color(0xFFFF9800);
  static const Orange600 = Color(0xFFE88A00);
  static const Orange700 = Color(0xFFB56C00);
  static const Orange800 = Color(0xFF8C5400);
  static const Orange900 = Color(0xFF6B4000);

  //Custom Flushbar Colors
  static const FlushbarSuccessColor = Color(0xff2D6A4F);
  static const FlushbarInfoColor = Color(0xffFCA652);
  static const FlushbarErrorColor = Color(0xffc72c41);
  static const FlushbarWarningColor = Color(0xFFF0541E);
  static const FlushbarTextColor = Color(0xFFffffff);
}
