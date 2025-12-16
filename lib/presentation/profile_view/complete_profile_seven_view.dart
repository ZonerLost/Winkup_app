import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import 'complete_profile_eight_view.dart';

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


class GoalChip extends StatelessWidget {
  final String label;
  final VoidCallback onDeleted;

  const GoalChip({
    super.key,
    required this.label,
    required this.onDeleted,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 10.w, bottom: 10.h),
      padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.circular(10.r),
        border: Border.all(color: AppColor.blackText, width: 1.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: FontHelper.defaultTextStyle.copyWith(
              color: AppColor.white,
              fontSize: 14.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          5.widthSpace,
          GestureDetector(
            onTap: onDeleted,
            child: Icon(
              Icons.close,
              size: 16.w,
              color: AppColor.white,
            ),
          ),
        ],
      ),
    );
  }
}


class CompleteProfileSevenView extends StatefulWidget {
  const CompleteProfileSevenView({super.key});

  @override
  State<CompleteProfileSevenView> createState() => _CompleteProfileSevenViewState();
}

class _CompleteProfileSevenViewState extends State<CompleteProfileSevenView> {
  final currentStep = 7;
  final totalSteps = 9;

  final TextEditingController _goalController = TextEditingController();

  final RxList<String> _goals = <String>[
    'Getting Married',
    'Rolex',
    'Cruise Trip',
    'Travel the World',
    'Successful Company',
    'Buy a Home',
  ].obs;

  @override
  void dispose() {
    _goalController.dispose();
    super.dispose();
  }

  void _addGoal(String goal) {
    final trimmedGoal = goal.trim();
    if (trimmedGoal.isNotEmpty && !_goals.contains(trimmedGoal)) {
      _goals.add(trimmedGoal);
      _goalController.clear();
    }
  }

  void _removeGoal(int index) {
    if (index >= 0 && index < _goals.length) {
      _goals.removeAt(index);
    }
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

              // Skip Button
              GestureDetector(
                onTap: () {
                },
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
                'Your Goals',
                style: FontHelper.f24w500.copyWith(color: AppColor.white),
              ),
              5.heightSpace,
              Text(
                'Select all that match your goals. These help us find people who fit your world.',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              30.heightSpace,

              CustomFieldComponents(
                controller: _goalController,
                hint: 'Add Goals',
                onChanged: (value) => _addGoal(value),
              ),

              30.heightSpace,

              Obx(() => Wrap(
                spacing: 8.w,
                runSpacing: 8.h,
                children: List.generate(_goals.length, (index) {
                  return GoalChip(
                    label: _goals[index],
                    onDeleted: () => _removeGoal(index),
                  );
                }),
              )),

              const Spacer(),

              Obx(() {
                final isEnabled = _goals.isNotEmpty;
                Color bgColor = isEnabled ? AppColor.white : AppColor.borderColors;
                Color textColor = isEnabled ? AppColor.black : AppColor.white;

                return PrimaryButton(
                  onTap: isEnabled
                      ? () {
                    Get.to(CompleteProfileEightView());

                  }
                      : () {
                    Get.to(CompleteProfileEightView());

                  },
                  width: double.infinity,
                  bgColor: bgColor,
                  borderRadius: 30.0,
                  childWidget: Text(
                    'Next',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: textColor,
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