import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../../core/configs/colors/app_colors.dart';
import '../../../core/configs/font_style.dart';
import '../../../core/global_components/primary_button.dart';
import '../../../core/utils/extensions.dart';

class ReportReasonChip extends StatelessWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const ReportReasonChip({
    super.key,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color borderColor = isSelected
        ? AppColor.white
        : AppColor.borderColors;
    final Color bgColor = isSelected
        ? AppColor.blackText
        : AppColor.white.withOpacity(0.05);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
        padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(10.r),
          border: Border.all(color: borderColor, width: 1.0),
        ),
        child: Text(
          label,
          style: FontHelper.defaultTextStyle.copyWith(
            color: AppColor.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class ReportUserBottomSheet extends StatefulWidget {
  const ReportUserBottomSheet({super.key});

  @override
  State<ReportUserBottomSheet> createState() => _ReportUserBottomSheetState();
}

class _ReportUserBottomSheetState extends State<ReportUserBottomSheet> {
  final List<String> _reportReasons = [
    'Fake Profile / Catfishing',
    'Spam or Scamming',
    'Inappropriate Photos or Content',
    'Impersonation',
    'Underage User',
    'Hate Speech',
    'Others',
  ];

  String? _selectedReason;

  void _selectReason(String reason) {
    setState(() {
      if (_selectedReason == reason) {
        _selectedReason = null;
      } else {
        _selectedReason = reason;
      }
    });
  }

  void _confirmReport() {
    // Add logic here to handle the report action, e.g.,
    // if (_selectedReason != null) {
    //   print('Reporting with reason: $_selectedReason');
    //   Get.back(); // Close the bottom sheet
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(20.r)),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 20.h,
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Get.back(),
                    child: Icon(
                      Icons.arrow_back,
                      color: AppColor.white,
                      size: 20.w,
                    ),
                  ),
                  20.widthSpace,
                  Text(
                    'Back',
                    style: FontHelper.f14w500MediumStyle.copyWith(
                      color: AppColor.white,
                    ),
                  ),
                ],
              ),

              20.heightSpace,

              Center(
                child: Text(
                  'Report User ',
                  style: FontHelper.f20w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                    fontWeight: FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              4.heightSpace,
              Center(
                child: Text(
                  'Please select the reasons so we can take the legal actions against the user.',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              30.heightSpace,

              Wrap(
                alignment: WrapAlignment.start,
                spacing: 5.w,
                runSpacing: 5.h,
                children: _reportReasons.map((reason) {
                  return ReportReasonChip(
                    label: reason,
                    isSelected: _selectedReason == reason,
                    onTap: () => _selectReason(reason),
                  );
                }).toList(),
              ),

              30.heightSpace,

              PrimaryButton(
                // onTap: _selectedReason != null ? _confirmReport : null,
                onTap: () {},
                width: double.infinity,
                height: 56.h,
                bgColor: AppColor.white,
                borderRadius: 30.0,
                childWidget: Text(
                  'Confirm',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color:  AppColor.black,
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
