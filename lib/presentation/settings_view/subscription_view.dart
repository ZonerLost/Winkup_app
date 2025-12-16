import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/presentation/settings_view/widgets/card_info_bottomsheet.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import 'package:wink_up/generated/assets.dart'; // Assuming your assets are correctly configured

class SubscriptionView extends StatelessWidget {
  const SubscriptionView({super.key});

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
              'Subscription',
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildCurrentPlanDetails(),

                  40.heightSpace,

                  Text(
                    'PAYMENT METHODS',
                    style: FontHelper.f12w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.6),
                    ),
                  ),

                  10.heightSpace,

                  _buildSavedCardInfo(),


                  50.heightSpace,
                ],
              ),
            ),
          ),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
            child: PrimaryButton(
              onTap: (){
                showCardInfoBottomSheet(context);

              },
              height: 50.h,
              width: double.infinity,
              bgColor: AppColor.white,
              borderRadius: 30.r,
              childWidget: Text(
                "Add new payment card",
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

  Widget _buildCurrentPlanDetails() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal:20.w,vertical: 12.h),
      decoration: BoxDecoration(
        color: AppColor.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(
          color: AppColor.borderColors
        )
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 44.w,
                    height: 44.w,
                    decoration: BoxDecoration(
                      color: AppColor.white.withOpacity(0.10),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Image.asset(Assets.iconsBoostCrown,width: 24.w,height: 24.h,),
                    ),
                  ),
                  10.widthSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Weekly Plan',
                        style: FontHelper.defaultTextStyle.copyWith(
                          color: AppColor.white,
                        ),
                      ),
                      4.heightSpace,
                      Text(
                        'Your plan will expire in 2 days.',
                        style: FontHelper.f12w500MediumStyle.copyWith(
                          color: AppColor.white.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              Container(
                height: 28.h,
                width: 66.w,
                padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 5.h),
                decoration: BoxDecoration(
                  color: Color(0xff2AA96A1A).withOpacity(0.10),
                  borderRadius: BorderRadius.circular(30.r),
                ),
                child: Text(
                  'Active',
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.textGreen,
                    fontWeight: FontWeight.w600,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ],
          ),
          20.heightSpace,
          Text(
            'Subscribed : May 23, 2025',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.7),
            ),
          ),

          20.heightSpace,

          Row(
            children: [
              Expanded(
                child: PrimaryButton(
                  height: 50.h,
                  onTap: () {
                  },
                  bgColor: AppColor.blackText,
                  borderRadius: 30.r,
                  childWidget: Text(
                    "Cancel",
                    style: FontHelper.f14w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.7),
                    ),
                  ),
                ),
              ),
              10.widthSpace,
              Expanded(
                child: PrimaryButton(
                  height: 50.h,
                  onTap: () {
                  },
                  bgColor: AppColor.white,
                  borderRadius: 30.r,
                  childWidget: Text(
                    "Upgrade",
                    style: FontHelper.f14w500MediumStyle.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSavedCardInfo() {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12.h,horizontal: 14.w),
      decoration: BoxDecoration(
        color: AppColor.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(8.r),
          border: Border.all(
              color: AppColor.borderColors
          )
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Card Details
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mastercard ***56',
                style: FontHelper.defaultTextStyle
              ),
              4.heightSpace,
              Text(
                'Expiry date: 05/29',
                style: FontHelper.f12w500MediumStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                ),
              ),
            ],
          ),

          Row(
            children: [
              Image.asset(Assets.iconsSubDelete,width: 32.w,height: 32.h,fit: BoxFit.cover,),
              5.w.widthSpace,
              Image.asset(Assets.iconsSubEdit,width: 32.w,height: 32.h,fit: BoxFit.cover)
            ],
          ),
        ],
      ),
    );
  }

}