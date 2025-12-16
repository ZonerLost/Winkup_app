import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import 'package:wink_up/generated/assets.dart';

class SubscriptionPlanView extends StatefulWidget {
  const SubscriptionPlanView({super.key});

  @override
  State<SubscriptionPlanView> createState() => _SubscriptionPlanViewState();
}

class _SubscriptionPlanViewState extends State<SubscriptionPlanView>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  final List<String> features = const [
    'See Full Profile',
    'Access Hell View',
    'Unlimited Swipe',
    'Unlimited Chats',
    '5 Monthly Intentions',
    '5 Monthly Presents',
    '3 Monthly Boosts',
    'Ghost Mode',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: AppColor.black,
      
      
      
        body: Padding(
          padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 20.h),
          child: Column(
            children: [
      
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(),
                  Image.asset(
                    Assets.iconsCrown,
                    width: 48.w,
                    height: 48.h,
                    color: AppColor.white,
                    fit: BoxFit.contain,
                  ),
                  GestureDetector(
                      onTap: (){
                        Navigator.pop(context);
                      },
                      child: Icon(Icons.close,color: AppColor.white,))
                ],
              ),
      
              15.heightSpace,
      
              Text(
                'Premium Plans',
                style: FontHelper.f24w500MediumStyle,
              ),
              8.heightSpace,
              Text(
                'Enjoy our amazing and affordable subscription plans.',
                style: FontHelper.f14w500MediumStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                ),
              ),
      
              20.heightSpace,
      
              _buildTabBar(),
      
              20.heightSpace,
      
              Expanded(
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    _buildPackagesContent(),
                    _buildPackagesContent(),
                    _buildPackagesContent(),
                  ],
                ),
              ),
      
              _buildFooterText(),
            ],
          ),
        ),
      ),
    );
  }

  // Tabs
  Widget _buildTabBar() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppColor.white.withOpacity(0.1),
            width: 2,
          ),
        ),
      ),
      child: TabBar(
        indicatorSize: TabBarIndicatorSize.tab,
        controller: _tabController,
        labelStyle: FontHelper.f16w500MediumStyle,
        labelColor: AppColor.white,
        unselectedLabelColor: AppColor.white.withOpacity(0.50),
        indicatorColor: AppColor.white,
        tabs: const [
          Tab(text: "Packages"),
          Tab(text: "Timeslot"),
          Tab(text: "Ghost Mode"),
        ],
      ),
    );
  }

  // Content for each tab
  Widget _buildPackagesContent() {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        children: [
          _buildPremiumPlanCard(),
        ],
      ),
    );
  }

  // Premium Plan Card
  Widget _buildPremiumPlanCard() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(20.w),
      decoration: BoxDecoration(
        color: AppColor.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(15.r),
        border: Border.all(color: AppColor.white.withOpacity(0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Premium Plan', style: FontHelper.f20w500MediumStyle),
          6.heightSpace,

          Row(
            children: [
              Text(
                '€35',
                style: FontHelper.defaultTextStyle.copyWith(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w700,
                  color: AppColor.white,
                ),
              ),
              Text(
                ' / Month',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                ),
              ),
            ],
          ),

          12.heightSpace,

          Text(
            "This includes:",
            style: FontHelper.f14w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),

          10.heightSpace,

          ...features.map((f) => _buildFeatureRow(f)),

          25.heightSpace,

          PrimaryButton(
            onTap: () {},
            height: 45.h,
            width: double.infinity,
            bgColor: AppColor.white,
            borderRadius: 30.r,
            childWidget: Text(
              "Continue",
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
      padding: EdgeInsets.only(bottom: 10.h),
      child: Row(
        children: [
          Image.asset(
            Assets.iconsTick,
            height: 20.h,
            width: 20.w,
          ),
          12.widthSpace,
          Expanded(
            child: Text(
              feature,
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooterText() {
    return Padding(
      padding: EdgeInsets.only(bottom: 20.h, left: 20.w, right: 20.w),
      child: RichText(
        textAlign: TextAlign.center,
        text: TextSpan(
          style: FontHelper.f14w500MediumStyle.copyWith(
            color: AppColor.white.withOpacity(0.6),
          ),
          children: [
            const TextSpan(text: "By clicking continue you agree to "),
            TextSpan(
              text: "Terms & Conditions",
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w600,
              ),
            ),
            const TextSpan(text: " and "),
            TextSpan(
              text: "Privacy Policy",
              style: FontHelper.f14w500MediumStyle.copyWith(
                color: AppColor.white,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
