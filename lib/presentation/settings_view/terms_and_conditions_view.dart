import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({super.key});

  @override
  Widget build(BuildContext context) {
    const String lastUpdated = 'Dec 23, 2035';
    const String dummyIntroduction =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.';
    const String dummyParagraph =
        'Duis aute irure dolor in reprehenderit in voluptate velit esse cillum dolore eu fugiat nulla pariatur.';
    const String dummyLongText =
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua. Ut enim ad minim veniam, quis nostrud exercitation ullamco laboris nisi ut aliquip ex ea commodo consequat.';

    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.black,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            Padding(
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

            12.widthSpace,

            Text(
                'Terms and Conditions',
                style: FontHelper.defaultTextStyle
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Last updated $lastUpdated',
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.white.withOpacity(0.6),
                height: 1.5,
              ),
            ),

            4.heightSpace,

            _buildSection(
              title: 'Introduction',
              content: [
                dummyIntroduction,
                dummyParagraph,
                dummyParagraph,
              ],
            ),

            12.heightSpace,

            _buildSection(
              title: 'Introduction',
              content: [
                dummyLongText,
                dummyParagraph,
                dummyParagraph,
                dummyParagraph,
              ],
            ),

            40.heightSpace,
          ],
        ),
      ),
    );
  }

  Widget _buildSection({required String title, required List<String> content}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Title
        Text(
            title,
            style: FontHelper.f18BoldStyle
        ),

        4.heightSpace,

        ...content.map((paragraph) => Padding(
          padding: EdgeInsets.only(bottom: 20.h),
          child: Text(
            paragraph,
            style: FontHelper.f14w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
              height: 1.5,
            ),
          ),
        )).toList(),
      ],
    );
  }
}