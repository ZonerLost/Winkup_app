import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/configs/colors/app_colors.dart';
import '../../../core/configs/font_style.dart';
import '../../../core/global_components/primary_button.dart';
import '../../../core/utils/extensions.dart';
import '../../../generated/assets.dart';
import '../../../main.dart';
import '../../business_profile/business_profile_one_view.dart';


void showLocationSheet() {
  Get.bottomSheet(
    Container(
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(
              child: Image.asset(
                Assets.iconsSuccess,
                width: 120.w,
                height: 120.w,
              ),
            ),
            20.heightSpace,

            Text(
              'Free Trial',
              style: FontHelper.f24w500.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            10.heightSpace,

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'You can start your 3 days free trial now. You can manage them later from settings',
                style: FontHelper.f14w400Regular.copyWith(
                    color: AppColor.white70Color,
                    height: 1.5,
                    fontWeight: FontWeight.w500
                ),
                textAlign: TextAlign.center,
              ),
            ),

            40.heightSpace,

            PrimaryButton(
              onTap: () {
                Get.to(SimpleBottomNav());
              },
              width: double.infinity,
              height: 56.h,
              bgColor: AppColor.white,
              borderRadius: 30.0,
              childWidget: Text(
                'Start Free Trial',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.black,
                ),
              ),
            ),
            20.heightSpace,
          ],
        ),
      ),
    ),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}


