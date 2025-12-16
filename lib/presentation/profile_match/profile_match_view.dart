import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';

class ProfileChip extends StatelessWidget {
  final String label;

  const ProfileChip({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 8.w, bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColor.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        label,
        style: FontHelper.defaultTextStyle.copyWith(
          color: AppColor.white,
          fontSize: 14.sp,
          fontWeight: FontWeight.w400,
        ),
      ),
    );
  }
}

class DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const DetailRow({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.hintColor,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
                fontSize: 14.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileMatchView extends StatelessWidget {
  const ProfileMatchView({super.key});

  final List<String> profileImages = const [
    Assets.imagesOnboarding,
    Assets.imagesOnboarding,
    Assets.imagesOnboarding,

  ];

  final List<String> interests = const [
    'Cinema',
    'Wine',
    'Dancing',
    'Masterminds',
    'Fitness',
  ];

  final List<String> goals = const [
    'Successful Company',
    'Nice Car',
    'Traveling',
    '3 Children',
    'Penthouse in Paris',
    'Rolex',
    'Getting Married',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.black,
        elevation: 0,
        titleSpacing: 0,
        title: Row(
          children: [
            // Back Button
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
                    icon: Icon(Icons.arrow_back, color: AppColor.white, size: 15.w),
                    onPressed: () => Get.back(),
                  ),
                ),
              ),
            ),

            12.widthSpace,

            // Title in center-left
            Text(
              'Profile',
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w500,
                fontSize: 16.sp,
              ),
            ),

            Spacer(),

            // Share Icon on right
            GestureDetector(
              onTap: () {},
              child: Padding(
                padding: EdgeInsets.only(right: 15.w),
                child: Image.asset(
                  Assets.iconsShare,
                  width: 25.w,
                  height: 25.h,
                ),
              ),
            ),
          ],
        ),
      ),

      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 120.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                23.heightSpace,
                SizedBox(
                  height: 147.h,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    itemCount: profileImages.length,
                    separatorBuilder: (context, index) => 5.widthSpace,
                    itemBuilder: (context, index) {
                      return Container(
                        width: 136.w,
                        height: 147.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14.7.r),
                          color: AppColor.borderColors,
                          image: DecorationImage(
                            image: AssetImage(profileImages[index]),
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.w,
                    vertical: 15.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text('Jenifer Ashley, 22', style: FontHelper.f24w500),
                          5.widthSpace,
                          Image.asset(
                            Assets.iconsBlueTick,
                            height: 20.h,
                            width: 20.w,
                          ),
                        ],
                      ),
                      5.heightSpace,
                      // Location
                      Row(
                        children: [
                          Image.asset(Assets.iconsLoc, width: 18.w, height: 18.h),
                          5.widthSpace,
                          Text(
                            'Brooklyn, New York',
                            style: FontHelper.defaultTextStyle.copyWith(
                              color: AppColor.hintColor,
                              fontSize: 14.sp,
                            ),
                          ),
                        ],
                      ),
                      20.heightSpace,
                      // Bio
                      Text(
                        'I believe life\'s best moments are the small ones: sunsets, laughter with friends, or a walk with my dog. I love hiking, photography, and trying out unique food spots.',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                          fontSize: 15.sp,
                          height: 1.4,
                        ),
                      ),
                      30.heightSpace,
                      // Interests
                      Text('INTERESTS', style: FontHelper.f12w500MediumStyle),
                      15.heightSpace,
                      Wrap(
                        children: interests
                            .map((e) => ProfileChip(label: e))
                            .toList(),
                      ),
                      30.heightSpace,
                      // The Sentinil
                      Text(
                        'THE SENTINIL',
                        style: FontHelper.f12w500MediumStyle,
                      ),
                      15.heightSpace,
                      Text(
                        'I believe life\'s best moments are the small ones: sunsets, laughter with friends, or a walk with my dog. I love hiking, photography, and trying out unique food spots.',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                          fontSize: 15.sp,
                          height: 1.4,
                        ),
                      ),
                      30.heightSpace,
                      // Goals
                      Text('GOALS', style: FontHelper.f12w500MediumStyle),
                      15.heightSpace,
                      Wrap(
                        children: goals
                            .map((e) => ProfileChip(label: e))
                            .toList(),
                      ),
                      30.heightSpace,
                      // Details
                      DetailRow(label: 'Studies', value: 'Master in Law'),
                      DetailRow(label: 'Relationship Status', value: 'Single'),
                      DetailRow(
                        label: 'Lives in',
                        value: 'Antwerp Schilde Belgium',
                      ),
                      DetailRow(label: 'Works as', value: 'Senior Manager'),
                      DetailRow(label: 'Length', value: '1.84'),
                      DetailRow(label: 'Color Profile', value: 'Blue / Red'),
                      20.heightSpace,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            Assets.iconsRedWink,
                            height: 66.h,
                            width: 66.w,
                          ),
                          24.widthSpace,
                          Image.asset(
                            Assets.iconsGreenWink,
                            height: 66.h,
                            width: 66.w,
                          ),
                        ],
                      ),
                      50.heightSpace,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
