import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../core/global_components/custom_search_bar.dart';
import 'chat_room_view.dart';
import 'group_chat_room_view.dart';

class MessagesView extends StatefulWidget {
  MessagesView({super.key});

  @override
  State<MessagesView> createState() => _MessagesViewState();
}

class _MessagesViewState extends State<MessagesView> {
  int selectedTab = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          "Chats",
          style: FontHelper.f16BoldStyle.copyWith(
            color: AppColor.white,
            fontSize: 24.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Search bar
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: CustomSearchBar(),
          ),

          20.heightSpace,

          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              "New Connection",
              style: FontHelper.f16w500MediumStyle.copyWith(
                color: AppColor.white.withOpacity(0.7),
                fontSize: 14.sp,
              ),
            ),
          ),

          12.heightSpace,

          /// Horizontal New Connection List
          SizedBox(
            height: 100.h,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              itemCount: 8,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.only(right: 4.w),
                  child: ConnectionPill(
                    name: _connectionNames[index % _connectionNames.length],
                    imagePath: Assets.iconsProfile,
                    isOnline: index % 3 != 0,
                  ),
                );
              },
            ),
          ),

          /// TABS row
          Row(
            children: [
              TabButton(
                title: "Chats",
                isSelected: selectedTab == 0,
                onTap: () {
                  setState(() {
                    selectedTab = 0;
                  });
                },
              ),
              TabButton(
                title: "My Groups",
                isSelected: selectedTab == 1,
                onTap: () {
                  setState(() {
                    selectedTab = 1;
                  });
                },
              ),
            ],
          ),

          16.heightSpace,
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              children: [
                Expanded(
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    height: 2.h,
                    color: selectedTab == 0
                        ? AppColor.white
                        : Colors.white.withOpacity(0.1),
                  ),
                ),
                Expanded(
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    height: 2.h,
                    color: selectedTab == 1
                        ? AppColor.white
                        : Colors.white.withOpacity(0.1),
                  ),
                ),
              ],
            ),
          ),
          10.heightSpace,

          /// Chats list
          selectedTab == 0
              ? Expanded(
                  child: ListView.separated(
                    itemCount: _chatMessages.length,
                    separatorBuilder: (context, index) => Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.white.withOpacity(0.05),
                    ),
                    itemBuilder: (context, index) {
                      final message = _chatMessages[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
                        child: GestureDetector(
                          onTap: () {
                            Get.to(ChatRoomView());
                          },
                          child: ChatListItem(
                            imagePath: Assets.iconsProfile,
                            name: message['name']!,
                            message: message['message']!,
                            time: message['time']!,
                          ),
                        ),
                      );
                    },
                  ),
                )
              : Expanded(
                  child: ListView.separated(
                    itemCount: _chatMessages.length,
                    separatorBuilder: (context, index) => Container(
                      height: 1,
                      width: double.infinity,
                      color: Colors.white.withOpacity(0.05),
                    ),
                    itemBuilder: (context, index) {
                      final message = _chatMessages[index];
                      return Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
                        child: GestureDetector(
                          onTap: () {
                            Get.to(GroupChatRoomView());
                          },
                          child: ChatListItem(
                            imagePath: Assets.iconsProfile,
                            name: message['name']!,
                            message: message['message']!,
                            time: message['time']!,
                          ),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  final List<String> _connectionNames = [
    "Sarah P.",
    "Bessie P.",
    "Tanya K.",
    "Lily A.",
    "Yvonne K.",
    "Chris H.",
    "David S.",
    "Emma L.",
  ];

  final List<Map<String, dynamic>> _chatMessages = [
    {
      'name': 'Courtney Tess',
      'message': 'Hello! What\'s happening?',
      'time': '12:22 am',
      'isRead': true,
    },
    {
      'name': 'Vip Table Group',
      'message': '',
      'time': '12:22 am',
      'isRead': true,
    },
    {
      'name': 'Kristin Edward',
      'message': 'Hello! What\'s happening?',
      'time': '12:22 am',
      'isRead': true,
    },
    {
      'name': 'Tanya Khan',
      'message': 'Hello! What\'s happening?',
      'time': '12:22 am',
      'isRead': true,
    },
    {
      'name': 'Lily Awsap',
      'message': 'Hello! What\'s happening?',
      'time': '12:22 am',
      'isRead': true,
    },
  ];
}

/// New Connection UI
class ConnectionPill extends StatelessWidget {
  final String name;
  final String imagePath;
  final bool isOnline;

  const ConnectionPill({
    super.key,
    required this.name,
    required this.imagePath,
    this.isOnline = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 63.w,
      child: Column(
        children: [
          Stack(
            children: [
              ClipOval(
                child: Image.asset(
                  imagePath,
                  width: 36.w,
                  height: 36.h,
                  fit: BoxFit.cover,
                ),
              ),
              if (isOnline)
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: Container(
                    width: 10.w,
                    height: 10.h,
                    decoration: BoxDecoration(
                      color: AppColor.textGreen,
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColor.white, width: 2.w),
                    ),
                  ),
                ),
            ],
          ),
          9.heightSpace,
          Text(
            name,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: FontHelper.f12w500MediumStyle.copyWith(
              color: AppColor.white,
            ),
          ),
        ],
      ),
    );
  }
}

/// Tabs UI
class TabButton extends StatelessWidget {
  final String title;
  final bool isSelected;
  final VoidCallback onTap;

  const TabButton({
    super.key,
    required this.title,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width / 2,
      child: GestureDetector(
        onTap: onTap,
        child: Center(
          child: Text(
            title,
            style: FontHelper.f16w500MediumStyle.copyWith(
              color: isSelected
                  ? AppColor.white
                  : AppColor.white.withOpacity(0.5),
              fontSize: 18.sp,
            ),
          ),
        ),
      ),
    );
  }
}

/// Chat list row
class ChatListItem extends StatelessWidget {
  final String imagePath;
  final String name;
  final String message;
  final String time;

  const ChatListItem({
    super.key,
    required this.imagePath,
    required this.name,
    required this.message,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
      child: Row(
        children: [
          ClipOval(
            child: Image.asset(
              imagePath,
              width: 36.w,
              height: 36.h,
              fit: BoxFit.cover,
            ),
          ),
          8.widthSpace,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FontHelper.f14w500MediumStyle.copyWith(
                    color: AppColor.white,
                  ),
                ),
                4.heightSpace,
                Text(
                  message,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.7),
                  ),
                ),
              ],
            ),
          ),
          12.widthSpace,

          /// time + double tick
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                time,
                style: FontHelper.f12w500MediumStyle.copyWith(
                  color: AppColor.white.withOpacity(0.5),
                ),
              ),
              4.heightSpace,
              Icon(
                Icons.done_all,
                size: 18.sp,
                color: AppColor.white.withOpacity(0.5),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
