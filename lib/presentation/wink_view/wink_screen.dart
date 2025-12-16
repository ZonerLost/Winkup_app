import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';

import '../../core/configs/font_style.dart';

class WinkScreen extends StatefulWidget {
  const WinkScreen({super.key});

  @override
  State<WinkScreen> createState() => _WinkScreenState();
}

class _WinkScreenState extends State<WinkScreen> {
  final List<String> images = [
    Assets.imagesWinkOne,
    Assets.imagesWinkTwo,
    Assets.imagesWinkOne,
    Assets.imagesWinkTwo,
    Assets.imagesWinkOne,
    Assets.imagesWinkTwo,
  ];

  @override
  Widget build(BuildContext context) {
    double itemWidth = (MediaQuery.of(context).size.width - 22.w * 2 - 12.w) / 2;

    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 22.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("New Winks", style: FontHelper.f24w500MediumStyle),
            SizedBox(height: 20.h),
            Expanded(
              child: GridView.builder(
                itemCount: images.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12.h,
                  crossAxisSpacing: 12.w,
                  childAspectRatio: itemWidth / 200.h, // width / height
                ),
                itemBuilder: (context, index) {
                  return Container(
                    height: 200.h,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16.r),
                      image: DecorationImage(
                        image: AssetImage(images[index]),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16.r),
                      child: Stack(
                        children: [
                          // Gradient overlay
                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.6),
                                ],
                              ),
                            ),
                          ),

                          // Text at the bottom
                          Positioned(
                            bottom: 8.h,
                            left: 8.w,
                            right: 8.w,
                            child: Text(
                              "Jenifer Ashley, 22",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14.sp,
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
