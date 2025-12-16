import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import 'package:wink_up/presentation/settings_view/boost_your_profile_view.dart';
import 'package:wink_up/presentation/settings_view/change_password_view.dart';
import 'package:wink_up/presentation/settings_view/help_and_support_view.dart';
import 'package:wink_up/presentation/settings_view/privacy_policy_view.dart';
import 'package:wink_up/presentation/settings_view/subscription_view.dart';
import 'package:wink_up/presentation/settings_view/widgets/logout_bottom_sheet.dart';
import '../../../core/configs/colors/app_colors.dart';

class AccountSettingsView extends StatelessWidget {
  const AccountSettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.black,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 10.w),
              child: Container(
                width: 48.w,
                height: 48.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.borderColors, width: 1),
                ),
                child: Center(
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColor.white,
                      size: 15.w,
                    ),
                    onPressed: () => Get.back(),
                  ),
                ),
              ),
            ),

            8.widthSpace,

            Text(
              'Account Settings',
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ],
        ),
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        children: [
          SettingRow(
            iconPath: Assets.iconsChangePassword,
            title: 'Change Password',
            showArrow: true,
            onTap: () {
              Get.to(ChangePasswordView());
            },
          ),
          Divider(color: AppColor.white.withOpacity(0.1), height: 1),

          SettingRow(
            iconPath: Assets.iconsBoostProfile,
            title: 'Boost your profile',
            showArrow: true,
            onTap: () {
              Get.to(BoostYourProfileView());
            },
          ),
          Divider(color: AppColor.white.withOpacity(0.1), height: 1),
          SettingRow(
            iconPath: Assets.iconsCrown,

            title: 'Manage Your Subscription',
            showArrow: true,
            onTap: () {
              Get.to(SubscriptionView());
            },
          ),
          Divider(color: AppColor.white.withOpacity(0.1), height: 1),

          SettingRow(
            iconPath: Assets.iconsNotification,
            title: 'Enable Notifications',
            showToggle: true,
            initialToggleValue: true,
          ),
          Divider(color: AppColor.white.withOpacity(0.1), height: 1),
          SettingRow(
            iconPath: Assets.iconsEnableLocation,
            title: 'Enable Location',
            showToggle: true,
            initialToggleValue: true,
          ),

          40.heightSpace,

          Text(
            'ABOUT',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.5),
            ),
          ),
          10.heightSpace,

          SettingRow(
            iconPath: Assets.iconsHelp,
            title: 'Help & Support',
            showArrow: true,
            onTap: () {
              Get.to(HelpAndSupportView());
            },
          ),

          Divider(color: AppColor.white.withOpacity(0.1), height: 1),
          SettingRow(
            iconPath: Assets.iconsPrivacyPolicy,
            title: 'Privacy Policy',
            showArrow: true,
            onTap: () {
              Get.to(PrivacyPolicyView());
            },
          ),
          Divider(color: AppColor.white.withOpacity(0.1), height: 1),

          GestureDetector(
            onTap: () {
              showLogoutSheet();
            },
            child: SettingRow(
              iconPath: Assets.iconsLogoutIcon,
              title: 'Logout',
              showArrow: true,
              containerColor: AppColor.containerRed,
              iconColor: AppColor.iconRed,
            ),
          ),
        ],
      ),
    );
  }
}

class SettingRow extends StatelessWidget {
  final String iconPath;
  final String title;
  final VoidCallback? onTap;
  final bool showArrow;
  final bool showToggle;
  final bool initialToggleValue;
  final ValueChanged<bool>? onToggle;
  final Color? iconColor;
  final Color? containerColor;

  const SettingRow({
    super.key,
    required this.iconPath,
    required this.title,
    this.onTap,
    this.showArrow = false,
    this.showToggle = false,
    this.initialToggleValue = false,
    this.onToggle,
    this.iconColor,
    this.containerColor,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 18.h),
        child: Row(
          children: [
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: containerColor??AppColor.blackText,
              ),
              child: Center(
                child: Image.asset(
                  iconPath,
                  width: 20.w,
                  height: 20.h,
                  fit: BoxFit.cover,
                  color: iconColor??AppColor.white,
                ),
              ),
            ),
            10.widthSpace,

            Expanded(child: Text(title, style: FontHelper.defaultTextStyle)),

            if (showArrow)
              Icon(Icons.arrow_forward_ios, size: 20.w, color: AppColor.white)
            else if (showToggle)
              Switch(
                value: initialToggleValue,
                onChanged: onToggle,
                activeColor: AppColor.white,
                activeTrackColor: AppColor.white.withOpacity(0.05),
                inactiveThumbColor: AppColor.white,
                inactiveTrackColor: AppColor.white.withOpacity(0.05),
              ),
          ],
        ),
      ),
    );
  }
}
