import 'package:avenopay/base/base_view.dart';
import 'package:avenopay/common/view/common_view_utils.dart';
import 'package:avenopay/features/onboarding/adapter/onboarding_adapter.dart';
import 'package:avenopay/features/onboarding/onboarding_view_model.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/data_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/route_constants.dart';
import 'package:cached_network_image/cached_network_image.dart';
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
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            _buildScrollProgressIndicator(viewModel),
            25.sbH,
            Expanded(
              child: PageView(
                controller: viewModel.pageController,
                onPageChanged: (value) => viewModel.currentPageIndex.value = value,
                children: DataUtils.onboardingList.map((model) => OnboardingAdapter(onboardingModel: model)).toList(),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: InkWell(
                onTap: () {
                  Get.toNamed(RouteConstants.INTRO);
                },
                child: Text((viewModel.currentPageIndex.value == 2)? "Get started" :"Skip", style: TextStyle(fontSize: 16.sp, color: ColorUtils.PrimaryColor)),
              ),
            ),
            40.sbH
          ]),
        ),
      ),
    );
  }

  Widget _buildScrollProgressIndicator(OnboardingViewModel viewModel) {
    return Container(
      width: Get.width,
      height: 5,
      decoration: BoxDecoration(color: ColorUtils.PrimaryLightColor, borderRadius: 100.rnd),
      child: ClipRRect(
        borderRadius: 100.rnd,
        child: Divider(
          height: 5,
          thickness: 5,
          color: ColorUtils.PrimaryColor,
          endIndent: Get.width * viewModel.getProgressIndent(viewModel.currentPageIndex.value),
        ),
      ),
    );
  }
}
