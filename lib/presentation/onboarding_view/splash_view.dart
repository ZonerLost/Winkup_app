import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/configs/routers/routers_name.dart';
import 'package:wink_up/presentation/onboarding_view/onboarding_view.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../generated/assets.dart';


class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), () {

      // Get.offAllNamed(RouteName.onboardingView);

Get.to(OnboardingView());
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Center(
                child: Text("LOGO HERE",style: FontHelper.f24w500MediumStyle.copyWith(
                  fontSize: 32
                ),),
                // child: Image.asset(
                //   Assets.iconsActiveHome,
                //   width: MediaQuery.sizeOf(context).width * 0.7,
                // ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.only(bottom: 20.0),
              child: Text(
                'Powered by Winkup',
                style: TextStyle(
                  color: AppColor.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}