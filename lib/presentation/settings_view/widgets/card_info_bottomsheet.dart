import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/presentation/settings_view/subscription_view.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import '../../../generated/assets.dart';

void showCardInfoBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: const _CardInfoContent(),
      );
    },
  );
}

class _CardInfoContent extends StatelessWidget {
  const _CardInfoContent();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 10.h),
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25.r),
          topRight: Radius.circular(25.r),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Container(
              width: 40.w,
              height: 4.h,
              decoration: BoxDecoration(
                color: AppColor.white.withOpacity(0.3),
                borderRadius: BorderRadius.circular(2.r),
              ),
            ),
          ),
          20.heightSpace,

          // Main Content Area
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Get.back(),
                      child: Padding(
                        padding: EdgeInsets.only(right: 12.w),
                        child: Icon(
                          Icons.arrow_back,
                          color: AppColor.white,
                          size: 20.w,
                        ),
                      ),
                    ),
                    Text(
                      'Back',
                      style: FontHelper.f14w500MediumStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                  ],
                ),

                30.heightSpace,
                Center(
                  child: Text(
                    'Enter Card Information',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
                Text(
                  'Please enter the card information mention on your debit or credit card.',
                  style: FontHelper.f14w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),

                30.heightSpace,

                _buildLabel('Card Number'),
                _buildCardNumberField(),

                20.heightSpace,

                _buildLabel('Card Holder Name'),
                _buildTextField(hint: 'e.g. kevin backer', isCardName: true),

                20.heightSpace,

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('Expiry Date'),
                          _buildTextField(hint: 'MM/YYYY'),
                        ],
                      ),
                    ),
                    20.widthSpace,
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildLabel('CVV'),
                          _buildTextField(hint: 'e.g. 123'),
                        ],
                      ),
                    ),
                  ],
                ),

                40.heightSpace,
              ],
            ),
          ),

          Container(
            padding: EdgeInsets.only(left: 20.w, right: 20.w, bottom: 30.h),
            width: double.infinity,
            child: PrimaryButton(
              height: 56.h,
              onTap: () {
                Get.to(SubscriptionView());
              },
              bgColor: AppColor.white,
              borderRadius: 30.r,
              childWidget: Text(
                "Confirm",
                style: FontHelper.f16w500MediumStyle.copyWith(
                  color: AppColor.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Text(
        text,
        style: FontHelper.f12w500MediumStyle.copyWith(
          color: AppColor.white,

        ),
      ),
    );
  }

  Widget _buildTextField({required String hint, bool isCardName = false}) {
    return TextField(
      style: FontHelper.defaultTextStyle.copyWith(
        color: AppColor.white,
        fontSize: 14.sp,
      ),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: FontHelper.defaultTextStyle.copyWith(
          color: AppColor.white.withOpacity(0.5),
          fontSize: 14.sp,
        ),
        filled: true,
        fillColor: AppColor.black,
        contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.white.withOpacity(0.05), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.white, width: 1),
        ),
      ),
    );
  }

  Widget _buildCardNumberField() {
    return TextField(
      style: FontHelper.defaultTextStyle.copyWith(
        color: AppColor.white,
        fontSize: 14.sp,
      ),
      decoration: InputDecoration(
        hintText: '**** **** **** *',
        hintStyle: FontHelper.defaultTextStyle.copyWith(
          color: AppColor.white.withOpacity(0.5),
          fontSize: 14.sp,
        ),
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: 12.w),
          child: Image.asset(Assets.iconsMastercard, width: 30.w, height: 30.w),
        ),
        suffixIconConstraints: BoxConstraints(maxHeight: 30.w, maxWidth: 45.w),
        filled: true,
        fillColor: AppColor.black,
        contentPadding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 12.w),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.white.withOpacity(0.05), width: 1),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.white.withOpacity(0.05), width: 1),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10.r),
          borderSide: BorderSide(color: AppColor.white.withOpacity(0.05), width: 1),
        ),
      ),
    );
  }
}
