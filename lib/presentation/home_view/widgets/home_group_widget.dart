import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wink_up/core/configs/colors/app_colors.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/presentation/home_view/widgets/swipe_widget.dart';
import '../../../generated/assets.dart';

class HomeGroupWidget extends StatefulWidget {
  const HomeGroupWidget({super.key});

  @override
  State<HomeGroupWidget> createState() => _HomeGroupWidgetState();
}

class _HomeGroupWidgetState extends State<HomeGroupWidget> {
  final PageController _pageController = PageController();
  int currentIndex = 0;

  final List<String> images = [
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,
    Assets.imagesHomeGroup,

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
                  fit: BoxFit.cover,
                ),

                Container(
                  width: double.infinity,
                  height: 420.h,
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
                          "Group Name",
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





