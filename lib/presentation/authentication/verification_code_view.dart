import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import 'package:pinput/pinput.dart';

import 'create_password_view.dart';


class VerificationCodeView extends StatefulWidget {
  final String phoneNumber;
  final String countryCode;

  const VerificationCodeView({
    super.key,
    this.phoneNumber = '345xxxxxx12',
    this.countryCode = '+92',
  });

  @override
  State<VerificationCodeView> createState() => _VerificationCodeViewState();
}

class _VerificationCodeViewState extends State<VerificationCodeView> {
  final _otpFormKey = GlobalKey<FormState>();
  final _otpController = TextEditingController();
  final otpLength = 5;

  // Timer related state
  final isResendActive = false.obs;
  final countdownSeconds = 59.obs;
  late final Rx<Duration> duration;
  late final Timer? timer;

  final isButtonEnabled = false.obs;

  @override
  void initState() {
    super.initState();
    _otpController.addListener(_checkOtpInput);
    startTimer();
  }

  @override
  void dispose() {
    _otpController.removeListener(_checkOtpInput);
    _otpController.dispose();
    timer?.cancel();
    super.dispose();
  }

  void startTimer() {
    countdownSeconds.value = 59;
    isResendActive.value = false;

    timer = Timer.periodic(const Duration(seconds: 1), (Timer t) {
      if (countdownSeconds.value <= 0) {
        t.cancel();
        isResendActive.value = true;
      } else {
        countdownSeconds.value--;
      }
    });
  }

  void _checkOtpInput() {
    isButtonEnabled.value = _otpController.text.length == otpLength;
  }

  @override
  Widget build(BuildContext context) {
    final focusedPinTheme = PinTheme(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColor.white, width: 2),
          color: AppColor.white.withOpacity(0.10),
        ),
        textStyle: FontHelper.f24w500.copyWith(color: AppColor.white)
    );

    final defaultPinTheme = PinTheme(
        width: 60.w,
        height: 60.h,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: AppColor.lightText, width: 1),
          color: AppColor.white.withOpacity(0.10),        ),
        textStyle: FontHelper.f24w500.copyWith(color: AppColor.white)
    );

    final submittedPinTheme = defaultPinTheme.copyWith(
      decoration: defaultPinTheme.decoration!.copyWith(
        border: Border.all(color: AppColor.white70Color),
      ),
    );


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
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: _otpFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                20.heightSpace,
                Text(
                  'Verification Code',
                  style: FontHelper.f24w500.copyWith(color: AppColor.white),
                ),
                10.heightSpace,
                RichText(
                  text: TextSpan(
                    text: 'We have sent a verification code on this phone number\n',
                    style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white70Color),
                    children: [
                      TextSpan(
                        text: '${widget.countryCode}**********',
                        style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white70Color),
                      ),
                    ],
                  ),
                ),
                16.heightSpace,

                Center(
                  child: Pinput(
                    length: otpLength,
                    controller: _otpController,
                    defaultPinTheme: defaultPinTheme,
                    focusedPinTheme: focusedPinTheme,
                    submittedPinTheme: submittedPinTheme,
                    errorPinTheme: defaultPinTheme.copyDecorationWith(
                      border: Border.all(color: AppColor.borderColors),
                    ),
                    onCompleted: (pin) {
                      _otpFormKey.currentState?.validate();
                    },
                    validator: (s) {
                      if (s == null || s.length != otpLength) {
                        return '';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.number,
                    obscureText: false,
                    showCursor: true,
                  ),
                ),

                212.heightSpace,

                Center(
                  child: Obx(() {
                    return RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text: "Didn't receive code ",
                            style: FontHelper.f16w500MediumStyle.copyWith(color: AppColor.white),
                          ),
                          TextSpan(
                            text: isResendActive.value
                                ? 'Resend'
                                : '00:${countdownSeconds.value.toString().padLeft(2, '0')}',
                            style: FontHelper.f16w500MediumStyle.copyWith(
                              color: isResendActive.value ? AppColor.white : AppColor.lightText,
                              decoration: isResendActive.value ? TextDecoration.underline : TextDecoration.none,
                            ),
                            recognizer: isResendActive.value
                                ? (TapGestureRecognizer()..onTap = startTimer)
                                : null,
                          ),
                        ],
                      ),
                    );
                  }),
                ),

                16.heightSpace,

                Obx(() {
                  Color bgColor = isButtonEnabled.value ? AppColor.white : AppColor.blackText;
                  Color textColor = isButtonEnabled.value ? AppColor.black : AppColor.white;

                  return PrimaryButton(
                    onTap: isButtonEnabled.value
                        ? () {
                      if (_otpFormKey.currentState!.validate()) {
                        Get.to(CreatePasswordView());

                      }
                    }
                        : () {

                      Get.to(CreatePasswordView());
                    },
                    height: 56.h,
                    width: double.infinity,
                    bgColor: bgColor,
                    borderRadius: 30.0,
                    childWidget: Text(
                      'Continue',
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }),


              ],
            ),
          ),
        ),
      ),
    );
  }
}