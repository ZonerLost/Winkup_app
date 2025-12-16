import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/routers/routers_name.dart';
import 'package:wink_up/core/utils/extensions.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/primary_button.dart';
import '../../generated/assets.dart';
import '../authentication/login_view.dart';
import '../authentication/signup_view.dart';

class OnboardingView extends StatelessWidget {
  const OnboardingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SingleChildScrollView(
        child: SafeArea(
          child: Stack(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    20.heightSpace,

                    // ⭐ Full-image gradient added here
                    ShaderMask(
                      shaderCallback: (bounds) {
                        return LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColor.black.withOpacity(0.6), // bottom darker
                            AppColor.black.withOpacity(0.6), // bottom darker
                          ],
                        ).createShader(bounds);
                      },
                      blendMode: BlendMode.darken, // keeps image visible
                      child: Image.asset(
                        Assets.imagesOnboard,
                        fit: BoxFit.contain,
                        height: 371.1.h,
                        width: 308.w,
                      ),
                    ),

                    20.heightSpace,
                    Text(
                      'Meet people \nwho match your vibe',
                      textAlign: TextAlign.center,
                      style: FontHelper.f24w500,
                    ),

                    8.heightSpace,
                    Text(
                      'Discover amazing features and simplify your daily life with our powerful tools and intuitive interface.',
                      textAlign: TextAlign.center,
                      style: FontHelper.regularStyle.copyWith(color: AppColor.white.withOpacity(0.70)),
                    ),

                    20.heightSpace,
                    PrimaryButton(
                      onTap: () => Get.to(SignUpView()),
                      width: double.infinity,
                      bgColor: AppColor.white,
                      borderRadius: 100.r,
                      height: 56.h,
                      childWidget: Text(
                        'Continue with phone number',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.black,
                        ),
                      ),
                    ),

                    8.heightSpace,
                    PrimaryButton(
                      onTap: () => Get.toNamed(RouteName.splashView),
                      width: double.infinity,
                      bgColor: AppColor.black,
                      borderRadius: 100.r,
                      height: 56.h,
                      borderColor: AppColor.white.withOpacity(0.05),
                      prefixImage: Assets.iconsGoogle,
                      childWidget: Text(
                        'Continue with Google',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                        ),
                      ),
                    ),

                    8.heightSpace,
                    PrimaryButton(
                      onTap: () => Get.toNamed(RouteName.splashView),
                      width: double.infinity,
                      bgColor: AppColor.black,
                      prefixImage: Assets.iconsApple,
                      borderRadius: 100.r,
                      height: 56.h,
                      borderColor: AppColor.white.withOpacity(0.05),
                      childWidget: Text(
                        'Continue with Apple',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                        ),
                      ),
                    ),

                    21.heightSpace,

                    GestureDetector(
                      onTap: () {
                        Get.to(LoginView());
                      },
                      child: RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "Already have an account, ",
                              style: FontHelper.defaultTextStyle.copyWith(
                                color: AppColor.white,
                              ),
                            ),
                            TextSpan(
                              text: "Login",
                              style: FontHelper.defaultTextStyle.copyWith(
                                color: AppColor.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
