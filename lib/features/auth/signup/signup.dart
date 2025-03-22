import 'package:avenopay/base/base_view.dart';
import 'package:avenopay/common/view/bottom_sheet_view_utils.dart';
import 'package:avenopay/common/view/common_view_utils.dart';
import 'package:avenopay/common/view/common_widget_utils.dart';
import 'package:avenopay/features/auth/signup/signup_view_model.dart';
import 'package:avenopay/gen/assets.gen.dart';
import 'package:avenopay/gen/fonts.gen.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/data_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Signup extends StatelessWidget {
  const Signup({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, SignupViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: CommonViewUtils.buildCommonPadding(
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text('Step ${viewModel.signUpStep.value}/3', style: TextStyle(fontSize: 14.sp)),
                InkWell(
                  onTap: () => Get.back(),
                  child: Icon(Icons.close_rounded, size: 25.dm),
                ),
              ],
            ),
            25.sbH,
            Expanded(
              child: Visibility(visible: viewModel.signUpStep.value == 1, child: _buildDetailsEntry(context, viewModel)),
            )
          ]),
        ),
      ),
    );
  }

  Widget _buildDetailsEntry(BuildContext context, SignupViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          "Create an account",
          style: TextStyle(fontWeight: FontWeightUtils.LightBold, fontSize: 22.sp),
        ),
        RichText(
          text: TextSpan(
              text: "Already have an account? ",
              children: [
                TextSpan(text: "Login", recognizer: TapGestureRecognizer()..onTap = null, style: TextStyle(color: ColorUtils.BlueColor))
              ],
              style: TextStyle(fontSize: 15.sp, color: ColorUtils().InActiveColor, fontFamily: FontFamily.dmsans)),
        ),
        25.sbH,
        _buildUserDetailEntryDropDown(context, viewModel),
        Spacer(),
        _buildTermsView(context, viewModel)
      ],
    );
  }

  Widget _buildUserDetailEntryDropDown(BuildContext context, SignupViewModel viewModel) {
    return CommonWidgetUtils<SignupViewModel>().buildGenericTextField(context, viewModel, null, null, viewModel.selectedDetailEntryTypeListener.value.hint, viewModel.userDetailsController, true, (viewModel.selectedDetailEntryTypeListener.value.value == "phone") ? TextInputType.phone : TextInputType.emailAddress, null,
        prefixIcon: Icon(viewModel.selectedDetailEntryTypeListener.value.icon, size: 20.dm),
        suffixIcon: InkWell(
          onTap: () {
            BottomSheetViewUtils.CustomModalBottomSheet(context: context, showFullBottomSheet: true, child: _buildUserDetailEntryDropDownBottomSheetView(context, viewModel));
          },
          child: Icon(Icons.arrow_drop_down, size: 25.dm),
        ));
  }

  Widget _buildTermsView(BuildContext context, SignupViewModel viewModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Checkbox(value: viewModel.termsListener.value, side: BorderSide(color: ColorUtils.GrayDarkColor), activeColor: ColorUtils.PrimaryColor, onChanged: (value) => viewModel.termsListener.value = value!),
            7.sbW,
            Expanded(
              child: RichText(
                  text: TextSpan(text: 'By clicking "', style: TextStyle(fontFamily: FontFamily.dmsans, fontSize: 14.sp, color: ColorUtils().InActiveColor), children: [
                TextSpan(text: 'Agree and continue', style: TextStyle(color: ColorUtils.BlueColor)),
                TextSpan(text: '" I agree to Avenopay\'s '),
                TextSpan(text: 'Privacy policy', style: TextStyle(color: ColorUtils.BlueColor)),
                TextSpan(text: ' and '),
                TextSpan(text: 'Terms of Use', style: TextStyle(color: ColorUtils.BlueColor)),
              ])),
            ),
          ],
        ),
        20.sbH,
        Hero(
          tag: "get-started-ref",
          child: CommonViewUtils.buildPrimaryButton(context, "Agree and continue", () => null),
        )
      ],
    );
  }

  Widget _buildUserDetailEntryDropDownBottomSheetView(BuildContext context, SignupViewModel viewModel) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 18.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text("Select verification method", textAlign: TextAlign.center, style: TextStyle(fontSize: 22.sp, fontWeight: FontWeightUtils.LightBold)),
          25.sbH,
          Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: DataUtils.userDetailEntryTypeList.map((entryModel) {
              return InkWell(
                onTap: () {
                  viewModel.selectedDetailEntryTypeListener.value = entryModel;
                  Get.back();
                },
                child: Container(
                  decoration: BoxDecoration(color: (viewModel.selectedDetailEntryTypeListener.value == entryModel) ? ColorUtils.GraySlightColor : Colors.transparent, borderRadius: 10.rnd),
                  padding: EdgeInsets.symmetric(vertical: 13.h, horizontal: 18.w),
                  margin: EdgeInsets.only(bottom: 14.h),
                  child: Row(
                    children: [
                      Icon(entryModel.icon, size: 23.dm, color: ColorUtils().InActiveColor),
                      15.sbW,
                      Text(
                        entryModel.hint,
                        style: TextStyle(fontSize: 18.sp, color: ColorUtils().InActiveColor),
                      )
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
