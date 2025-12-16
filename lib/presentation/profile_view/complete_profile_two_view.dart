import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';
import '../profile_match/widgets/filter_bottomsheet.dart';
import 'complete_profile_three_view.dart';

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
            valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
          ),
        ),
      ),
    );
  }
}


class CompleteProfileTwoView extends StatefulWidget {
  const CompleteProfileTwoView({super.key});

  @override
  State<CompleteProfileTwoView> createState() => _CompleteProfileTwoViewState();
}

class _CompleteProfileTwoViewState extends State<CompleteProfileTwoView> {
  final _formKey = GlobalKey<FormState>();
  final dateOfBirthController = TextEditingController(text: 'Oct 20, 1999');



  final currentStep = 2;
  final totalSteps = 9;

  final isButtonEnabled = true.obs;

  @override
  void initState() {
    super.initState();
    dateOfBirthController.addListener(_validateButton);
    _validateButton();
  }


  @override
  void dispose() {
    dateOfBirthController.dispose();
    super.dispose();
  }

  void _validateButton() {
    final isValid =
        dateOfBirthController.text.isNotEmpty;

    isButtonEnabled.value = isValid;
  }

  String? _requiredValidator(String? p) {
    if (p == null || p.isEmpty) {
      return '⚠️ This field is required.';
    }
    return null;
  }

  Future<void> _selectDate(BuildContext context) async {
    final now = DateTime.now();
    final eighteenYearsAgo = DateTime(now.year - 18, now.month, now.day);

    DateTime? initialDate = dateOfBirthController.text.isNotEmpty
        ? DateFormat('MMM d, yyyy').parse(dateOfBirthController.text)
        : eighteenYearsAgo;

    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1900),
      lastDate: eighteenYearsAgo,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: ThemeData.dark().copyWith(
              colorScheme: ColorScheme.dark(
                primary: AppColor.white,
                onPrimary: AppColor.black,
                surface: AppColor.black,
                onSurface: AppColor.white,
              ),
              dialogBackgroundColor: AppColor.black,
              textButtonTheme: TextButtonThemeData(
                style: TextButton.styleFrom(
                  foregroundColor: AppColor.white,
                ),
              ),
              textTheme: TextTheme(
                titleLarge: FontHelper.f24w500.copyWith(color: AppColor.white),
                bodyLarge: FontHelper.defaultTextStyle.copyWith(color: AppColor.white),
                labelLarge: FontHelper.defaultTextStyle.copyWith(color: AppColor.white),
              )
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      dateOfBirthController.text = DateFormat('MMM d, yyyy').format(picked);
      _validateButton();
      _formKey.currentState?.validate();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        backgroundColor: AppColor.black,
        automaticallyImplyLeading: false,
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
                onTap: () {
                  Get.snackbar('Skipped', 'You have skipped this step');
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
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Date of Birth',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please select your gender for better preferences.',
                  style: FontHelper.f14w400Regular.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                  ),
                ),
                30.heightSpace,

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFieldComponents(
                          controller: dateOfBirthController,
                          hint: 'Date of Birth',
                          validator: _requiredValidator,
                          enabled: true,
                          onTap: () => _selectDate(context),
                          suffixIconWidget: const Icon(
                            Icons.calendar_month,
                            color: AppColor.white, // Calendar icon color
                          ),
                          onSuffixIconTap: () => _selectDate(context),
                        ),

                        20.heightSpace,
                      ],
                    ),
                  ),
                ),

                Obx(() {
                  return PrimaryButton(
                    onTap: isButtonEnabled.value
                        ? () {
                      if (_formKey.currentState!.validate()) {
                        Get.to(CompleteProfileThreeView());
                      }
                    }
                        : () {
                      Get.to(CompleteProfileThreeView());

                    },
                    width: double.infinity,
                    bgColor: AppColor.white,
                    borderRadius: 30.0,
                    childWidget: Text(
                      'Next',
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: AppColor.black,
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
      ),
    );
  }
}

