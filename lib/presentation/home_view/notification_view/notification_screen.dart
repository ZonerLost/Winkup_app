import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:wink_up/core/configs/colors/app_colors.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/presentation/home_view/widgets/notification_widget.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  List<String> titles = [
    "Account Created!",
    "Account Upgraded",
    "New Update!",
    "Match Found!",
    "Time to Celebrate",
  ];

  List<String> subtitles = [
    "Your account has been created.",
    "Your account has been Upgraded.",
    "WinkUp has a new update check out.",
    "You have found Julie Paik.",
    "Over 3 million peoples are connecting on WinkUp!",
  ];

  List<String> avatarTexts = ["A", "D", "D", "D", "D"];

  List<String> times = [
    "12:33 am",
    "12:33 am",
    "12:33 am",
    "12:33 am",
    "12:33 am",
  ];

  List<Color> avatarColors = [
    AppColor.textGreen.withOpacity(0.10),
    AppColor.textGreen.withOpacity(0.10),
    AppColor.textGreen.withOpacity(0.10),
    AppColor.white.withOpacity(0.10),
    AppColor.white.withOpacity(0.10),
  ]; // Avatar background colors

  List<Color> avatarTextColors = [
    AppColor.textGreen,
    AppColor.textGreen,
    AppColor.textGreen,
    AppColor.white,
    AppColor.white,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 22.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Notification", style: FontHelper.f24w500MediumStyle),
            20.heightSpace,

            ListView.builder(
              shrinkWrap: true,
              itemCount: titles.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 6.0),
                  child: Dismissible(
                    key: ValueKey(titles[index]),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      padding: EdgeInsets.only(right: 20.w),
                      alignment: Alignment.centerRight,
                      child: Icon(Icons.delete, color: Colors.red, size: 28.sp),
                    ),
                    onDismissed: (direction) {
                      setState(() {
                        titles.removeAt(index);
                        subtitles.removeAt(index);
                        avatarTexts.removeAt(index);
                        times.removeAt(index);
                        avatarColors.removeAt(index);
                      });
                    },
                    child: NotificationTile(
                      textColor: avatarTextColors[index],
                      title: titles[index],
                      subtitle: subtitles[index],
                      time: times[index],
                      avatarText: avatarTexts[index],
                      avatarColor: avatarColors[index],
                    ),
                  ),
                );
              },
            ),
            16.heightSpace,
            Text(
              "Yesterday",
              style: FontHelper.f12w500MediumStyle.copyWith(
                color: AppColor.white.withOpacity(0.50),
              ),
            ),
            6.heightSpace,
            NotificationTile(
              title: "Match Found!",
              subtitle: "You have found Julie Paik.",
              time: "12:33 am",
              avatarText: "D",
              avatarColor: AppColor.white.withOpacity(0.10),
              textColor: AppColor.white,
            ),
          ],
        ),
      ),
    );
  }
}
