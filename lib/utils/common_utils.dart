import 'dart:io';

import 'package:avenotrust/utils/display_utils.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_custom_tabs/flutter_custom_tabs.dart';
import 'package:get/get.dart';
import 'package:money_formatter/money_formatter.dart';
import 'package:get_storage/get_storage.dart';
import 'app_constants.dart';
import 'color_utils.dart';

class CommonUtils {
  static void getSystemUIOverlayStyle(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
      statusBarBrightness: (!Get.isDarkMode)
          ? Brightness.dark
          : Brightness.light, //status bar brigtness
      statusBarIconBrightness: (!Get.isDarkMode)
          ? Brightness.dark
          : Brightness.light, //status barIcon Brightness
      statusBarColor: Colors.transparent,
      systemNavigationBarColor:
          ColorUtils().BackgroundColor, //navigation background color
      systemNavigationBarDividerColor:
          Colors.transparent, //Navigation bar divider color
      systemNavigationBarIconBrightness: (!Get.isDarkMode)
          ? Brightness.dark
          : Brightness.light, //navigation bar icon
    ));
  }

  static String getClassName(Type type) {
    return type.toString();
  }

  static void closeKeyboard(BuildContext context) {
    if (FocusScope.of(context).isFirstFocus) {
      FocusScope.of(context).requestFocus(new FocusNode());
    }
  }

  static Future<String> getLoginToken() async {
    GetStorage getStorage = GetStorage();
    String loginToken = getStorage.read(AppConstants.LOGIN_TOKEN) ?? "";
    return loginToken;
  }

  static MoneyFormatterOutput currencyFormatter(double formatter) {
    return MoneyFormatter(amount: formatter).output;
  }

  static openWebBrowserCustomTab(String webUrl) async {
    try {
      await launchUrl(
        Uri.parse(webUrl),
        customTabsOptions: CustomTabsOptions(
            colorSchemes: CustomTabsColorSchemes.defaults(
                toolbarColor: ColorUtils.PrimaryColor),
            shareState: CustomTabsShareState.on,
            urlBarHidingEnabled: true,
            showTitle: true,
            animations: CustomTabsSystemAnimations.slideIn()),
        safariVCOptions: SafariViewControllerOptions(
            preferredBarTintColor: ColorUtils.PrimaryColor,
            preferredControlTintColor: Colors.white,
            barCollapsingEnabled: true,
            entersReaderIfAvailable: false,
            dismissButtonStyle: SafariViewControllerDismissButtonStyle.close),
      );
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  static String obscureText(String text) {
    String result = "";
    for (var i = 0; i < text.length; i++) {
      if (i < 3) {
        result += text[i];
      } else if (i > text.length - 5) {
        result += text[i];
      } else
        result += "*";
    }
    return result;
  }

  static Future<List<File>?> pickImage(BuildContext context,
      {bool? allowMultiple, FileType? fileType, int? limit}) async {
    FilePickerResult? pickedImages = await FilePicker.platform.pickFiles(
        allowMultiple: allowMultiple ?? true,
        allowedExtensions:
            (fileType == FileType.image) ? null : ['jpg', 'png', 'jpeg'],
        type: fileType ?? FileType.custom);
    if (pickedImages != null) {
      if (limit != null) {
        if (pickedImages.files.length < limit) {
          DisplayUtils.showErrorSnackbar(
              context, "Please select $limit images");
          return null;
        } else {
          return pickedImages.files.map((image) {
            final ximage = File(image.xFile.path);
            return ximage;
          }).toList();
        }
      } else {
        final ximage = File(
            pickedImages.files.first.xFile.path); // getting first file picked
        return [ximage];
      }
    } else {
      DisplayUtils.showErrorSnackbar(context,
          "Please select ${(limit != null) ? "$limit images" : "an image"}");
      return null;
    }
  }
}
