import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../generated/assets.dart';

class GroupChatRoomView extends StatelessWidget {
  const GroupChatRoomView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading:GestureDetector(
          onTap: () => Get.back(),
          child: Padding(
            padding: EdgeInsets.only(right: 12.w),
            child:
            Container(
              width: 48.w,
              height: 48.h,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.borderColors,width: 1)
              ),
              child: Center(
                child: IconButton(
                  icon: Icon(Icons.arrow_back, color: AppColor.white, size: 15.w),
                  onPressed: () => Get.back(),
                ),
              ),
            ),
          ),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "VIP Table Group",
              style: FontHelper.f16w500MediumStyle.copyWith(
                color: AppColor.white,
                fontSize: 18.sp,
              ),
            ),
            4.heightSpace,
            Text(
              "• Online",
              style: FontHelper.f12w500MediumStyle.copyWith(
                color: AppColor.white70Color,
              ),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Switch(

              value: true,
              onChanged: (val) {
              },
              activeColor: AppColor.white,
              activeTrackColor: AppColor.white.withOpacity(0.5),
              inactiveThumbColor: AppColor.white,
              inactiveTrackColor: AppColor.white.withOpacity(0.5),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              children: const [
                DateSeparator(date: "Yesterday"),
                ChatMessageBubble(
                  message: "Hello there ! Hope you are doing well",
                  time: "12:22 am",
                  isMe: false,
                ),
                ChatMessageBubble(
                  message:
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt",
                  time: "12:22 am",
                  isMe: false,
                ),

                ChatMessageBubble(
                  message: "I'm doing good",
                  time: "12:22 am",
                  isMe: true,
                ),
              ],
            ),
          ),
          // Input Field
          ChatInputField(),
        ],
      ),
    );
  }
}


class DateSeparator extends StatelessWidget {
  final String date;

  const DateSeparator({super.key, required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 20.h),
      child: Center(
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
          decoration: BoxDecoration(
            color: AppColor.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.r),
          ),
          child: Text(
            date,
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white.withOpacity(0.8),
            ),
          ),
        ),
      ),
    );
  }
}

class ChatMessageBubble extends StatelessWidget {
  final String message;
  final String time;
  final bool isMe;

  const ChatMessageBubble({
    super.key,
    required this.message,
    required this.time,
    required this.isMe,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 4.h),
        child: Column(
          crossAxisAlignment: isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Container(
              constraints: BoxConstraints(maxWidth: 0.7.sw),
              padding: EdgeInsets.all(12.w),
              decoration: BoxDecoration(
                color: isMe ? AppColor.white : AppColor.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12.r
                ),
              ),
              child: Text(
                message,
                style: FontHelper.f14w500MediumStyle.copyWith(
                  color: isMe ? AppColor.black : AppColor.white,
                ),
              ),
            ),
            4.heightSpace,
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  time,
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.5),
                  ),
                ),
                4.widthSpace,
                Icon(
                  Icons.done_all,
                  size: 16.sp,
                  color: AppColor.white.withOpacity(0.5),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class ChatInputField extends StatelessWidget {
  const ChatInputField({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
      decoration: BoxDecoration(
        color: AppColor.black,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14,vertical: 14),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.r),
              color: AppColor.white.withOpacity(0.05),
            ),
            child: Image.asset(
              Assets.iconsHome6,width: 24.w,height: 24.h,
            ),
          ),
          5.widthSpace,
          Expanded(
            child: Container(
              height: 48.h,
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColor.white.withOpacity(0.05),
                borderRadius: BorderRadius.circular(25.r),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: FontHelper.f14w500MediumStyle.copyWith(
                        // color: AppColor.white.withOpacity(0.05),
                      ),
                      decoration: InputDecoration(
                        hintText: "Type your message here...",
                        hintStyle: FontHelper.f14w500MediumStyle.copyWith(
                          color: AppColor.white70Color,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  // Camera Icon
                  Padding(
                    padding: EdgeInsets.only(left: 8.w),
                    child: Image.asset(Assets.iconsCamera,width: 22.w,height: 22.h,)
                  ),
                ],
              ),
            ),
          ),
          10.widthSpace,
          Container(
            width: 48.w,
            height: 48.h,
            decoration: BoxDecoration(
              color: AppColor.white,
              borderRadius: BorderRadius.circular(12.r)
            ),
            child: Center(
              child: Image.asset(Assets.iconsSend,width: 24.w,height: 24.h,)
            ),
          ),
        ],
      ),
    );
  }
}