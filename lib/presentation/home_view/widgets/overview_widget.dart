import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wink_up/core/configs/colors/app_colors.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';

class OverviewWidget extends StatefulWidget {
  const OverviewWidget({super.key});

  @override
  State<OverviewWidget> createState() => _OverviewWidgetState();
}

class _OverviewWidgetState extends State<OverviewWidget> {
  int selectedIndex = 2; // 0 = All, 1 = Group, 2 = Friend
  final List<String> friendAvatars = List.generate(
      12, (index) => 'assets/images/friend_avatar_${index + 1}.png');
  @override
  Widget build(BuildContext context) {
    return Container(

      decoration: BoxDecoration(
        image: DecorationImage(image:
        AssetImage(Assets.imagesOverviewBg,

        ),
            fit: BoxFit.cover

        )
      ),
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _tabButton("All", 0),
                6.widthSpace,
                _tabButton("Group", 1),
                6.widthSpace,
                _tabButton("Friend Only", 2),
              ],
            ),
            20.heightSpace,

            // ---------------- CONTENT SECTION ----------------
            Expanded(
              child: _buildContent(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tabButton(String title, int index) {
    bool isSelected = selectedIndex == index;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 10.5.h),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.white : AppColor.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(color: AppColor.white.withOpacity(0.05)),
        ),
        child: Text(
          title,
          style:FontHelper.f14w500MediumStyle.copyWith(
            color: isSelected ? AppColor.black : AppColor.white,
          )
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (selectedIndex) {
      case 0:
        return LayoutBuilder(
          builder: (context, constraints) {
            final centerX = constraints.maxWidth / 2;
            final centerY = constraints.maxHeight / 2;

            // Radii for 3 rings
            final radii = [50.w, 120.w, 180.w];

            // Number of items per ring
            final itemsPerRing = [1, 5, 8]; // total = 14 (adjust as needed)

            return Stack(
              children: [
                for (int ring = 0; ring < radii.length; ring++)
                  ...List.generate(itemsPerRing[ring], (i) {
                    double angle = (2 * math.pi / itemsPerRing[ring]) * i;

                    double x = centerX + radii[ring] * math.cos(angle) - 20.w;
                    double y = centerY + radii[ring] * math.sin(angle) - 20.h;

                    return Positioned(
                      left: x,
                      top: y,
                      child: Column(
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColor.white, width: 1.w),
                            ),
                            child: Image.asset(
                              Assets.iconsProfile,
                              fit: BoxFit.cover,
                            ),
                          ),
                          2.h.heightSpace,
                          Text(
                            "15m",
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  })
              ],
            );
          },
        );
      case 1:
        return LayoutBuilder(
          builder: (context, constraints) {
            final centerX = constraints.maxWidth / 2;
            final centerY = constraints.maxHeight / 2;

            final radii = [50.w, 120.w, 180.w];

            final itemsPerRing = [1, 5, 8]; // total = 14 (adjust as needed)

            return Stack(
              children: [
                for (int ring = 0; ring < radii.length; ring++)
                  ...List.generate(itemsPerRing[ring], (i) {
                    double angle = (2 * math.pi / itemsPerRing[ring]) * i;

                    double x = centerX + radii[ring] * math.cos(angle) - 20.w;
                    double y = centerY + radii[ring] * math.sin(angle) - 20.h;

                    return Positioned(
                      left: x,
                      top: y,
                      child: Column(
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColor.white, width: 1.w),
                            ),
                            child: Image.asset(
                              Assets.iconsProfile,
                              fit: BoxFit.cover,
                            ),
                          ),
                          2.h.heightSpace,
                          Text(
                            "15m",
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  })
              ],
            );
          },
        );
      case 2:
        return LayoutBuilder(
          builder: (context, constraints) {
            final centerX = constraints.maxWidth / 2;
            final centerY = constraints.maxHeight / 2;

            // Radii for 3 rings
            final radii = [50.w, 120.w, 180.w];

            // Number of items per ring
            final itemsPerRing = [1, 5, 8]; // total = 14 (adjust as needed)

            return Stack(
              children: [
                for (int ring = 0; ring < radii.length; ring++)
                  ...List.generate(itemsPerRing[ring], (i) {
                    double angle = (2 * math.pi / itemsPerRing[ring]) * i;

                    double x = centerX + radii[ring] * math.cos(angle) - 20.w;
                    double y = centerY + radii[ring] * math.sin(angle) - 20.h;

                    return Positioned(
                      left: x,
                      top: y,
                      child: Column(
                        children: [
                          Container(
                            height: 40.h,
                            width: 40.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: AppColor.white, width: 1.w),
                            ),
                            child: Image.asset(
                              Assets.iconsProfile,
                              fit: BoxFit.cover,
                            ),
                          ),
                          2.h.heightSpace,
                          Text(
                            "15m",
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    );
                  })
              ],
            );
          },
        );

      default:
        return SizedBox();
    }
  }

}
