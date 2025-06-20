import 'dart:io';

import 'package:avenotrust/common/model/category_model.dart';
import 'package:avenotrust/common/model/empty_view_error_model.dart';
import 'package:avenotrust/common/model/image_upload_response_model.dart';
import 'package:avenotrust/common/model/product_model.dart';
import 'package:avenotrust/common/view/bottom_sheet_view_utils.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/common/view/empty_view_error.dart';
import 'package:avenotrust/data/api/env/env.dart';
import 'package:avenotrust/utils/common_utils.dart';
import 'package:avenotrust/utils/display_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:avenotrust/utils/network_utils.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:avenotrust/utils/rx_data_stream.dart';
import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:avenotrust/common/model/bottom_sheet_picker_model.dart';
import 'package:retrofit/retrofit.dart';
import '../common/model/network_error_model.dart';
import '../data/data_manager.dart';

class BaseViewModel<T> extends GetxController {
  DataManager getDataManager() {
    return Get.find();
  }

  Dio dio = Dio();
  // Rxn<UserDataModel> userDataListener = Rxn<UserDataModel>();
  Rxn<List<CategoryModel>> categoryList = Rxn();
  RxBool isNetworkLoading = false.obs;
  RxBool isBottomSheetNetworkLoading = false.obs;
  RxBool bioMetrickLockState = false.obs;
  RxBool pushNotificationState = false.obs;
  Rxn<int> networkProgressPercent = Rxn<int>();
  Rxn<List<ProductModel>> productList = Rxn();
  Rxn<NetworkErrorModel> networkErrorListener = Rxn<NetworkErrorModel>();
  RxBool passwordHiddenToggle = true.obs;
  DateTime? timerCountDownListener;
  RxBool loadMoreRunningProgressListener = false.obs;
  RxInt customTabIndexListener = 0.obs;
  TextEditingController firstnameController = TextEditingController();
  TextEditingController lastnameController = TextEditingController();
  TextEditingController usernameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController phoneNumberController = TextEditingController();
  TextEditingController currencyTextController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController otpCodeController = TextEditingController();
  TextEditingController searchController = TextEditingController();
  Rxn<TabController> tabController = Rxn();
  Rxn<BottomSheetPickerModel> bottomSheetPickerListener =
      Rxn<BottomSheetPickerModel>();
  final ScrollController scrollController = ScrollController();
  RxBool isAppBarCollapse = false.obs;
  RxString emailValidation = "".obs;
  RxString passwordValidation = "".obs;
  RxString bottomSheetPickerValidation = "".obs;
  RxString firstNameValidation = "".obs;
  RxString lastNameValidation = "".obs;
  RxString phoneNumberValidation = "".obs;
  RxString currencyValidation = "".obs;
  RxString genericTextFieldValidation = "".obs;
  RxString OTPValidation = "".obs;

  void getUserData() {
    // userDataListener.value = getDataManager().getLoginUser();
  }

  void setNetworkLoading() {
    this.isNetworkLoading.value = true;
  }

  void setBottomSheetNetworkLoading() {
    this.isBottomSheetNetworkLoading.value = true;
  }

  void setNetworkProgressPercent(int? progressPercent) {
    this.networkProgressPercent.value = progressPercent;
  }

  void setPasswordHiddenToggle(bool passwordHiddenToggle) {
    this.passwordHiddenToggle.value = passwordHiddenToggle;
  }

  void setCustomTabIndex(int customTabIndex) {
    this.customTabIndexListener.value = customTabIndex;
    update();
  }

  void startTimerCountDown(Duration duration) {
    timerCountDownListener = DateTime.now().add(duration);
    update();
  }

  void resetTimerCountDownListener() {
    if (timerCountDownListener != null) {
      timerCountDownListener = null;
    }
    update();
  }

  void getAllProductsDB() {
    RxDataStream.getApiNetworkCache(
        viewModel: this,
        apiNetworkCacheName: 'all-products',
        dataModel: (apiNetworkCache) => RxDataStream.getApiNetworkCacheData(
            apiNetworkCache: apiNetworkCache,
            dataModel: (dataModel) => ProductResponse.fromJson(dataModel)),
        listen: (cacheResponseModel) {
          if (cacheResponseModel != null) {
            productList.value = cacheResponseModel.data.products;
          }
        });
  }

  void setBottomSheetPicker(BottomSheetPickerModel? bottomSheetPickerModel) {
    bottomSheetPickerListener.value = bottomSheetPickerModel;
  }

  void setLoadMoreRunningProgress(bool isLoadMoreRunningProgress) {
    loadMoreRunningProgressListener.value = isLoadMoreRunningProgress;
  }

  void resetNotifyListeners() {
    if (networkErrorListener.value != null) {
      networkErrorListener.value = null;
    }
    if (emailValidation.isNotEmpty) {
      emailValidation.value = "";
    }
    if (passwordValidation.isNotEmpty) {
      passwordValidation.value = "";
    }
    if (firstNameValidation.isNotEmpty) {
      firstNameValidation.value = "";
    }
    if (lastNameValidation.isNotEmpty) {
      lastNameValidation.value = "";
    }
    if (bottomSheetPickerValidation.isNotEmpty) {
      bottomSheetPickerValidation.value = "";
    }
    if (phoneNumberValidation.isNotEmpty) {
      phoneNumberValidation.value = "";
    }
    if (genericTextFieldValidation.isNotEmpty) {
      genericTextFieldValidation.value = "";
    }
    if (OTPValidation.isNotEmpty) {
      OTPValidation.value = "";
    }
    if (currencyValidation.isNotEmpty) {
      currencyValidation.value = "";
    }
  }
}
