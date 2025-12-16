import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';
import 'complete_profile_five_view.dart';

class ProfileProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProfileProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 9,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = currentStep / totalSteps;

    return Expanded(
      child: Center(
        child: SizedBox(
          width: 200.w,
          child: LinearProgressIndicator(
            borderRadius: BorderRadius.circular(30.r),
            value: progress,
            minHeight: 8.h,
            backgroundColor: AppColor.blackText,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColor.white),
          ),
        ),
      ),
    );
  }
}

class MartialStatusTile extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const MartialStatusTile({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55.h,
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColor.white.withOpacity(0.05)
              : AppColor.black,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: isSelected ? AppColor.white : AppColor.blackText,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w500,
                fontSize: 16.sp,
              ),
            ),

            isSelected
                ? Container(
              width: 18.w,
              height: 18.h,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColor.white,
              ),
            )
                : Container(
              width: 18.w,
              height: 18.h,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: AppColor.blackText, width: 2),
              ),
            ),
          ],
        ),
      ),

    );
  }
}

class CompleteProfileFourView extends StatefulWidget {
  const CompleteProfileFourView({super.key});

  @override
  State<CompleteProfileFourView> createState() =>
      _CompleteProfileFourViewState();
}

class _CompleteProfileFourViewState extends State<CompleteProfileFourView> {
  final currentStep = 4;
  final totalSteps = 9;

  final RxString selectedStatus = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.black,
        title: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              GestureDetector(
                onTap: () => Get.back(),
                child: Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child:
                  Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: AppColor.borderColors,width: 1)
                    ),
                    child: Center(
                      child: IconButton(
                        icon: Icon(Icons.arrow_back, color: AppColor.white, size: 15.w),
                        onPressed: () => Get.back(),
                      ),
                    ),
                  ),
                ),
              ),

              ProfileProgressBar(
                currentStep: currentStep,
                totalSteps: totalSteps,
              ),

              GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.only(left: 12.w),
                  child: Text(
                    'Skip',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Relationship Status',
                style: FontHelper.f24w500.copyWith(color: AppColor.white),
              ),
              5.heightSpace,
              Text(
                'Please select your gender for better preferences.',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              30.heightSpace,

              Obx(
                () => Column(
                  children: [
                    MartialStatusTile(
                      title: 'Single',
                      isSelected: selectedStatus.value == 'Single',
                      onTap: () => selectedStatus.value = 'Single',
                    ),
                    6.heightSpace,
                    MartialStatusTile(
                      title: 'Married',
                      isSelected: selectedStatus.value == 'Married',
                      onTap: () => selectedStatus.value = 'Married',
                    ),
                    6.heightSpace,

                    MartialStatusTile(
                      title: 'Separated',
                      isSelected: selectedStatus.value == 'Separated',
                      onTap: () => selectedStatus.value = 'Separated',
                    ),
                    6.heightSpace,
                    MartialStatusTile(
                      title: 'Not Disclosed',
                      isSelected: selectedStatus.value == 'Not Disclosed',
                      onTap: () => selectedStatus.value = 'Not Disclosed',
                    ),
                  ],
                ),
              ),

              const Spacer(),

              Obx(() {
                final isEnabled = selectedStatus.value.isNotEmpty;

                return PrimaryButton(
                  onTap: isEnabled ? () {
                    Get.to(CompleteProfileFiveView());

                  } : () {
                    Get.to(CompleteProfileFiveView());

                  },
                  width: double.infinity,
                  bgColor: isEnabled ? AppColor.white : AppColor.white70Color,
                  borderRadius: 30.0,
                  childWidget: Text(
                    'Next',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: isEnabled ? AppColor.black : AppColor.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }),

              30.heightSpace,
            ],
          ),
        ),
      ),
    );
  }
}
