import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';
import 'complete_profile_six_view.dart';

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

class CompleteProfileFiveView extends StatefulWidget {
  const CompleteProfileFiveView({super.key});

  @override
  State<CompleteProfileFiveView> createState() =>
      _CompleteProfileFiveViewState();
}

class _CompleteProfileFiveViewState extends State<CompleteProfileFiveView> {
  final TextEditingController professionController = TextEditingController();
  final currentStep = 5;
  final totalSteps = 9;

  final isButtonEnabled = false.obs;

  @override
  void initState() {
    super.initState();
    professionController.addListener(_validateButton);
  }

  @override
  void dispose() {
    professionController.dispose();
    super.dispose();
  }

  void _validateButton() {
    isButtonEnabled.value = professionController.text.isNotEmpty;
  }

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
                'Profession',
                style: FontHelper.f24w500.copyWith(color: AppColor.white),
              ),
              5.heightSpace,
              Text(
                'Please enter your profession.',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              30.heightSpace,

              CustomFieldComponents(
                controller: professionController,
                hint: 'Profession',
                onChanged: (v) => _validateButton(),
              ),

              const Spacer(),

              Obx(() {
                final enabled = isButtonEnabled.value;

                return PrimaryButton(
                  onTap: enabled ? () {
                    Get.to(CompleteProfileSixView());

                  } : () {
                    Get.to(CompleteProfileSixView());

                  },
                  width: double.infinity,
                  bgColor: enabled ? AppColor.white : AppColor.blackText,
                  borderRadius: 30.0,
                  childWidget: Text(
                    'Next',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: enabled ? AppColor.black : AppColor.white,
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

