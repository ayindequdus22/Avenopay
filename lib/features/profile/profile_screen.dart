import 'package:avenotrust/features/profile/widgets/profile_section.dart';
import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorUtils().BackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundImage: AssetImage('assets/profile.png'),
                  ),
                  16.horizontalSpace,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'John Nwachukwu',
                          style: TextStyle(
                            color: ColorUtils.BlackColor,
                            fontSize: 16.sp,
                            fontWeight: FontWeightUtils.Regular,
                          ),
                        ),
                        4.verticalSpace,
                        Text(
                          'ID: 1273903820',
                          style: TextStyle(
                            color: ColorUtils.Grey400,
                            fontSize: 12.sp,
                            fontWeight: FontWeightUtils.LightRegular,
                          ),
                        ),
                        4.verticalSpace,
                        Row(
                          children: [
                            Stack(
                              alignment: Alignment.center,
                              children: [
                                Image.asset('assets/tier.png'),
                                Text(
                                  '1',
                                  style: TextStyle(
                                    color: ColorUtils.Orange900,
                                    fontSize: 12.sp,
                                    fontWeight: FontWeightUtils.Regular,
                                  ),
                                ),
                              ],
                            ),
                            4.horizontalSpace,
                            Text(
                              'Tier 1',
                              style: TextStyle(
                                color: ColorUtils.Orange900,
                                fontSize: 12.sp,
                                fontWeight: FontWeightUtils.LightRegular,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              32.verticalSpace,
              ProfileSection(
                title: 'ACCOUNT',
                items: [
                  ProfileSectionItem(
                    icon: Icons.account_circle_outlined,
                    title: 'Account Details',
                  ),
                  ProfileSectionItem(
                    icon: Icons.how_to_reg,
                    title: 'Account verification',
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                              vertical: 4.h, horizontal: 8.w),
                          decoration: BoxDecoration(
                            color: ColorUtils.Green50,
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          child: Text(
                            'Verified',
                            style: TextStyle(
                              color: ColorUtils.Green900,
                              fontSize: 12.sp,
                              fontWeight: FontWeightUtils.LightRegular,
                            ),
                          ),
                        ),
                        2.horizontalSpace,
                        Icon(
                          Icons.chevron_right_rounded,
                          color: ColorUtils.Grey400,
                          size: 24.sp,
                        ),
                      ],
                    ),
                    showChevron: false,
                  ),
                  ProfileSectionItem(
                    icon: Icons.work_history_rounded,
                    title: 'Transaction History',
                  ),
                  ProfileSectionItem(
                    icon: Icons.group_sharp,
                    title: 'Invite Friends',
                  ),
                ],
              ),
              32.verticalSpace,
              ProfileSection(
                title: 'SECURITY',
                items: [
                  ProfileSectionItem(
                    icon: Icons.lock_person_rounded,
                    title: 'Change Password',
                  ),
                  ProfileSectionItem(
                    icon: Icons.key_sharp,
                    title: 'Change PIN',
                  ),
                  ProfileSectionItem(
                    icon: Icons.fingerprint,
                    title: 'Pay with Fingerprint',
                    trailing: CupertinoSwitch(
                      value: false,
                      onChanged: (tr) {},
                    ),
                    showChevron: false,
                  ),
                  ProfileSectionItem(
                    icon: Icons.credit_card,
                    title: 'Manage virtual card PIN',
                  ),
                ],
              ),
              32.verticalSpace,
              ProfileSection(
                title: 'OTHERS',
                items: [
                  ProfileSectionItem(
                    icon: Icons.language,
                    title: 'Language',
                  ),
                  ProfileSectionItem(
                    icon: Icons.contrast,
                    title: 'Switch Theme (Dark/Light mode)',
                  ),
                  ProfileSectionItem(
                    icon: Icons.real_estate_agent,
                    title: 'Upgrade to Agent',
                  ),
                  ProfileSectionItem(
                    icon: Icons.support_agent,
                    title: 'Customer Service Center',
                  ),
                  ProfileSectionItem(
                    icon: Icons.person_4_sharp,
                    title: 'AI Reminders',
                  ),
                  ProfileSectionItem(
                    icon: Icons.diversity_1,
                    title: 'Join Community',
                  ),
                  ProfileSectionItem(
                    icon: Icons.star_border_purple500_rounded,
                    title: 'Rate Us',
                  ),
                ],
              ),
              15.verticalSpace,
              ProfileSection(
                title: "",
                items: [
                  ProfileSectionItem(
                    icon: Icons.power_settings_new,
                    title: 'Delete Account',
                  ),
                  ProfileSectionItem(icon: Icons.info, title: 'About'),
                ],
              ),
              32.verticalSpace,
              InkWell(
                onTap: () {
                  Get.snackbar(
                    'Signing out',
                    'Redirecting to Login',
                  );
                },
                child: Container(
                  alignment: Alignment.center,
                  width: double.infinity,
                  padding: EdgeInsets.symmetric(
                    horizontal: 16.w,
                    vertical: 16.h,
                  ),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: ColorUtils.WhiteColor,
                  ),
                  child: Text(
                    'Sign Out',
                    style: TextStyle(
                      color: ColorUtils.Grey900,
                      fontSize: 16.sp,
                      fontWeight: FontWeightUtils.LightRegular,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
