import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:wink_up/presentation/authentication/widgets/account_created_bottomsheet.dart';
import 'dart:async';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({super.key});

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordObscure = true.obs;
  final isConfirmPasswordObscure = true.obs;
  final isButtonEnabled = false.obs;

  @override
  void initState() {
    super.initState();
    passwordController.addListener(_validateButton);
    confirmPasswordController.addListener(_validateButton);
  }

  @override
  void dispose() {
    passwordController.removeListener(_validateButton);
    confirmPasswordController.removeListener(_validateButton);
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateButton() {
    final p1 = passwordController.text;
    final p2 = confirmPasswordController.text;

    final isValid =
        p1.isNotEmpty && p2.isNotEmpty && p1 == p2 && p1.length >= 6;

    isButtonEnabled.value = isValid;

    if (confirmPasswordController.text.isNotEmpty) {
      _formKey.currentState?.validate();
    }
  }

  String? _passwordValidator(String? p) {
    if (p == null || p.isEmpty) {
      return '⚠️ Password is required.';
    }
    if (p.length < 6) {
      return '⚠️ Password must be at least 6 characters.';
    }
    return null;
  }

  String? _confirmPasswordValidator(String? p) {
    if (p == null || p.isEmpty) {
      return '⚠️ Confirm password is required.';
    }
    if (p != passwordController.text) {
      return '⚠️ Passwords do not match.';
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
          child: Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColor.borderColors, width: 1),
            ),
            child: Center(
              child: IconButton(
                icon: Icon(Icons.arrow_back, color: AppColor.white, size: 15.w),
                onPressed: () => Get.back(),
              ),
            ),
          ),
        ),
        leadingWidth: 60.w,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.heightSpace,
                Text(
                  'Reset Password',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please reset your password and try not to share with anyone.',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white70Color,
                  ),
                ),
                40.heightSpace,

                Obx(
                      () => CustomFieldComponents(
                    controller: passwordController,
                    hint: 'Create password',
                    obscureText: isPasswordObscure.value,
                    suffixIconWidget: Image.asset(
                      isPasswordObscure.value
                          ? Assets.iconsLock
                          : Assets.iconsUnlock,                      width: 24.w, // proper size
                      height: 24.h,
                    ),
                    onSuffixIconTap: () => isPasswordObscure.toggle(),
                    onChanged: (v) => _validateButton(),
                  ),
                ),

                20.heightSpace,

                Obx(
                      () => CustomFieldComponents(
                    controller: confirmPasswordController,
                    hint: 'Confirm password',
                    obscureText: isConfirmPasswordObscure.value,
                    suffixIconWidget: Image.asset(
                      isConfirmPasswordObscure.value

                          ? Assets.iconsLock
                          : Assets.iconsUnlock,
                      width: 24.w,
                      height: 24.h,
                    ),
                    onSuffixIconTap: () => isConfirmPasswordObscure.toggle(),
                    onChanged: (v) => _validateButton(),
                  ),
                ),

                const Spacer(),

                Obx(() {
                  return PrimaryButton(
                    onTap: isButtonEnabled.value
                        ? () {
                      if (_formKey.currentState!.validate()) {}
                    }
                        : () {
                    },
                    width: double.infinity,
                    bgColor: AppColor.white,
                    borderRadius: 30.0,
                    childWidget: Text(
                      'Back to Login',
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
