import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/presentation/profile_match/profile_match_view.dart';
import 'dart:math' as math;

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';

class ItsAMatchView extends StatelessWidget {
  const ItsAMatchView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: SafeArea(
        child: Stack(
          children: [
            Positioned(
              top: 10.h,
              left: 10.w,
              child: GestureDetector(
                onTap: () => Get.back(),
                child: Padding(
                  padding: EdgeInsets.all(10.w),
                  child: Icon(
                    Icons.arrow_back,
                    color: AppColor.white,
                    size: 24.w,
                  ),
                ),
              ),
            ),

            Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 300.h,
                      child: Stack(
                        clipBehavior: Clip.none,
                        alignment: Alignment.center,
                        children: [
                          Transform.translate(
                            offset: const Offset(-20, -140),
                            child: Transform.rotate(
                              angle: math.pi / 50,
                              child: _buildProfileCard(
                                imagePath: Assets.imagesWinkTwo,
                                width: 172.w,
                                height: 215.h,
                                alignment: Alignment.centerRight,
                              ),
                            ),
                          ),

                          Transform.translate(
                            offset: Offset(5, -20),
                            child: Transform.rotate(
                              angle: math.pi / -10,
                              child: _buildProfileCard(
                                imagePath: Assets.imagesWinkOne,
                                width: 172.w,
                                height: 215.h,
                                alignment: Alignment.centerLeft,
                              ),
                            ),
                          ),

                          Positioned(
                            top: -110.h,
                            left: 50.w,
                            child: Container(
                              width: 62.w,
                              height: 62.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.borderColors,
                                ),
                              ),
                              child: Center(
                                child: Image.asset(
                                  Assets.iconsEmoji,
                                  width: 36.w,
                                  height: 36.h,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: -40.h,
                            left: 20.w,
                            child: Container(
                              width: 62.w,
                              height: 62.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.borderColors,
                                ),
                              ),
                              child: Center(
                                child: ShaderMask(
                                  shaderCallback: (bounds) {
                                    return LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        AppColor.black.withOpacity(0.7),
                                        AppColor.black.withOpacity(0.7),
                                      ],
                                    ).createShader(bounds);
                                  },
                                  blendMode: BlendMode.srcATop,
                                  child: Image.asset(
                                    Assets.iconsEmoji,
                                    width: 23.w,
                                    height: 23.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 120.h,
                            right: 0,
                            child: Container(
                              width: 62.w,
                              height: 62.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.borderColors,
                                ),
                              ),
                              child: Center(
                                child: ShaderMask(
                                  shaderCallback: (bounds) {
                                    return LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        AppColor.black.withOpacity(0.7),
                                        AppColor.black.withOpacity(0.7),
                                      ],
                                    ).createShader(bounds);
                                  },
                                  blendMode: BlendMode.srcATop,
                                  child: Image.asset(
                                    Assets.iconsEmoji,
                                    width: 23.w,
                                    height: 23.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 170.h,
                            right: 30,
                            child: Container(
                              width: 62.w,
                              height: 62.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.borderColors,
                                ),
                              ),
                              child: Center(
                                child: ShaderMask(
                                  shaderCallback: (bounds) {
                                    return LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        AppColor.black.withOpacity(0.7),
                                        AppColor.black.withOpacity(0.7),
                                      ],
                                    ).createShader(bounds);
                                  },
                                  blendMode: BlendMode.srcATop,
                                  child: Image.asset(
                                    Assets.iconsEmoji,
                                    width: 23.w,
                                    height: 23.h,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -30.h,
                            left: 10,
                            child: Container(
                              width: 62.w,
                              height: 62.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: AppColor.borderColors,
                                ),
                              ),
                              child: Center(
                                child: Image.asset(
                                  Assets.iconsEmoji,
                                  width: 36.w,
                                  height: 36.h,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    20.h.heightSpace,
                    Text(
                      'CONGRATULATIONS',
                      textAlign: TextAlign.center,
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                    8.heightSpace,
                    Text(
                      'You Winked at each other',
                      textAlign: TextAlign.center,
                      style: FontHelper.f24w500MediumStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                    10.heightSpace,
                    Text(
                      'Amazing! Now you can start conversation with each other.',
                      textAlign: TextAlign.center,
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: AppColor.white.withOpacity(0.7),
                        fontSize: 14.sp,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    PrimaryButton(
                      onTap: () {},
                      width: double.infinity,
                      bgColor: AppColor.white,
                      borderRadius: 30.0,
                      childWidget: Text(
                        'Say Hello',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),

                    8.heightSpace,

                    PrimaryButton(
                      onTap: () {
                        Get.to(ProfileMatchView());
                      },
                      width: double.infinity,
                      bgColor: AppColor.black,
                      borderColor: AppColor.white.withOpacity(0.05),
                      borderRadius: 30.r,
                      childWidget: Text(
                        'View Profile',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                          fontSize: 16.sp,
                        ),
                      ),
                    ),

                    30.heightSpace,
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileCard({
    required String imagePath,
    required double width,
    required double height,
    required Alignment alignment,
  }) {
    return Align(
      alignment: alignment,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          color: AppColor.borderColors,
          boxShadow: [
            BoxShadow(
              color: AppColor.black.withOpacity(0.4),
              spreadRadius: 2,
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
          image: DecorationImage(
            image: AssetImage(imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: AppColor.white, width: 3.0),
          ),
        ),
      ),
    );
  }
}
