import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wink_up/core/configs/colors/app_colors.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/global_components/primary_button.dart';
import '../../../generated/assets.dart';
import '../../profile_match/its_a_match_view.dart';

class SwipeWidget extends StatefulWidget {
  const SwipeWidget({super.key});

  @override
  State<SwipeWidget> createState() => _SwipeWidgetState();
}

class _SwipeWidgetState extends State<SwipeWidget> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<String> images = [
    Assets.imagesHomePic,
    Assets.imagesHomePic,
    Assets.imagesHomePic,
    Assets.imagesHomePic,
    Assets.imagesHomePic,
    Assets.imagesHomePic,
    Assets.imagesHomePic,
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.r),
        child: Stack(
          children: [
          PageView.builder(
          controller: _pageController,
          itemCount: images.length,
          onPageChanged: (index) {
            setState(() => currentIndex = index);
          },
          itemBuilder: (context, index) {
            return Stack(
              children: [
                /// Image
                Image.asset(
                  images[index],
                  width: double.infinity,
                  height: 420.h,
                  fit: BoxFit.cover,   // IMPORTANT
                ),

                /// Overlay gradient
                Container(
                  width: double.infinity,
                  height: 420.h,        // IMPORTANT
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColor.black.withOpacity(0.90),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
            Positioned(
              top: 22.h,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(images.length, (index) {
                  return AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.symmetric(horizontal: 3),
                    width: 38.w,
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: currentIndex == index
                          ? AppColor.white
                          : AppColor.white.withOpacity(0.4),
                      borderRadius: BorderRadius.circular(100.r),
                    ),
                  );
                }),
              ),
            ),

            Positioned(
              bottom: 160.h,
              left: 20.w,
              right: 15.w,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        width: 34.w,
                        height: 34.h,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppColor.white.withOpacity(0.05),
                          border: Border.all(
                            color: AppColor.white.withOpacity(0.05),
                            width: 1,
                          ),
                        ),
                      ),
                      6.widthSpace,
                      Text(
                        "The Sentinil",
                        style: FontHelper.f16w500MediumStyle
                      ),
                    ],
                  ),
                  12.heightSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Text(
                        "Jenifer Ashley , 22",
                        style: FontHelper.f24w500MediumStyle
                      ),
                      8.widthSpace,
Image.asset(Assets.iconsBlueTick,width: 20.w,height: 20.h,)
                    ],
                  ),
                  12.heightSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Image.asset(Assets.iconsPerson,width: 20.w,height: 20.h,),
                      8.widthSpace,

                      Text(
                          "Senior Manager at Apple",
                          style: FontHelper.f14w500MediumStyle
                      ),
                    ],
                  ),
                  12.heightSpace,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,

                    children: [
                      Image.asset(Assets.iconsCap,width: 20.w,height: 20.h,),
                      8.widthSpace,

                      Text(
                          "University of London",
                          style: FontHelper.f14w500MediumStyle
                      ),
                    ],
                  ),
                  12.heightSpace,

                  Text(
                      "I believe life’s best moments are the small ones:\nsunsets, laughter with friends, or a walk with my do...",
                      style: FontHelper.f14w500MediumStyle.copyWith(
                        letterSpacing: -0.4,
                        color: AppColor.white.withOpacity(0.70)
                        
                      ),
                    maxLines: 2,

                  ),
                ],
              ),
            ),

            SwipeBottomActions(),
        ],
        ),
      ),
    );
  }
}





class SwipeBottomActions extends StatelessWidget {
  const SwipeBottomActions({super.key});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      bottom: 50.h,
      left: 20.w,
      right: 15.w,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _circleButton(
            size: 40.h,
            icon: Image.asset(
              Assets.iconsGift,
              width: 24.w,
              height: 24.h,
              fit: BoxFit.contain,
            ),
            onTap: () {
              _showGiftBottomSheet(context);
            },
          ),

          SizedBox(width: 8.w),

          _circleButton(
            size: 66.h,
            icon: Image.asset(
              Assets.iconsRedWink,
              width: 40.w,
              height: 40.h,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(width: 8.w),

          Padding(
            padding: EdgeInsets.only(top: 20.h),
            child: _circleButton(
              size: 40.h,
              icon: Image.asset(
                Assets.iconsIntention,
                width: 24.w,
                height: 24.h,
                fit: BoxFit.contain,
              ),
              onTap: (){
                Scaffold.of(context).openEndDrawer();

              }
            ),
          ),

          SizedBox(width: 8.w),

          _circleButton(
            onTap: (){
              Get.to(ItsAMatchView());
            },
            size: 66.h,
            icon: Image.asset(
              Assets.iconsGreenWink,
              width: 40.w,
              height: 40.h,
              fit: BoxFit.contain,
            ),
          ),

          SizedBox(width: 8.w),

          _circleButton(
            size: 44.h,
            icon: Image.asset(
              Assets.iconsHome6,
              width: 24.w,
              height: 24.h,
              fit: BoxFit.contain,
            ),
          ),
        ],
      ),
    );
  }


  Widget _circleButton({
    required double size,
    Widget? icon,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(size / 2),
      child: Container(
        height: size,
        width: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: AppColor.white.withOpacity(0.20),
        ),
        child: icon != null ? Center(child: icon) : null,
      ),
    );
  }


  void _showGiftBottomSheet(BuildContext context) {
    final List<String> giftOptions = [
      "Sentence here",
      "Sentence here",
      "Sentence here",
      "Sentence here",
    ];

    int selectedIndex = -1; // No selection initially

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.all(20.w),
              decoration: BoxDecoration(
                color: AppColor.black,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Send Gift",
                    style: FontHelper.f24w500MediumStyle,
                  ),
                  8.heightSpace,
                  Text(
                    "You can gift a sentence to make the impression.",
                    style: FontHelper.f14w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.70),
                    ),
                  ),
                  16.heightSpace,

                  // Options
                  Column(
                    children: List.generate(giftOptions.length, (index) {
                      final isSelected = selectedIndex == index;
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(vertical: 6.h),
                          padding: EdgeInsets.symmetric(
                            horizontal: 16.w,
                            vertical: 14.h,
                          ),
                          decoration: BoxDecoration(
                            color:isSelected?AppColor.blackText: AppColor.black,
                            border: isSelected
                                ? Border.all(color: AppColor.white, width: 1)
                                : null,
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                giftOptions[index],
                                style: FontHelper.f16w500MediumStyle.copyWith(
                                  color: AppColor.white,
                                ),
                              ),
                              if (isSelected)
                             Container(
                               width: 12.w,
                               height: 12.h,
                               decoration: BoxDecoration(
                                 shape: BoxShape.circle,
                                 color: AppColor.white,
                                 border: Border.all(width: 3.w,
                                 color: AppColor.white.withOpacity(0.08)
                                 )
                               ),
                             )
                            ],
                          ),
                        ),
                      );
                    }),
                  ),

                  16.heightSpace,
                  PrimaryButton(
                    onTap: () {
                      if (selectedIndex != -1) {
                        Navigator.pop(context, giftOptions[selectedIndex]);
                      }
                    },
                    childWidget: Text("Submit",
                      style: FontHelper.f16w500MediumStyle.copyWith(
                          color: AppColor.black
                      ),                    ),
                    bgColor: AppColor.white,
                    width: double.infinity,
                    height: 56.h,
                    borderRadius: 100.r,
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
