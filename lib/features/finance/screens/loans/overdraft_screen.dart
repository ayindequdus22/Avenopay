import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class Overdraft extends StatefulWidget {
  const Overdraft({super.key});

  @override
  State<Overdraft> createState() => _OverdraftState();
}

class _OverdraftState extends State<Overdraft> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      showGeneralDialog(
        context: context,
        barrierDismissible: true,
        barrierLabel: 'Custom',
        transitionDuration: Duration(milliseconds: 300),
        pageBuilder: (context, anim1, anim2) {
          return Material(
            type: MaterialType.transparency,
            child: Center(
              child: IntrinsicHeight(
                child: Container(
                  width: 0.9.sw,
                  // height: 400.h,
                  padding:
                      EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.sms_outlined,
                        color: ColorUtils.PrimaryColor,
                        size: 100.w,
                      ),
                      40.verticalSpace,
                      Text(
                        "Permission to Access SMS",
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      10.verticalSpace,
                      Text(
                        "We’ll read your bank alerts to understand your finances and set the right credit limit.",
                        style: TextStyle(
                          fontSize: 18.sp,
                          color: ColorUtils().InActiveColor,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      20.verticalSpace,
                      SizedBox(
                        width: double.infinity,
                        height: 50.h,
                        child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: WidgetStatePropertyAll(
                                    ColorUtils.PrimaryColor),
                                shape: WidgetStatePropertyAll(
                                    RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(20.r)))),
                            onPressed: () {},
                            child: Text(
                              "Allow",
                              style: TextStyle(
                                  color: Colors.white, fontSize: 20.sp),
                            )),
                      ),
                      10.verticalSpace,
                      TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(
                            "Cancel",
                            style: TextStyle(
                                fontSize: 20.sp,
                                color: ColorUtils.PrimaryColor),
                          ))
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      );
    });
  }

  bool isChecked = true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(48.h),
        child: SafeArea(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Row(
                  children: [
                    InkWell(
                      onTap: () => Get.back(),
                      child: Icon(
                        Icons.keyboard_arrow_left_rounded,
                        size: 24.sp,
                        color: ColorUtils.PrimaryColor,
                      ),
                    ),
                    8.horizontalSpace,
                    Text(
                      'Overdraft',
                      style: TextStyle(
                        fontSize: 24.sp,
                        fontWeight: FontWeightUtils.Bold,
                        color: ColorUtils.Grey900,
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.history,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                    16.horizontalSpace,
                    InkWell(
                      onTap: () {},
                      child: Icon(
                        Icons.settings,
                        color: ColorUtils.Grey400,
                        size: 24.sp,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            30.verticalSpace,
            Image(
              image: AssetImage("assets/loan-bg.png"),
              height: 0.45.sh,
            ),
            30.verticalSpace,
            Text(
              "Help Us Set the Credit Limit for You",
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            10.verticalSpace,
            Text(
              "Allow access to SMS alerts from your bank so we can offer a credit limit that fits your finances.",
              style: Theme.of(context).textTheme.titleMedium!.copyWith(
                    color: ColorUtils().InActiveColor,
                  ),
              textAlign: TextAlign.center,
            ),
            50.verticalSpace,
            Row(
              children: [
                Checkbox(
                  value: isChecked,
                  onChanged: (value) {
                    setState(() {
                      isChecked = value!;
                    });
                  },
                ),
                2.horizontalSpace,
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      style:
                          TextStyle(color: Colors.grey[700], fontSize: 14.sp),
                      children: [
                        TextSpan(text: "By continuing, I agree to the "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: TextStyle(color: Colors.blue),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                        TextSpan(text: " and "),
                        TextSpan(
                          text: "End User License Agreement",
                          style: TextStyle(color: Colors.blue),
                          recognizer: TapGestureRecognizer()..onTap = () {},
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
            20.verticalSpace,
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton(
                  style: ButtonStyle(
                      backgroundColor:
                          WidgetStatePropertyAll(ColorUtils.PrimaryColor),
                      shape: WidgetStatePropertyAll(RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20.r)))),
                  onPressed: isChecked ? () {} : null,
                  child: Text(
                    "Continue",
                    style: TextStyle(color: Colors.white, fontSize: 20.sp),
                  )),
            )
          ],
        ),
      ),
    );
  }
}
