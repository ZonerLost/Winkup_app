import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';

class HelpAndSupportView extends StatelessWidget {
  const HelpAndSupportView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, String>> faqs = [
      {
        'question': 'What is Wink Up?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
      {
        'question': 'Lorem ipsum dolor iust amet?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
      {
        'question': 'Lorem ipsum dolor iust amet?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
      {
        'question': 'Lorem ipsum dolor iust amet?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
      {
        'question': 'Lorem ipsum dolor iust amet?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
      {
        'question': 'Lorem ipsum dolor iust amet?',
        'answer':
        'Lorem ipsum dolor sit amet, consectetur adipiscing elit, sed do eiusmod tempor incididunt ut labore et dolore magna aliqua.',
      },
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
              'Help & Support',
              style: FontHelper.defaultTextStyle
            ),
          ],
        ),
      ),
      body: ListView.builder(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
        itemCount: faqs.length,
        itemBuilder: (context, index) {
          final faq = faqs[index];
          final bool isInitiallyExpanded = index == 0;
          return FaqItem(
            question: faq['question']!,
            answer: faq['answer']!,
            isInitiallyExpanded: isInitiallyExpanded,
          );
        },
      ),
    );
  }
}

class FaqItem extends StatefulWidget {
  final String question;
  final String answer;
  final bool isInitiallyExpanded;

  const FaqItem({
    super.key,
    required this.question,
    required this.answer,
    this.isInitiallyExpanded = false,
  });

  @override
  State<FaqItem> createState() => _FaqItemState();
}

class _FaqItemState extends State<FaqItem> {
  late bool _isExpanded;

  @override
  void initState() {
    super.initState();
    _isExpanded = widget.isInitiallyExpanded;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: AppColor.white.withOpacity(0.05),
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Column(
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  _isExpanded = !_isExpanded;
                });
              },
              borderRadius: BorderRadius.circular(20.r),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        widget.question,
                        style: FontHelper.f14w500MediumStyle.copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    // Plus/Minus Icon
                    Icon(
                     Icons.add,
                      color: AppColor.white,
                      size: 26.w,
                    ),
                  ],
                ),
              ),
            ),

            AnimatedCrossFade(
              duration: const Duration(milliseconds: 300),
              crossFadeState: _isExpanded ? CrossFadeState.showFirst : CrossFadeState.showSecond,
              firstChild: Padding(
                padding: EdgeInsets.fromLTRB(15.w, 0, 15.w, 15.h),
                child: Text(
                  widget.answer,
                  style: FontHelper.f14w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.6),
                    height: 1.4,
                  ),
                ),
              ),
              secondChild: Container(),
            ),
          ],
        ),
      ),
    );
  }
}