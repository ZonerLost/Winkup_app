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
import 'complete_profile_two_view.dart';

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

    return Row(
      children: [
        Expanded(
          child: Center(
            child: SizedBox(
              width: 200.w,
              child: LinearProgressIndicator(
                borderRadius: BorderRadius.circular(30.r),
                value: currentStep / totalSteps,
                minHeight: 8.h,
                backgroundColor: AppColor.blackText,
                valueColor: AlwaysStoppedAnimation<Color>(AppColor.white),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class CompleteProfileOneView extends StatefulWidget {
  const CompleteProfileOneView({super.key});

  @override
  State<CompleteProfileOneView> createState() => _CompleteProfileOneViewState();
}

class _CompleteProfileOneViewState extends State<CompleteProfileOneView> {
  final _formKey = GlobalKey<FormState>();

  final fullNameController = TextEditingController();
  final emailController = TextEditingController();
  final studiesController = TextEditingController();
  final bioController = TextEditingController();
  final aboutMeController = TextEditingController();

  final currentStep = 1;
  final totalSteps = 9;

  final isButtonEnabled = true.obs;

  @override
  void initState() {
    super.initState();
    fullNameController.addListener(_validateButton);
    emailController.addListener(_validateButton);
    studiesController.addListener(_validateButton);
    bioController.addListener(_validateButton);
    aboutMeController.addListener(_validateButton);
    _validateButton();
  }

  @override
  void dispose() {
    fullNameController.dispose();
    emailController.dispose();
    studiesController.dispose();
    bioController.dispose();
    aboutMeController.dispose();
    super.dispose();
  }

  void _validateButton() {
    final isValid =
        fullNameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        studiesController.text.isNotEmpty &&
        bioController.text.isNotEmpty &&
        aboutMeController.text.isNotEmpty;

    isButtonEnabled.value = isValid;
  }

  String? _requiredValidator(String? p) {
    if (p == null || p.isEmpty) {
      return '⚠️ This field is required.';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        backgroundColor: AppColor.black,
        leading: Padding(
          padding: EdgeInsets.only(left: 10.w),
          child: GestureDetector(
            onTap: () => Get.back(),
            child: Padding(
              padding: EdgeInsets.only(right: 12.w),
              child: Container(
                width: 48.w,
                height: 48.h,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.borderColors, width: 1),
                ),
                child: Center(
                  child: IconButton(
                    icon: Icon(
                      Icons.arrow_back,
                      color: AppColor.white,
                      size: 15.w,
                    ),
                    onPressed: () => Get.back(),
                  ),
                ),
              ),
            ),
          ),
        ),

        title: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: ProfileProgressBar(
            currentStep: currentStep,
            totalSteps: totalSteps,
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
                  'Personal Information',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please enter the personal information for matching the person.',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                    fontSize: 14.sp,
                  ),
                ),
                30.heightSpace,

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomFieldComponents(
                          controller: fullNameController,
                          hint: 'Full Name',
                          validator: _requiredValidator,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: emailController,
                          hint: 'Email address',
                          validator: _requiredValidator,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: studiesController,
                          hint: 'Studies',
                          validator: _requiredValidator,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: bioController,
                          hint: 'Biography',
                          validator: _requiredValidator,
                          keyboardType: TextInputType.multiline,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(200),
                          ],
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: aboutMeController,
                          hint: 'About me',

                          validator: _requiredValidator,
                          keyboardType: TextInputType.multiline,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(500),
                          ],
                          onChanged: (v) => _validateButton(),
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
                            if (_formKey.currentState!.validate()) {}
                          }
                        : () {
                            Get.to(CompleteProfileTwoView());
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
