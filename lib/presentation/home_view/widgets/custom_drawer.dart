import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/configs/font_style.dart';
import '../../../core/utils/extensions.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  final List<String> categories = const [
    "Night Clubs",
    "Festivals",
    "Restaurants & Bars",
    "Hotels",
    "School & Uni",
    "Co-Work Space",
    "Hospitals",
    "Airports",
  ];

  @override
  Widget build(BuildContext context) {

    final double drawerWidth = 270.w;

    return SizedBox(
      width: drawerWidth,
      child: Drawer(
        backgroundColor: AppColor.black,
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 10.h, left: 10.w, bottom: 20.h),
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
                    10.widthSpace,
                    // Title
                    Text(
                      "Intentions",
                      style: FontHelper.f20w500MediumStyle.copyWith(
                        color: AppColor.white,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "CATEGORIES",
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.6),
                  ),
                ),
              ),

              12.heightSpace,

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Wrap(
                  spacing: 8.w,
                  runSpacing: 10.h,
                  children: categories.asMap().entries.map((entry) {
                    final index = entry.key;
                    final tag = entry.value;
                    final bool isSelected = index == 2;

                    return IntentionTag(
                      text: tag,
                      isSelected: isSelected,
                      onTap: () {

                      },
                    );
                  }).toList(),
                ),
              ),

              30.heightSpace,

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Text(
                  "GENERAL",
                  style: FontHelper.f14w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.5),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              12.heightSpace,

              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 5,
                    crossAxisSpacing: 10.w,
                    mainAxisSpacing: 10.h,
                    childAspectRatio: 1.0,
                  ),
                  itemCount: 25,
                  itemBuilder: (context, index) {
                    final bool isSelected = index == 6;
                    return GeneralCircle(isSelected: isSelected);
                  },
                ),
              ),

              const Spacer(),

              Container(
                height: 50.h,
                width: double.infinity,

                color: Colors.transparent,
              ),

            ],
          ),
        ),
      ),
    );
  }
}

class IntentionTag extends StatelessWidget {
  final String text;
  final bool isSelected;
  final VoidCallback onTap;

  const IntentionTag({
    super.key,
    required this.text,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.white : AppColor.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color: isSelected ? AppColor.white : AppColor.white.withOpacity(0.2),
            width: 1,
          ),
        ),
        child: Text(
          text,
          style: FontHelper.f16w500MediumStyle.copyWith(
            color: isSelected ? AppColor.black : AppColor.white,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}

class GeneralCircle extends StatelessWidget {
  final bool isSelected;

  const GeneralCircle({super.key, this.isSelected = false});

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 37.h,
      width: 37.w,
      decoration: BoxDecoration(
        color: AppColor.black,
        shape: BoxShape.circle,
        border: Border.all(
          color:isSelected? AppColor.white: AppColor.white.withOpacity(0.2),
          width: 1.w,
        ),
      ),
    );
  }
}