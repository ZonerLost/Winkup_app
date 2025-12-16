import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import 'package:wink_up/presentation/settings_view/account_settings_view.dart';
import 'package:wink_up/presentation/settings_view/friends_list_view.dart';
import 'package:wink_up/presentation/user_profile_view/create_group_view.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import '../color_test/color_test.dart';
import '../human_test/human_test.dart';
import '../settings_view/edit_profile_view.dart';

class UserProfileView extends StatelessWidget {
  const UserProfileView({super.key});

  final List<String> _tabs = const [
    "Pictures",
    "More Info",
    "Human Design",
    "Color Profile",
    "My Business",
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
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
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
                'User Profile',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                ),
              ),

              Spacer(),

              GestureDetector(
                onTap: () {
                  Get.to(EditProfileView());
                },
                child: Padding(
                  padding: EdgeInsets.only(right: 12.w),
                  child: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColor.borderColors,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: IconButton(
                        icon: Image.asset(
                          Assets.iconsSetting2,
                          color: AppColor.white,
                          width: 24.w,
                          height: 24.h,
                        ),
                        onPressed: () =>                   Get.to(EditProfileView(),
                      ),
                    ),
                  ),
                ),
              ),
              ),

            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  18.heightSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            width: 60.w,
                            height: 60.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColor.white,
                                width: 2,
                              ),
                              image: DecorationImage(
                                image: AssetImage(Assets.imagesHomeLogo),
                                fit: BoxFit.cover,
                              ),
                            ),
                          ),

                          Positioned(
                            bottom: -2,
                            right: -2,
                            child: Container(
                              width: 24.w,
                              height: 24.h,
                              decoration: BoxDecoration(
                                color: AppColor.white,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Image.asset(
                                  Assets.iconsCrown,
                                  width: 14.w,
                                  height: 14.h,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Spacer(),
                      GestureDetector(
                        onTap: () {
                          Get.to(CreateGroupView());
                        },
                        child: Padding(
                          padding: EdgeInsets.only(right: 12.w),
                          child: Container(
                            width: 48.w,
                            height: 48.h,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColor.borderColors,
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: IconButton(
                                icon: Image.asset(
                                  Assets.iconsMyGroup,
                                  color: AppColor.white,
                                  width: 24.w,
                                  height: 24.h,
                                ),
                                onPressed: () =>                   Get.to(CreateGroupView())
                                ,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  16.heightSpace,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Christopher Henry",
                        style: FontHelper.regularStyle.copyWith(
                          color: AppColor.white,
                        ),
                      ),
                      8.heightSpace,
                      _buildInfoRow(
                        iconPath: Assets.iconsPersonProfile,
                        text: "Senior Manager at Apple",
                      ),
                      8.heightSpace,
                      _buildInfoRow(
                        iconPath: Assets.iconsCap,
                        text: "University of London",
                      ),
                      8.heightSpace,
                      Text(
                        "Entrepreneur and app developer passionate about building ideas that redefine human connections",
                        style: FontHelper.f12w500MediumStyle.copyWith(
                          color: AppColor.white.withOpacity(0.7),
                          height: 1.5,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                  24.heightSpace,
                  Row(
                    children: [
                      Expanded(
                        child: PrimaryButton(
                          height: 40.h,
                          width: 99.w,
                          onTap: () {},
                          bgColor: AppColor.white,
                          borderRadius: 12.r,
                          childWidget: Text(
                            "Add Friend",
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.black,
                            ),
                          ),
                        ),
                      ),
                      8.widthSpace,
                      Expanded(
                        child: PrimaryButton(
                          height: 40.h,
                          onTap: () {
                            Get.to(FriendsListView());
                          },
                          bgColor: AppColor.black,
                          borderColor: AppColor.white,
                          borderRadius: 12.r,
                          childWidget: Text(
                            "My Friends",
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                        ),
                      ),
                      8.widthSpace,
                      Expanded(
                        child: PrimaryButton(
                          height: 40.h,
                          onTap: () {},
                          bgColor: AppColor.black,
                          borderColor: AppColor.white.withOpacity(0.5),
                          borderRadius: 12.r,
                          childWidget: Text(
                            "Group Invite",
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  20.heightSpace,
                ],
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: TabBar(
                automaticIndicatorColorAdjustment: true,
                tabAlignment: TabAlignment.start,
                isScrollable: true,
                labelStyle: FontHelper.f16w500MediumStyle,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColor.white,
                unselectedLabelColor: AppColor.white.withOpacity(0.50),
                indicatorColor: AppColor.white,
                indicatorWeight: 2,
                // padding: EdgeInsets.zero,
                tabs: _tabs.map((tab) => Tab(text: tab)).toList(),
              ),
            ),

            Expanded(
              child: TabBarView(
                children: [
                  _PicturesTabView(),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          18.heightSpace,
                          Text(
                            'ABOUT ME',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.6),
                            ),
                          ),
                          8.heightSpace,
                          Text(
                            'I believe life\'s best moments are the small ones: sunsets, laughter with friends, or a walk with my dog. I love hiking, photography, and trying out unique food spots.',
                            style: FontHelper.defaultTextStyle.copyWith(
                              color: AppColor.white,
                              fontSize: 15.sp,
                              height: 1.4,
                            ),
                          ),
                          24.heightSpace,
                          // Interests
                          Text(
                            'INTERESTS',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.6),
                            ),
                          ),
                          12.heightSpace,
                          Wrap(
                            children: interests
                                .map((e) => ProfileChip(label: e))
                                .toList(),
                          ),
                          24.heightSpace,
                          // Goals
                          Text(
                            'GOALS',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.6),
                            ),
                          ),
                          15.heightSpace,
                          Wrap(
                            children: goals
                                .map((e) => ProfileChip(label: e))
                                .toList(),
                          ),
                          24.heightSpace,
                          // Details
                          DetailRow(label: 'Studies', value: 'Master in Law'),
                          DetailRow(
                            label: 'Relationship Status',
                            value: 'Single',
                          ),
                          DetailRow(
                            label: 'Lives in',
                            value: 'Antwerp Schilde Belgium',
                          ),
                          DetailRow(label: 'Works as', value: 'Senior Manager'),
                          DetailRow(label: 'Length', value: '1.84'),
                          DetailRow(
                            label: 'WinkUp intention',
                            value: 'Business Relations',
                          ),
                          20.heightSpace,
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: SingleChildScrollView(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          18.heightSpace,
                          GestureDetector(
                            onTap: () {
                              Get.to(HumanTestScreen());
                            },
                            child: Container(
                              width: 72.w,
                              height: 72.h,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColor.white.withOpacity(0.05),
                              ),
                            ),
                          ),
                          10.heightSpace,
                          Text(
                            'The Sentinil',
                            style: FontHelper.f20w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          8.heightSpace,
                          Text(
                            'The Sentinel is a helper who steps in whenever needed. He stands for control and perfectionism - the one who defend the system. Ambitious and laser-focused on his goals, he is adaptable and deeply emphatic.',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          28.heightSpace,
                          Text(
                            'Why Sentinil',
                            style: FontHelper.f20w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          8.heightSpace,
                          Text(
                            'Ad Work',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I’m highly driven and strategic, always seeking innovative ways to bring ideas to life. I thrive in environments where I can combine creativity with clear results.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'Personally',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I’m reflective and growth-oriented, constantly working on self-awareness and personal evolution. I value authenticity and purpose in everything I do.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'In a Relationship',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I’m loyal, communicative, and deeply caring. I value emotional connection and mutual growth above all.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'With Friends',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I’m the motivator and the listener — someone who brings energy but also offers depth. I enjoy meaningful conversations and shared laughter.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'Free Time',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I enjoy exploring new ideas, traveling, and connecting with inspiring people. Balance between rest and inspiration keeps me grounded.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'Leadership',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I lead with vision and empathy, inspiring others through purpose rather than pressure. My style focuses on trust, collaboration, and empowerment.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                          Text(
                            'Introvert / Extrovert',
                            style: FontHelper.f14w500MediumStyle.copyWith(
                              color: AppColor.white,
                            ),
                          ),
                          4.heightSpace,
                          Text(
                            'I’m an ambivert — I recharge in solitude but thrive when connecting with people who share the same drive and mindset.',
                            style: FontHelper.f12w500MediumStyle.copyWith(
                              color: AppColor.white.withOpacity(0.7),
                              height: 1.4,
                            ),
                          ),
                          20.heightSpace,
                        ],
                      ),
                    ),
                  ),
                  const _ColorProfileTabView(),
                  const _MyBusinessTabView(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow({required String iconPath, required String text}) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Image.asset(
          iconPath,
          width: 18.w,
          height: 18.h,
          color: AppColor.white.withOpacity(0.7),
        ),
        8.widthSpace,
        Text(
          text,
          style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white),
        ),
      ],
    );
  }
}

class _PicturesTabView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.all(20.w),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Container(
          margin: EdgeInsets.only(bottom: 12.h),
          width: double.infinity,
          height: 230.h,
          child: ClipRRect(
            // borderRadius: BorderRadius.circular(12.r),
            child: Image.asset(Assets.imagesHomeGroup, fit: BoxFit.cover),
          ),
        );
      },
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

class _ColorProfileTabView extends StatelessWidget {
  const _ColorProfileTabView();

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> profileData = [
      {
        "title": "Leadership",
        "percent": 23,
        "color": const Color(0xFFFF8A65),
        "desc":
            "Driven, goal oriented, takes initiative, and is willing to take risks",
      },
      {
        "title": "Intuitive",
        "percent": 23,
        "color": const Color(0xFFFFB74D), // Orange/Yellow
        "desc":
            "Driven, goal oriented, takes initiative, and is willing to take risks",
      },
      {
        "title": "Structure",
        "percent": 23,
        "color": const Color(0xFF2979FF), // Blue
        "desc":
            "Driven, goal oriented, takes initiative, and is willing to take risks",
      },
      {
        "title": "Empath",
        "percent": 23,
        "color": const Color(0xFF00E676),
        "desc":
            "Driven, goal oriented, takes initiative, and is willing to take risks",
      },
    ];

    return GestureDetector(
      onTap: () {
        Get.to(ColorTestScreen());
      },
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
        itemCount: profileData.length,
        separatorBuilder: (context, index) => Padding(
          padding: EdgeInsets.symmetric(vertical: 20.h),
          child: Divider(color: AppColor.white.withOpacity(0.05), height: 1),
        ),
        itemBuilder: (context, index) {
          final item = profileData[index];
          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 50.w,
                height: 50.w,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 50.w,
                      height: 50.w,
                      child: CircularProgressIndicator(
                        value: 1.0,
                        strokeWidth: 4.w,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColor.white.withOpacity(0.1),
                        ),
                      ),
                    ),
                    // Foreground Value Circle
                    SizedBox(
                      width: 50.w,
                      height: 50.w,
                      child: CircularProgressIndicator(
                        value: item['percent'] / 100,
                        strokeWidth: 4.w,
                        backgroundColor: Colors.transparent,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          item['color'],
                        ),
                        strokeCap: StrokeCap.round, // Makes ends rounded
                      ),
                    ),
                    // Text inside
                    Text(
                      "${item['percent']}%",
                      style: FontHelper.defaultTextStyle.copyWith(
                        color: AppColor.white,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              16.widthSpace,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item['title'],
                      style: FontHelper.f16w500MediumStyle.copyWith(
                        color: AppColor.white,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    6.heightSpace,
                    Text(
                      item['desc'],
                      style: FontHelper.f12w500MediumStyle.copyWith(
                        color: AppColor.white.withOpacity(0.6),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _MyBusinessTabView extends StatelessWidget {
  const _MyBusinessTabView();

  @override
  Widget build(BuildContext context) {
    const String businessName = "Business Name";
    const String aboutUsText =
        "I believe life's best moments are the small ones: sunsets, laughter with friends, or a walk with my dog. I love hiking, photography, and trying out unique food spots.";
    const String missionText =
        "I believe life's best moments are the small ones: sunsets, laughter with friends, or a walk with my dog. I love hiking, photography, and trying out unique food spots.";
    const String websiteUrl = "www.purepixels.co";

    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: 62.h,
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            decoration: BoxDecoration(
              color: AppColor.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              children: [
                Container(
                  width: 38.w,
                  height: 38.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(Assets.imagesHomePic),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                8.widthSpace,
                Text(
                  businessName,
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          24.heightSpace,

          // 2. ABOUT US
          Text(
            'ABOUT US',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),
          8.heightSpace,
          Text(
            aboutUsText,
            style: FontHelper.f14w500MediumStyle.copyWith(
              color: AppColor.white,
              fontSize: 15.sp,
              height: 1.4,
            ),
          ),

          24.heightSpace,

          Text(
            'MISSION & VISION',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),
          8.heightSpace,
          Text(
            missionText,
            style: FontHelper.f14w500MediumStyle.copyWith(
              color: AppColor.white,
              fontSize: 15.sp,
              height: 1.4,
            ),
          ),

          24.heightSpace,

          Text(
            'MY PITCH VIDEO',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),
          12.heightSpace,
          _buildVideoThumbnail(context),

          24.heightSpace,

          Text(
            'WEBSITE',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),
          8.heightSpace,
          Row(
            children: [
              Image.asset(Assets.iconsLink, height: 18.h, width: 18.w),
              8.widthSpace,
              Text(
                websiteUrl,
                style: FontHelper.f14w500MediumStyle.copyWith(
                  color: AppColor.white,
                  decoration: TextDecoration.underline,
                  decorationColor: AppColor.white,
                ),
              ),
            ],
          ),

          24.heightSpace,

          Text(
            'MY BUSINESS CARD',
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.6),
            ),
          ),
          12.heightSpace,
          Image.asset(
            Assets.iconsQr,
            color: AppColor.white,
            height: 72.h,
            width: 72.w,
          ),
          40.heightSpace,

          PrimaryButton(
            height: 56.h,
            width: double.infinity,
            onTap: () {},
            bgColor: AppColor.white,
            borderRadius: 30.r,
            childWidget: Text(
              "Edit Business Information",
              style: FontHelper.regularStyle.copyWith(color: AppColor.black),
            ),
          ),
          20.heightSpace,
        ],
      ),
    );
  }

  Widget _buildVideoThumbnail(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          width: double.infinity,
          height: 180.h,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12.r),
            image: DecorationImage(
              image: AssetImage(Assets.imagesHomeGroup),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                AppColor.black.withOpacity(0.4),
                BlendMode.darken,
              ),
            ),
          ),
        ),
        Container(
          padding: EdgeInsets.all(10.w),
          decoration: BoxDecoration(
            color: AppColor.white.withOpacity(0.25),
            shape: BoxShape.circle,
            border: Border.all(
              color: AppColor.white.withOpacity(0.8),
              width: 1.5,
            ),
          ),
          child: Icon(
            Icons.play_arrow_rounded,
            color: AppColor.white,
            size: 35.w,
          ),
        ),
      ],
    );
  }
}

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
