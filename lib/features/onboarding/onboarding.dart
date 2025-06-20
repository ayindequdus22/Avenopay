import 'package:avenotrust/base/base_view.dart';
import 'package:avenotrust/common/view/common_view_utils.dart';
import 'package:avenotrust/features/onboarding/adapter/onboarding_adapter.dart';
import 'package:avenotrust/features/onboarding/onboarding_view_model.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/data_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/route_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Onboarding extends StatelessWidget {
  const Onboarding({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView(view: _buildView);
  }

  Widget _buildView(BuildContext context, OnboardingViewModel viewModel) {
    return Scaffold(
      body: SafeArea(
        child: CommonViewUtils.buildCommonPadding(
          child:
              Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _buildScrollProgressIndicator(viewModel),
            24.verticalSpace,
            Expanded(
              child: PageView(
                controller: viewModel.pageController,
                onPageChanged: (value) =>
                    viewModel.currentPageIndex.value = value,
                children: DataUtils.onboardingList
                    .map((model) => OnboardingAdapter(onboardingModel: model))
                    .toList(),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: (viewModel.currentPageIndex.value == 2)
                  ? CommonViewUtils.buildOnboardingButton(
                      text: "Get started",
                      color: ColorUtils.PrimaryColor,
                      textColor: ColorUtils.WhiteColor,
                      onClick: () {
                        Get.toNamed(RouteConstants.INTRO);
                      },
                    )
                  : CommonViewUtils.buildOnboardingButton(
                      text: "Continue",
                      color: ColorUtils.PrimaryColor,
                      textColor: ColorUtils.WhiteColor,
                      onClick: () {
                        viewModel.pageController.nextPage(
                          duration: const Duration(milliseconds: 300),
                          curve: Curves.easeInOut,
                        );
                      },
                    ),
            ),
            16.verticalSpace,
            Align(
                alignment: Alignment.center,
                child: (viewModel.currentPageIndex.value == 2)
                    ? CommonViewUtils.buildOnboardingButton(
                        text: "Already have an account? ",
                        text2: "Log in",
                        text2Color: ColorUtils.PrimaryColor,
                        color: Colors.transparent,
                        textColor: ColorUtils.Grey900,
                        onClick: () {
                          Get.toNamed(RouteConstants.SIGNIN);
                        },
                      )
                    : CommonViewUtils.buildOnboardingButton(
                        text: "Skip",
                        color: Colors.transparent,
                        textColor: ColorUtils.PrimaryColor,
                        onClick: () {
                          Get.toNamed(RouteConstants.INTRO);
                        },
                      )),
            80.verticalSpace
          ]),
        ),
      ),
    );
  }

  Widget _buildScrollProgressIndicator(OnboardingViewModel viewModel) {
    final totalPages = DataUtils.onboardingList.length;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: List.generate(totalPages, (index) {
        final isActive = index == viewModel.currentPageIndex.value;

        return Container(
          // margin: index == 1
          //     ? EdgeInsets.symmetric(horizontal: 8.w)
          //     : index == 0
          //         ? EdgeInsets.only(right: 8.w)
          //         : EdgeInsets.only(left: 8.w),
          width: 106.w,
          height: 4.h,
          decoration: BoxDecoration(
            color: isActive
                ? ColorUtils.PrimaryColor
                : ColorUtils.PrimaryLightColor,
            borderRadius: 8.rnd,
          ),
        );
      }),
    );
  }
}
