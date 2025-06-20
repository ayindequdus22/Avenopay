import 'package:avenotrust/utils/color_utils.dart';
import 'package:avenotrust/utils/extensions.dart';
import 'package:avenotrust/utils/font_weight_utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileSectionItem {
  final IconData icon;
  final String title;
  final Widget? trailing;
  final bool showChevron;
  final VoidCallback? onTap;

  ProfileSectionItem({
    required this.icon,
    required this.title,
    this.trailing,
    this.showChevron = true,
    this.onTap,
  });
}

class ProfileSection extends StatelessWidget {
  final String title;
  final List<ProfileSectionItem> items;

  const ProfileSection({
    Key? key,
    required this.title,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            color: ColorUtils.Grey400,
            fontSize: 12.sp,
            fontWeight: FontWeightUtils.LightRegular,
          ),
        ),
        8.verticalSpace,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          decoration: BoxDecoration(
            color: ColorUtils.WhiteColor,
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Column(
            children: items.map((item) {
              return ListTile(
                contentPadding: EdgeInsets.all(4.w),
                leading: Icon(
                  item.icon,
                  color: ColorUtils.PrimaryColor,
                  size: 24.sp,
                ),
                title: Text(
                  item.title,
                  style: TextStyle(
                    color: ColorUtils.Grey900,
                    fontSize: 16.sp,
                    fontWeight: FontWeightUtils.LightRegular,
                  ),
                ),
                trailing: item.trailing ??
                    (item.showChevron
                        ? Icon(
                            Icons.chevron_right_rounded,
                            color: ColorUtils.Grey400,
                            size: 24.sp,
                          )
                        : null),
                onTap: item.onTap,
              );
            }).toList(),
          ),
        ),
      ],
    );
  }
}
