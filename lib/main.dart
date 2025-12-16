import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';
import 'package:wink_up/presentation/authentication/create_password_view.dart';
import 'package:wink_up/presentation/authentication/forgot_password_view.dart';
import 'package:wink_up/presentation/authentication/login_view.dart';
import 'package:wink_up/presentation/authentication/reset_password_view.dart';
import 'package:wink_up/presentation/authentication/signup_view.dart';
import 'package:wink_up/presentation/authentication/verification_code_view.dart';
import 'package:wink_up/presentation/business_profile/business_profile_one_view.dart';
import 'package:wink_up/presentation/business_profile/business_profile_two_view.dart';
import 'package:wink_up/presentation/chat/chat_room_view.dart';
import 'package:wink_up/presentation/chat/group_chat_room_view.dart';
import 'package:wink_up/presentation/chat/messages_view.dart';
import 'package:wink_up/presentation/home_view/home_screen/home_screen.dart';
import 'package:wink_up/presentation/home_view/notification_view/notification_screen.dart';
import 'package:wink_up/presentation/human_test/human_test.dart';
import 'package:wink_up/presentation/onboarding_view/onboarding_view.dart';
import 'package:wink_up/presentation/onboarding_view/splash_view.dart';
import 'package:wink_up/presentation/profile_match/its_a_match_view.dart';
import 'package:wink_up/presentation/profile_match/profile_match_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_eight_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_five_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_four_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_nine_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_one_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_seven_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_six_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_three_view.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_two_view.dart';
import 'package:wink_up/presentation/settings_view/account_settings_view.dart';
import 'package:wink_up/presentation/settings_view/boost_your_profile_view.dart';
import 'package:wink_up/presentation/settings_view/change_password_view.dart';
import 'package:wink_up/presentation/settings_view/edit_profile_view.dart';
import 'package:wink_up/presentation/settings_view/friends_list_view.dart';
import 'package:wink_up/presentation/settings_view/help_and_support_view.dart';
import 'package:wink_up/presentation/settings_view/languages_view.dart';
import 'package:wink_up/presentation/settings_view/privacy_policy_view.dart';
import 'package:wink_up/presentation/settings_view/subscription_view.dart';
import 'package:wink_up/presentation/subscription/subscription_plan_view.dart';
import 'package:wink_up/presentation/user_profile_view/create_group_view.dart';
import 'package:wink_up/presentation/user_profile_view/user_profile_view.dart';
import 'package:wink_up/presentation/wink_view/wink_screen.dart';

import 'core/configs/colors/app_colors.dart';
import 'core/configs/routers/routers.dart';
import 'core/configs/routers/routers_name.dart';
import 'generated/assets.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.top, SystemUiOverlay.bottom],
  );

  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: AppColor.black,
      statusBarIconBrightness: Brightness.dark,
      systemNavigationBarColor: AppColor.primary,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, __) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'WinkUp App',
          theme: ThemeData(
            primaryColor: AppColor.black,
            scaffoldBackgroundColor: AppColor.black,
            fontFamily: 'Helvetica Now Display',
            iconTheme: const IconThemeData(color: AppColor.black),
            appBarTheme: const AppBarTheme(
              systemOverlayStyle: SystemUiOverlayStyle(
                statusBarIconBrightness: Brightness.dark,
                statusBarColor: AppColor.black,
                systemNavigationBarColor: AppColor.black,
                systemNavigationBarIconBrightness: Brightness.dark,
              ),
            ),
          ),
          // getPages: AppRoutes.appRoute(),
          // initialRoute: RouteName.bottomNavigationScreen,
          home: SplashView(),
        );
      },
    );
  }
}

class SimpleBottomNav extends StatefulWidget {
  const SimpleBottomNav({super.key});

  @override
  State<SimpleBottomNav> createState() => _SimpleBottomNavState();
}

class _SimpleBottomNavState extends State<SimpleBottomNav> {
  int selectedIndex = 0;

  final List<Widget> screens = [
    const HomeScreen(),
    const WinkScreen(),
    MessagesView(),
    const NotificationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: screens[selectedIndex],
        bottomNavigationBar: Container(
          height: 72.h,
          decoration: BoxDecoration(
            color: AppColor.black,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(20.r),
              topRight: Radius.circular(20.r),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.6),
                spreadRadius: 2.r,
                blurRadius: 10.r,
                offset: Offset(0, -3.h),
              ),
              BoxShadow(
                color: AppColor.white.withOpacity(0.05),
                spreadRadius: 1.r,
                blurRadius: 6.r,
                offset: Offset(0, -1.h),
              ),
            ],
            border: Border(
              top: BorderSide(color: AppColor.borderColors, width: 1.w),
            ),
          ),
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 40.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              bool isActive = selectedIndex == index;
              return GestureDetector(
                onTap: () => setState(() => selectedIndex = index),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      [
                        isActive ? Assets.iconsActiveHome : Assets.iconsHome,
                        isActive ? Assets.iconsActiveWinks : Assets.iconsWinks,
                        isActive
                            ? Assets.iconsActiveMessage
                            : Assets.iconsMessage,
                        isActive
                            ? Assets.iconsActiveNotification
                            : Assets.iconsNotification,
                      ][index],
                      height: 40.h, // ScreenUtil added
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
