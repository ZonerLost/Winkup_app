import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wink_up/core/configs/colors/app_colors.dart';
import 'package:wink_up/core/configs/font_style.dart';

class NotificationTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final String time;
  final String avatarText;
  final Color avatarColor;
  final Color? textColor;

  const NotificationTile({
    super.key,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.avatarText,
    required this.avatarColor,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 14.w),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.r),
        color: AppColor.white.withOpacity(0.05),
        border: Border.all(color: AppColor.white.withOpacity(0.05), width: 1.w),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [

          Container(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 12.5.h),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: avatarColor,
            ),
            child: SizedBox(
              height: 25.h,
              width: 20.w,
              child: Center(
                child: Text(
                  avatarText,
                  style: FontHelper.f16BoldStyle.copyWith(
                    color: textColor ?? AppColor.textGreen,
                  ),
                ),
              ),
            ),
          ),

          SizedBox(width:8.w),

          Expanded(
            child: SizedBox(
              width: 193.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: FontHelper.f14w500MediumStyle),
                  SizedBox(height: 4.h),
                  Text(
                    subtitle,
                    style: FontHelper.f12w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.70),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(
            width: 55.w,
            child: Align(
              alignment: Alignment.topRight,
              child: Text(
                time,
                style: FontHelper.f12w500MediumStyle.copyWith(
                  color: AppColor.white.withOpacity(0.50),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
