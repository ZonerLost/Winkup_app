import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/presentation/chat/widgets/block_bottomsheet.dart';
import 'package:wink_up/presentation/chat/widgets/report_bottomsheet.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../generated/assets.dart';

class ChatRoomView extends StatelessWidget {
  const ChatRoomView({super.key});

  void showReportSheet() {
    Get.bottomSheet(
      const ReportUserBottomSheet(),
      isScrollControlled: true,
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leadingWidth: 120.w,

        leading: Row(
          children: [
10.widthSpace,
            GestureDetector(
              onTap: () => Get.back(),
              child: Container(
                width: 40.w,
                height: 40.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColor.borderColors, width: 1),
                ),
                child: Center(
                  child: Icon(Icons.arrow_back, color: AppColor.white, size: 18.w),
                ),
              ),
            ),

            28.widthSpace,

            /// Profile Image
            Container(
              width: 42.w,
              height: 42.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                image: DecorationImage(
                  image: AssetImage(Assets.imagesHomePic),
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ],
        ),

        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Courtney Tess",
              style: FontHelper.f16w500MediumStyle.copyWith(
                color: AppColor.white,
                fontSize: 18.sp,
              ),
            ),
            4.heightSpace,
            Text(
              "Last Seen 8:00 pm",
              style: FontHelper.f12w500MediumStyle.copyWith(
                color: AppColor.white70Color,
              ),
            ),
          ],
        ),

        /// 3 Dots menu
        actions: [
          PopupMenuButton(
            color: AppColor.white.withOpacity(0.05),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12.r),
            ),
            icon: Icon(Icons.more_vert, color: AppColor.white, size: 22.w),

            itemBuilder: (context) => [
              PopupMenuItem(
                child: Text("Clear Chat",
                    style: TextStyle(color: AppColor.white, fontSize: 14.sp)),
              ),
              PopupMenuItem(
                onTap: (){
                  showBlockSheet();
                },
                child: Text("Block User",
                    style: TextStyle(color: AppColor.white, fontSize: 14.sp)),
              ),
              PopupMenuItem(
                onTap: (){
                  showReportSheet();
                },
                child: Text("Report User",
                    style: TextStyle(color: AppColor.white, fontSize: 14.sp)),
              ),
            ],
          ),
          SizedBox(width: 8.w),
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