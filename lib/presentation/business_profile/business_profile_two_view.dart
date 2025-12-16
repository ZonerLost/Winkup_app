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

class ProfileProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProfileProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 2,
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

class BusinessProfileTwoView extends StatefulWidget {
  const BusinessProfileTwoView({super.key});

  @override
  State<BusinessProfileTwoView> createState() => _BusinessProfileTwoViewState();
}

class _BusinessProfileTwoViewState extends State<BusinessProfileTwoView> {
  final _formKey = GlobalKey<FormState>();

  final businessNameController = TextEditingController();
  final websiteController = TextEditingController();
  final aboutController = TextEditingController();
  final missionController = TextEditingController();

  final currentStep = 2;
  final totalSteps = 2;

  final isButtonEnabled = true.obs;

  @override
  void initState() {
    super.initState();
    businessNameController.addListener(_validateButton);
    websiteController.addListener(_validateButton);
    aboutController.addListener(_validateButton);
    missionController.addListener(_validateButton);
    _validateButton();
  }

  @override
  void dispose() {
    businessNameController.dispose();
    websiteController.dispose();
    aboutController.dispose();
    missionController.dispose();
    super.dispose();
  }

  void _validateButton() {
    final isValid =
        businessNameController.text.isNotEmpty &&
            websiteController.text.isNotEmpty &&
            aboutController.text.isNotEmpty &&
            missionController.text.isNotEmpty ;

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
                  'Business Information',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please add your business details so people can recognize you.',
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
                          controller: businessNameController,
                          hint: 'Business Name',
                          validator: _requiredValidator,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: websiteController,
                          hint: 'Website',
                          validator: _requiredValidator,
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: aboutController,
                          hint: 'About Us',
                          validator: _requiredValidator,
                          onChanged: (v) => _validateButton(),
                        ),
                        20.heightSpace,

                        CustomFieldComponents(
                          controller: missionController,
                          hint: 'Mission & Vision',
                          validator: _requiredValidator,
                          keyboardType: TextInputType.multiline,
                          inputFormatters: [
                            LengthLimitingTextInputFormatter(200),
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
                        : () {},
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
