import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import 'package:wink_up/presentation/settings_view/widgets/card_info_bottomsheet.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';

class BoostYourProfileView extends StatelessWidget {
  const BoostYourProfileView({super.key});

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
              'Boost your profile',
              style: FontHelper.defaultTextStyle
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildSmallSubscriptionCard(
                  context,
                  '€15',
                  '/ 5 hours',
                  AppColor.white,
                ),
                5.w.widthSpace,
                _buildSmallSubscriptionCard(
                  context,
                  '€35',
                  '/ 1 Week',
                  AppColor.white,
                ),
                5.w.widthSpace,

                _buildSmallSubscriptionCard(
                  context,
                  '€85',
                  '/ 1 Month',
                  AppColor.white,
                ),
              ],
            ),

            20.heightSpace,

            _buildMainSubscriptionCard(context),

            40.heightSpace,
          ],
        ),
      ),
    );
  }

  Widget _buildSmallSubscriptionCard(
      BuildContext context,
      String price,
      String duration,
      Color buttonColor,
      ) {
    const List<String> features = [
      'See full Profile',
      'Unlimited Boosts',
      'Access to Heli view',
      'Unlimited Swipes',
      'Unlimited Super Winks',
    ];

    return Expanded( // <-- FIX 1: Let Row auto-size cards
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 8.w),
        decoration: BoxDecoration(
          color: AppColor.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(8.58.r),
          border: Border.all(color: AppColor.white.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // PRICE + DURATION
            Row(
              children: [
                Text(
                  price,
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white,
                    fontSize: 20.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  duration,
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),

            10.heightSpace,

            Text(
              'This includes:',
              style: FontHelper.f8w500MediumStyle.copyWith(
                color: AppColor.white.withOpacity(0.6),
              ),
            ),

            8.heightSpace,

            // FEATURE LIST
            ...features.map(
                  (feature) => Padding(
                padding: EdgeInsets.only(bottom: 6.h),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      Assets.iconsTick,
                      width: 10.w,
                      height: 10.h,
                    ),
                    4.widthSpace,
                    Expanded(
                      child: Text(
                        feature,
                        style: FontHelper.f8w500MediumStyle.copyWith(
                          color: AppColor.white.withOpacity(0.9),
                          height: 1.2,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            15.heightSpace,

            // BUTTON
            SizedBox(
              width: double.infinity,
              height: 30.h,
              child: PrimaryButton(
                onTap: () {
                  showCardInfoBottomSheet(context);
                },
                bgColor: AppColor.white,
                borderRadius: 30.r,
                childWidget: Text(
                  "Get Started",
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.black,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildMainSubscriptionCard(BuildContext context) {
    const List<String> mainFeatures = [
      'See full profile',
      'Unlimited Boost',
      'Access to Heli view',
      'Unlimited Swipes',
      'Unlimited Super Winks',
    ];

    return Container(
      width: 333.w,
      // height: 343.h,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColor.white) ,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Wink Up LOGO',
                    style: FontHelper.f20w500MediumStyle.copyWith(
                      color: AppColor.white,
                      fontWeight: FontWeight.w700
                    ),
                  ),
                  4.heightSpace,
                  Row(
                    children: [
                      Text(
                        '€55',
                        style: FontHelper.f20w500MediumStyle.copyWith(
                          color: AppColor.white,
                          fontSize: 30.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        '/Month',
                        style: FontHelper.f20w500MediumStyle.copyWith(
                          color: AppColor.white.withOpacity(0.7),

                        ),
                      ),
                    ],
                  )
                ],
              ),
              // Crown Icon
              Container(
                width: 64.w,
                height: 64.w,
                decoration: BoxDecoration(
                  color: AppColor.white.withOpacity(0.10),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Image.asset(Assets.iconsBoostCrown,width: 35.w,height: 35.h,),
                ),
              ),
            ],
          ),

          20.heightSpace,

          Container(
            // height: 150.h,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10.r),
              image: DecorationImage(
                image: AssetImage(Assets.imagesHomeGroup),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  AppColor.black.withOpacity(0.7),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(10.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'This plan includes:',
                    style: FontHelper.f12w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.5),
                    ),
                  ),
                  10.heightSpace,

                  ...mainFeatures
                      .map((feature) => _buildFeatureRow(feature))
                      .toList(),
                ],
              ),
            ),
          ),

          20.heightSpace,

          PrimaryButton(
            height: 40.h,
            width: double.infinity,
            onTap: () {
              showCardInfoBottomSheet(context);
            },
            bgColor: AppColor.white,
            borderRadius: 30.r,
            childWidget: Text(
              "Get Started",
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.black,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(String feature) {
    return Padding(
      padding: EdgeInsets.only(bottom: 8.h),
      child: Row(
        children: [
          Image.asset(Assets.iconsTick,height: 18.h,width: 18.w,),
          4.widthSpace,
          Expanded(
            child: Text(
              feature,
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ),
          // Lock Icon
          Image.asset(Assets.iconsBoostLock,height: 20.h,width: 20.w,),
        ],
      ),
    );
  }
}
