import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/presentation/profile_view/widgets/location_bottomsheet.dart';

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

class BusinessProfileOneView extends StatefulWidget {
  const BusinessProfileOneView({super.key});

  @override
  State<BusinessProfileOneView> createState() => _BusinessProfileOneViewState();
}

class _BusinessProfileOneViewState extends State<BusinessProfileOneView> {
  TextEditingController qrController = TextEditingController();
  final currentStep = 1;
  final totalSteps = 2;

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
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SingleChildScrollView(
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

                      Container(
                        width: double.infinity,
                        height: 122.h,
                        margin: EdgeInsets.symmetric(vertical: 12.h),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.blackText),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.iconsBPerson,
                              width: 42.5.w,
                              height: 42.5.h,
                            ),
                            8.heightSpace,
                            Text(
                              'Upload Business Logo',
                              style: FontHelper.regularStyle.copyWith(color: AppColor.white),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        height: 122.h,
                        margin: EdgeInsets.symmetric(vertical: 12.h),
                        padding: EdgeInsets.symmetric(horizontal: 20.w),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.blackText),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.iconsBCamera,
                              width: 42.5.w,
                              height: 42.5.h,
                            ),
                            8.heightSpace,
                            Text(
                              'Upload Pitch Video',
                              style: FontHelper.regularStyle.copyWith(color: AppColor.white),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        margin: EdgeInsets.symmetric(vertical: 12.h),
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
                        decoration: BoxDecoration(
                          border: Border.all(color: AppColor.blackText),
                          borderRadius: BorderRadius.circular(15.r),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              Assets.iconsBPerson,
                              width: 42.5.w,
                              height: 42.5.h,
                            ),
                            8.heightSpace,
                            Text(
                              'Upload Business Card',
                              style: FontHelper.regularStyle.copyWith(color: AppColor.white),
                              textAlign: TextAlign.center,
                            ),
                            5.heightSpace,
                            Text(
                              'You can also create a QR code and paste the link here.',
                              style: FontHelper.regularStyle.copyWith(color: AppColor.white,fontSize: 12.sp),
                              textAlign: TextAlign.center,

                            ),
                            10.heightSpace,
                            CustomFieldComponents(
                              controller: qrController,
                              hint: 'QR code link here',
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),


              PrimaryButton(
                onTap: () {
                  showLocationSheet();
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
              ),
              30.heightSpace,
            ],
          ),
        ),
      ),
    );
  }
}
