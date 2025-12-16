import 'package:country_code_picker/country_code_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';
import 'package:wink_up/presentation/authentication/verification_code_view.dart';
import 'package:wink_up/presentation/authentication/widgets/account_created_bottomsheet.dart';
import 'dart:async';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';

class ForgotPasswordView extends StatefulWidget {
  const ForgotPasswordView({super.key});

  @override
  State<ForgotPasswordView> createState() => _ForgotPasswordViewState();
}

class _ForgotPasswordViewState extends State<ForgotPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final countryCode = RxString('+92');
  final phoneController = TextEditingController();
  final phoneText = ''.obs;

  final isButtonEnabled = false.obs;

  void validateButton() {
    isButtonEnabled.value = phoneController.text.isNotEmpty;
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
  void dispose() {
    phoneController.dispose();
    super.dispose();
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
                  'Forgot Password',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                5.heightSpace,
                Text(
                  'Please enter the phone number you used while registration.',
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
                          border: Border.all(color: AppColor.borderColors),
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

                const Spacer(),

                PrimaryButton(
                  onTap: () {
                    Get.to(VerificationCodeView());
                  },
                  width: double.infinity,
                  bgColor: AppColor.white,
                  borderRadius: 100.r,
                  childWidget: Text(
                    'Continue',
                    style: FontHelper.f16w500MediumStyle.copyWith(
                      color: AppColor.black,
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
