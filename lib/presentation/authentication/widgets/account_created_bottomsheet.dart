import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/configs/colors/app_colors.dart';
import '../../../core/configs/font_style.dart';
import '../../../core/global_components/primary_button.dart';
import '../../../core/utils/extensions.dart';
import '../../../generated/assets.dart';
import '../../profile_view/complete_profile_one_view.dart';


void showAccountCreatedSheet() {
  Get.bottomSheet(
    Container(
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
        border: Border.all(
          color: AppColor.borderColors
        )
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            58.heightSpace,
            Center(
              child: Image.asset(
                Assets.iconsSuccess,
                width: 170.62.w,
                height: 150.67.w,
              ),
            ),
            19.heightSpace,

            Text(
              'Account Created!',
              style: FontHelper.f24w500.copyWith(
                color: AppColor.white,
              ),
              textAlign: TextAlign.center,
            ),

            8.heightSpace,

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Text(
                'You have successfully created your account. Enjoy the amazing features of the app.',
                style: FontHelper.f14w400Regular.copyWith(
                  color: AppColor.white70Color,
                  height: 1.5,
                  fontWeight: FontWeight.w500
                ),
                textAlign: TextAlign.center,
              ),
            ),

            20.heightSpace,

            PrimaryButton(
              onTap: () {
                Get.to(
                    CompleteProfileOneView()
                );
              },
              width: double.infinity,
              height: 56.h,
              bgColor: AppColor.white,
              borderRadius: 30.0,
              childWidget: Text(
                'Continue',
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


