import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';
import 'package:wink_up/generated/assets.dart';

class FriendsListView extends StatelessWidget {
  const FriendsListView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> friends = [
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
      {'name': 'Courtney Tess', 'since': 'nov 23'},
    ];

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
              'Friends List',
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ],
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        itemCount: friends.length,
        itemBuilder: (context, index) {
          final friend = friends[index];
          return FriendListItem(
            name: friend['name']!,
            sinceDate: friend['since']!,
            profileAsset: Assets.imagesHomeGroup,
            onRemove: () {
              print('Removing ${friend['name']}');
            },
          );
        },

        separatorBuilder: (context, index) {
          return Divider(
            color: AppColor.white.withOpacity(0.05),
            thickness: 1,
          );
        },
      )

    );
  }
}

class FriendListItem extends StatelessWidget {
  final String name;
  final String sinceDate;
  final String profileAsset;
  final VoidCallback onRemove;

  const FriendListItem({
    super.key,
    required this.name,
    required this.sinceDate,
    required this.profileAsset,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 36.w,
            height: 36.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              image: DecorationImage(
                image: AssetImage(profileAsset),
                fit: BoxFit.cover,
              ),
            ),
          ),
          12.widthSpace,
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                name,
                style: FontHelper.f14w500MediumStyle
              ),
              2.heightSpace,
              Text(
                'Friends since $sinceDate',
                style: FontHelper.f12w500MediumStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                ),
              ),
            ],
          ),
          const Spacer(),
          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 17.w,vertical: 8.5.h),
            child: SizedBox(

              height: 36.h,
              child: TextButton(
                onPressed: onRemove,
                style: TextButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  backgroundColor: AppColor.black,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: BorderSide(
                      color: AppColor.white.withOpacity(0.05),
                      width: 1.0,
                    ),
                  ),
                ),
                child: Text(
                  'Remove',
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
