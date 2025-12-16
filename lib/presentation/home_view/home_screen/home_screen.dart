import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import 'package:wink_up/presentation/home_view/widgets/swipe_widget.dart';
import 'package:wink_up/presentation/settings_view/account_settings_view.dart';
import 'package:wink_up/presentation/settings_view/boost_your_profile_view.dart';
import 'package:wink_up/presentation/settings_view/languages_view.dart';
import 'package:wink_up/presentation/user_profile_view/user_profile_view.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import '../../profile_match/profile_match_view.dart';
import '../../profile_match/widgets/filter_bottomsheet.dart';
import '../../settings_view/terms_and_conditions_view.dart';
import '../../subscription/subscription_plan_view.dart';
import '../widgets/custom_drawer.dart';
import '../widgets/home_group_widget.dart';
import '../widgets/overview_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isGhostMode = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showWelcomeBottomSheet();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        // backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          centerTitle: true,

          title: Text(
            "LOGO",
            style: FontHelper.f16BoldStyle.copyWith(
              color: AppColor.white,
              fontSize: 28,
            ),
          ),

          leading: Builder(
            builder: (context) {
              return Padding(
                padding: EdgeInsets.only(left: 16.w),
                child: GestureDetector(
                  onTap: () {
                    Scaffold.of(context).openDrawer(); // This works now
                  },
                  child: Image.asset(
                    Assets.iconsProfile,
                    width: 44.w,
                    height: 44.h,
                  ),
                ),
              );
            },
          ),

          actions: [
            // Padding(
            //   padding: EdgeInsets.symmetric(horizontal: 8.w),
            //   child: GestureDetector(
            //     onTap: () {
            //     },
            //     child: Image.asset(
            //       Assets.iconsSearch,
            //       width: 44.w,
            //       height: 44.h,
            //       fit: BoxFit.contain,
            //     ),
            //   ),
            // ),
            Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: GestureDetector(
                onTap: (){
                  showFilterSheet();

                },
                child: Image.asset(
                  Assets.iconsSetting,
                  width: 44.w,
                  height: 44.h,
                  fit: BoxFit.contain,
                ),
              ),
            ),
          ],
        ),
        endDrawer: CustomDrawer(),
        drawer: Drawer(
          backgroundColor: AppColor.black,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          Assets.iconsProfile,
                          width: 44.w,
                          height: 44.h,
                        ),
                        12.heightSpace,
                        Text(
                          "Chris Henry",
                          style: FontHelper.f16w500MediumStyle.copyWith(
                            color: AppColor.white,
                            fontSize: 20,
                          ),
                        ),
                        12.heightSpace,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.iconsPerson,
                              width: 20.w,
                              height: 20.h,
                            ),
                            8.widthSpace,
                            Text(
                              "Senior Manager at Apple",
                              style: FontHelper.f14w500MediumStyle,
                            ),
                          ],
                        ),
                        12.heightSpace,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.iconsCap,
                              width: 20.w,
                              height: 20.h,
                            ),
                            8.widthSpace,
                            Text(
                              "University of London",
                              style: FontHelper.f14w500MediumStyle,
                            ),
                          ],
                        ),
                        16.heightSpace,
                      ],
                    ),
                  ),

                  SizedBox(
                    width: double.infinity,
                    child: Divider(
                      color: AppColor.white.withOpacity(0.25),
                      thickness: 0.5,
                    ),
                  ),

                  16.heightSpace,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        GestureDetector(
                          onTap: () {
                            Get.to(UserProfileView());
                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsMyProfile,
                            text: "My Profile",
                          ),
                        ),
                        24.heightSpace,
                        GestureDetector(
                          onTap: (){
                            Get.to(SubscriptionPlanView());
                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsAccess,
                            text: "Full access",
                          ),
                        ),
                        24.heightSpace,
                        IconTextRow(
                          iconPath: Assets.iconsMyGroup,
                          text: "My Group",
                        ),
                        24.heightSpace,
                        GestureDetector(
                          onTap: (){
                            Get.to(BoostYourProfileView());

                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsBoost,
                            text: "Boost my Profile",
                          ),
                        ),
                        24.heightSpace,
                        GestureDetector(
                          onTap: () {
                            Get.to(AccountSettingsView());
                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsSetting2,
                            text: "Account Settings",
                          ),
                        ),
                        24.heightSpace,
                        GestureDetector(
                          onTap: () {
                            Get.to(LanguagesView());
                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsGlobal,
                            text: "Language",

                          ),
                        ),
                        24.heightSpace,
                        GestureDetector(
                          onTap: (){
                            Get.to(TermsAndConditionsView());

                          },
                          child: IconTextRow(
                            iconPath: Assets.iconsLegal,
                            text: "Legal Terms",
                          ),
                        ),
                        54.heightSpace,
                        IconFlutterSwitchRow(
                          iconPath: Assets.iconsGhost,
                          text: "Ghost Mode",
                          value: isGhostMode,
                          onChanged: (val) {
                            setState(() {
                              isGhostMode = val;
                            });
                          },
                        ),
                        24.heightSpace,

                        IconTextRow(
                          iconPath: Assets.iconsLogin,
                          text: "Logout",
                          colorText: AppColor.colorRed,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 16.h),
              child: SizedBox(
                width: double.infinity,
                child: TabBar(
                  labelStyle: FontHelper.f16w500MediumStyle,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: AppColor.white,
                  unselectedLabelColor: AppColor.white.withOpacity(0.50),
                  indicatorColor: AppColor.white,
                  tabs: [
                    Tab(text: "Swipe"),
                    Tab(text: "Overview"),
                    Tab(text: "Groups"),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [
                  SwipeWidget(),
                  OverviewWidget(),
                  HomeGroupWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showWelcomeBottomSheet() {
    showModalBottomSheet(
      useRootNavigator: true,
      isDismissible: true,
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: EdgeInsets.all(20.w),
            decoration: BoxDecoration(
              color: AppColor.black,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20.r),
                topRight: Radius.circular(20.r),
              ),
            ),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset(
                    Assets.imagesHomeLogo,
                    width: 218.w,
                    height: 217.h,
                    fit: BoxFit.contain,
                  ),
                  32.heightSpace,
                  Text(
                    "Start Networking",
                    style: FontHelper.f24w500MediumStyle,
                  ),
                  8.heightSpace,
                  Text(
                    "Who is near you in the same location",
                    style: FontHelper.f16w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.7),
                    ),
                    textAlign: TextAlign.center,
                  ),
                  32.heightSpace,
                  PrimaryButton(
                    height: 56.h,
                    onTap: () {},
                    childWidget: Text(
                      "Invite friends",

                      style: FontHelper.f16w500MediumStyle.copyWith(
                        color: AppColor.black,
                      ),
                    ),
                    bgColor: AppColor.white,
                    borderRadius: 100.r,
                    width: double.infinity,
                  ),
                  SizedBox(
                    height: 56.h,
                    child: Center(
                      child: Text(
                        "May be later",
                        style: FontHelper.f16w500MediumStyle,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class IconTextRow extends StatelessWidget {
  final String iconPath;
  final String text;
  final Color? colorText;

  const IconTextRow({
    super.key,
    required this.iconPath,
    required this.text,
    this.colorText,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(iconPath, width: 24.w, height: 24.h, color: colorText),
        8.widthSpace,
        Text(text, style: FontHelper.f20BoldStyle.copyWith(color: colorText)),
      ],
    );
  }
}

class IconFlutterSwitchRow extends StatelessWidget {
  final String iconPath;
  final String text;
  final bool value;
  final ValueChanged<bool> onChanged;

  const IconFlutterSwitchRow({
    super.key,
    required this.iconPath,
    required this.text,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Image.asset(iconPath, width: 24.w, height: 24.h),
        10.widthSpace,
        Text(text, style: FontHelper.f14w500MediumStyle),
        const Spacer(),
        FlutterSwitch(
          switchBorder: Border.all(
            color: AppColor.white.withOpacity(0.05),
            width: 1,
          ),
          width: 50.w,
          height: 28.h,
          toggleSize: 24.h,
          value: value,
          borderRadius: 20.r,
          padding: 2.w,
          activeText: "1",
          inactiveText: "0",
          showOnOff: true,
          activeTextColor: AppColor.white,
          inactiveTextColor: AppColor.white,
          activeColor: AppColor.white.withOpacity(0.2),
          inactiveColor: AppColor.white.withOpacity(0.2),
          toggleColor: AppColor.white,
          onToggle: onChanged,
        ),
      ],
    );
  }
}
