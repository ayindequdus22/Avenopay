import 'package:avenopay/base/base_view_model.dart';
import 'package:avenopay/features/auth/signup/model/detail_entry_selection_model.dart';
import 'package:avenopay/utils/data_utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SignupViewModel extends BaseViewModel {
  RxInt signUpStep = 1.obs;
  TextEditingController userDetailsController = TextEditingController();
  RxBool termsListener = false.obs;
  Rx<DetailEntrySelectionModel> selectedDetailEntryTypeListener = DataUtils.userDetailEntryTypeList.first.obs;

}