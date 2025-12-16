import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:country_code_picker/country_code_picker.dart';
import 'package:wink_up/presentation/authentication/forgot_password_view.dart';
import 'package:wink_up/presentation/authentication/signup_view.dart';
import 'package:wink_up/presentation/authentication/verification_code_view.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';

class LoginView extends StatefulWidget {
  const LoginView({super.key});

  @override
  State<LoginView> createState() => _LoginViewState();
}

class _LoginViewState extends State<LoginView> {
  final _formKey = GlobalKey<FormState>();
  final phoneController = TextEditingController();

  final countryCode = RxString('+92');
  final isChecked = false.obs;
  final isButtonEnabled = false.obs;
  final phoneText = ''.obs;
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isPasswordObscure = true.obs;
  final isConfirmPasswordObscure = true.obs;

  void validateButton() {
    final isPhoneValid = phoneController.text.isNotEmpty && isChecked.value;
    final p1 = passwordController.text;
    final p2 = confirmPasswordController.text;
    final isPasswordValid =
        p1.isNotEmpty && p2.isNotEmpty && p1 == p2 && p1.length >= 6;

    isButtonEnabled.value = isPhoneValid || isPasswordValid;

    if (confirmPasswordController.text.isNotEmpty) {
      _formKey.currentState?.validate();
    }
  }

  @override
  void initState() {
    super.initState();
    phoneController.addListener(() {
      phoneText.value = phoneController.text;
      validateButton();
    });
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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.heightSpace,
                Text(
                  'Login to your Account',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please enter the credentials to get started.',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white70Color,
                  ),
                ),
                40.heightSpace,
                Row(
                  children: [
                    SizedBox(
                      width: 95.w,
                      height: 52.h,
                      child: Container(
                        decoration: BoxDecoration(
                          color: AppColor.black,
                          borderRadius: BorderRadius.circular(12.r),
                          border: Border.all(
                            color: AppColor.white.withOpacity(0.05),
                          ),
                        ),
                        child: CountryCodePicker(
                          onChanged: (c) =>
                              countryCode.value = c.dialCode ?? '+92',
                          initialSelection: 'PK',
                          showDropDownButton: true,
                          showFlag: true,
                          flagWidth: 20.w,
                          textStyle: TextStyle(color: Colors.white),
                          dialogBackgroundColor: AppColor.black,
                          searchStyle: TextStyle(color: Colors.white),
                          builder: (CountryCode? code) {
                            return Row(
                              children: [
                                SizedBox(width: 8.w),
                                ClipOval(
                                  child: Image.asset(
                                    code!.flagUri!,
                                    package: 'country_code_picker',
                                    width: 20.w,
                                    height: 20.w,
                                    fit: BoxFit.cover,
                                  ),
                                ),

                                SizedBox(width: 8.w),

                                Text(
                                  code.dialCode ?? '+92',
                                  style: FontHelper.f16w500MediumStyle,
                                ),

                                // Spacer(),
                                Icon(
                                  Icons.arrow_drop_down,
                                  color: Colors.white,
                                ),
                              ],
                            );
                          },
                        ),
                      ),
                    ),
                    8.widthSpace,
                    Expanded(
                      child: Container(
                        height: 52.h,
                        decoration: BoxDecoration(
                          color: AppColor.black,
                          borderRadius: BorderRadius.circular(10),

                          border: Border.all(
                            color: AppColor.white.withOpacity(0.05),
                          ),
                        ),
                        child: Stack(
                          alignment: Alignment.centerRight,
                          children: [
                            TextFormField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              style: TextStyle(color: AppColor.white),
                              textAlign: TextAlign.left,
                              decoration: InputDecoration(
                                hintText: 'phone number',
                                hintStyle: TextStyle(color: AppColor.lightText),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(
                                  horizontal: 15.w,
                                ),
                              ),
                            ),
                            Obx(() {
                              final isFilled = phoneText.value.isNotEmpty;
                              return Padding(
                                padding: EdgeInsets.only(right: 10.w),
                                child: Image.asset(
                                  isFilled
                                      ? Assets.iconsDone
                                      : Assets.iconsPhone,
                                  width: 20.w,
                                ),
                              );
                            }),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                8.heightSpace,
                Obx(
                  () => CustomFieldComponents(

                    controller: confirmPasswordController,
                    // hint: 'Confirm password',
                    hintText: "Password",
                    obscureText: isConfirmPasswordObscure.value,
                    suffixIconWidget: Image.asset(
                      isConfirmPasswordObscure.value
                          ? Assets.iconsLock
                          : Assets.iconsUnlock,
                      width: 24.w,
                      height: 24.h,
                    ),
                    onSuffixIconTap: () => isConfirmPasswordObscure.toggle(),
                    onChanged: (v) => validateButton(),

                  ),
                ),
                12.heightSpace,
                Align(
                  alignment: Alignment.centerRight,
                  child: GestureDetector(
                    onTap: () {
                      Get.to(ForgotPasswordView());
                    },
                    child: Text(
                      "Forgot Password?",
                      style: FontHelper.f16w500MediumStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
                150.heightSpace,

                Row(
                  children: [
                    Obx(
                      () => Checkbox(
                        value: isChecked.value,
                        onChanged: (v) {
                          isChecked.value = v ?? false;
                          validateButton();
                        },
                        activeColor: AppColor.white,
                        checkColor: AppColor.black,
                        side: BorderSide(
                          color: AppColor.borderColors,
                          width: 1.5,
                        ),
                      ),
                    ),
                    Text(
                      "Remember Me",
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                  ],
                ),

                16.heightSpace,

                PrimaryButton(
                  onTap: () {
                    Get.to(VerificationCodeView());
                  },
                  width: double.infinity,
                  bgColor: AppColor.blackText,
                  borderRadius: 100.r,
                  childWidget: Text(
                    'Continue',
                    style: FontHelper.f16w500MediumStyle,
                  ),
                ),

                20.heightSpace,
                Row(
                  children: [
                    Expanded(
                      child: Divider(
                        color: AppColor.borderColors,
                        thickness: 1,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Text(
                        'or sign in',
                        style: TextStyle(color: AppColor.white),
                      ),
                    ),
                    Expanded(
                      child: Divider(
                        color: AppColor.borderColors,
                        thickness: 1,
                      ),
                    ),
                  ],
                ),

                20.heightSpace,

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    PrimaryButton(
                      onTap: () {},
                      width: 100.w,
                      borderRadius: 30.0,
                      bgColor: AppColor.black,
                      borderColor: AppColor.borderColors,
                      childWidget: Image.asset(Assets.iconsGoogle, width: 30.w),
                    ),
                    50.widthSpace,
                    PrimaryButton(
                      onTap: () {},
                      width: 100.w,
                      bgColor: AppColor.black,
                      borderRadius: 30.0,
                      borderColor: AppColor.borderColors,
                      childWidget: Image.asset(Assets.iconsApple, width: 30.w),
                    ),
                  ],
                ),

                20.heightSpace,

                Center(
                  child: GestureDetector(
                    onTap: () {
                      Get.to(SignUpView());
                    },
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Dont have an Account? ",
                            style: FontHelper.defaultTextStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          TextSpan(
                            text: "Create Account",
                            style: FontHelper.defaultTextStyle.copyWith(
                              color: AppColor.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                30.heightSpace,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
