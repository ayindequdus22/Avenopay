import 'package:avenopay/common/view/common_view_utils.dart';
import 'package:avenopay/features/auth/signup/signup.dart';
import 'package:avenopay/gen/assets.gen.dart';
import 'package:avenopay/gen/fonts.gen.dart';
import 'package:avenopay/utils/color_utils.dart';
import 'package:avenopay/utils/extensions.dart';
import 'package:avenopay/utils/font_weight_utils.dart';
import 'package:avenopay/utils/route_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Intro extends StatelessWidget {
  const Intro({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(Assets.onboarding_into_bg, fit: BoxFit.cover),
          SafeArea(
            child: CommonViewUtils.buildCommonPadding(
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, mainAxisAlignment: MainAxisAlignment.end, children: [
                Text("Welcome home", style: TextStyle(color: ColorUtils.WhiteColor, fontSize: 16.sp)),
                5.sbH,
                Text("Join Avenotrust today and make every transaction a reason to smile!", style: TextStyle(fontWeight: FontWeightUtils.Bold, fontSize: 28.sp, color: ColorUtils.WhiteColor)),
                25.sbH,
                Hero(
                    tag: "get-started-ref",
                    child: CommonViewUtils.buildPrimaryButton(
                      context,
                      "Get started",
                      () => Navigator.push(context, MaterialPageRoute(builder: (p0)=> Signup())),
                    )),
                10.sbH,
                CommonViewUtils.buildCustomButton(
                  context: context,
                  backgroundColor: ColorUtils.PrimaryLightColor,
                  radius: 100.r,
                  padding: EdgeInsets.symmetric(vertical: 17.h),
                  onClick: () => null,
                  child: RichText(
                      text: TextSpan(children: [
                        TextSpan(
                          text: "Already have an account? ",
                          children: [
                            TextSpan(text: "Login", style: TextStyle(color: ColorUtils.PrimaryColor, fontWeight: FontWeightUtils.LightBold))
                          ],
                          style: TextStyle(fontFamily: FontFamily.dmsans, color: ColorUtils().ActiveColor, fontSize: 13.sp),
                        )
                      ]),
                      textAlign: TextAlign.center),
                ),
                70.sbH,
              ]),
            ),
          )
        ],
      ),
    );
  }
}
