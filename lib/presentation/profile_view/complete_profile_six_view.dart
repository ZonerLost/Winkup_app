import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/presentation/profile_view/complete_profile_seven_view.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import 'package:image_picker/image_picker.dart';

import '../../generated/assets.dart';

class ProfileProgressBar extends StatelessWidget {
  final int currentStep;
  final int totalSteps;

  const ProfileProgressBar({
    super.key,
    required this.currentStep,
    this.totalSteps = 9,
  });

  @override
  Widget build(BuildContext context) {
    final double progress = currentStep / totalSteps;

    return Expanded(
      child: Center(
        child: SizedBox(
          width: 200.w,
          child: LinearProgressIndicator(
            borderRadius: BorderRadius.circular(30.r),
            value: progress,
            minHeight: 8.h,
            backgroundColor: AppColor.blackText,
            valueColor: const AlwaysStoppedAnimation<Color>(AppColor.white),
          ),
        ),
      ),
    );
  }
}

class PicturePreviewSlot extends StatelessWidget {
  final String? imagePath;
  final VoidCallback? onRemove;

  const PicturePreviewSlot({super.key, this.imagePath, this.onRemove});

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null;
    return Container(
      width: 50.w,
      height: 50.h,
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(
          color: hasImage ? AppColor.white : AppColor.borderColors,
          width: 1.0,
        ),
      ),
      child: hasImage
          ? Stack(
              fit: StackFit.expand,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.r),
                  child: Container(color: AppColor.white.withOpacity(0.7)),
                ),
                Positioned(
                  top: 0,
                  right: 0,
                  child: GestureDetector(
                    onTap: onRemove,
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      decoration: BoxDecoration(
                        color: AppColor.black.withOpacity(0.7),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        Icons.close,
                        size: 12.w,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                ),
                Center(
                  child: Icon(Icons.person, size: 30.w, color: AppColor.white),
                ),
              ],
            )
          : Center(
              child: Icon(
                Icons.person_outline,
                size: 30.w,
                color: AppColor.borderColors,
              ),
            ),
    );
  }
}

class PictureGridItem extends StatelessWidget {
  final String? imagePath;
  final VoidCallback onTap;
  final VoidCallback? onRemove;
  final double size;

  const PictureGridItem({
    super.key,
    this.imagePath,
    required this.onTap,
    this.onRemove,
    this.size = 150,
  });

  @override
  Widget build(BuildContext context) {
    final hasImage = imagePath != null;

    return GestureDetector(
      onTap: hasImage ? onRemove : onTap,
      child: Container(
        width: size.w,
        height: size.h,
        decoration: BoxDecoration(
          color: AppColor.black,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(color: AppColor.borderColors, width: 1.0),
        ),
        child: hasImage
            ? Stack(
                fit: StackFit.expand,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: AppColor.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(15.r),
                      border: Border.all(color: AppColor.white, width: 2.0),
                    ),
                    child: Center(
                      child: Icon(
                        Icons.person,
                        size: 60.w,
                        color: AppColor.white,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 8.h,
                    right: 8.w,
                    child: GestureDetector(
                      onTap: onRemove,
                      child: Container(
                        padding: EdgeInsets.all(4.w),
                        decoration: BoxDecoration(
                          color: AppColor.black.withOpacity(0.7),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 16.w,
                          color: AppColor.white,
                        ),
                      ),
                    ),
                  ),
                ],
              )
            : Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.add_a_photo_outlined,
                    size: 40.w,
                    color: AppColor.white,
                  ),
                  5.heightSpace,
                  Text(
                    'Add more',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class CompleteProfileSixView extends StatefulWidget {
  const CompleteProfileSixView({super.key});

  @override
  State<CompleteProfileSixView> createState() => _CompleteProfileSixViewState();
}

class _CompleteProfileSixViewState extends State<CompleteProfileSixView> {
  final currentStep = 6;
  final totalSteps = 9;

  final RxList<String> _pictures = <String>[].obs;

  final maxPictures = 5;

  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImage() async {
    if (_pictures.length >= maxPictures) return;

    final XFile? pickedFile = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (pickedFile != null) {
      _pictures.add(pickedFile.path);
    }
  }

  void _removeImage(int index) {
    if (index >= 0 && index < _pictures.length) {
      _pictures.removeAt(index);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: AppColor.black,
        title: Padding(
          padding: EdgeInsets.symmetric(vertical: 10.h),
          child: Row(
            children: [
              GestureDetector(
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

              ProfileProgressBar(
                currentStep: currentStep,
                totalSteps: totalSteps,
              ),
              GestureDetector(
                onTap: () {},
                child: Padding(
                  padding: EdgeInsets.only(left: 12.w),
                  child: Text(
                    'Skip',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontWeight: FontWeight.w500,
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Add your Pictures',
                style: FontHelper.f24w500.copyWith(color: AppColor.white),
              ),
              5.heightSpace,
              Text(
                'Maximize your photos and get you want.',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.7),
                  fontSize: 14.sp,
                ),
              ),
              30.heightSpace,
              Obx(() {
                final hasPictures = _pictures.isNotEmpty;
                final mainImage = hasPictures ? _pictures.last : null;

                return hasPictures
                    ? Row(
                        children: [
                          GestureDetector(
                            onTap: _pickImage,
                            child: Container(
                              width: 80.w,
                              height: 250.h,
                              decoration: BoxDecoration(
                                color: AppColor.black,
                                borderRadius: BorderRadius.circular(15.r),
                                border: Border.all(color: AppColor.borderColors),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Icon(
                                    Icons.add,
                                    size: 28.w,
                                    color: AppColor.white.withOpacity(0.5),
                                  ),
                                  Text(
                                    'Add more',
                                    style: FontHelper.defaultTextStyle.copyWith(
                                      color: AppColor.white.withOpacity(0.5),
                                      fontSize: 10.sp,
                                      letterSpacing: 1.0,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          15.widthSpace,
                          Expanded(
                            child: Container(
                              height: 250.h,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15.r),
                                border: Border.all(
                                  color: AppColor.white,
                                  width: 2,
                                ),
                              ),
                              child: Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.file(
                                    File(mainImage!),
                                    fit: BoxFit.cover,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      )
                    : GestureDetector(
                        onTap: _pickImage,
                        child: Container(
                          width: double.infinity,
                          height: 250.h,
                          decoration: BoxDecoration(
                            color: AppColor.blackText,
                            borderRadius: BorderRadius.circular(15.r),
                            border: Border.all(color: AppColor.borderColors),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.add,
                                size: 50.w,
                                color: AppColor.white,
                              ),
                              SizedBox(height: 8.h),
                              Text(
                                "Add Image",
                                style: TextStyle(
                                  color: AppColor.white,
                                  fontSize: 16.sp,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
              }),

              30.heightSpace,

              Text(
                'PREVIEW',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white.withOpacity(0.5),
                  fontSize: 14.sp,
                  letterSpacing: 1.0,
                ),
              ),
              15.heightSpace,

              Obx(() {
                return Row(
                  children: List.generate(5, (index) {
                    final imagePath = index < _pictures.length
                        ? _pictures[index]
                        : null;

                    return Padding(
                      padding: EdgeInsets.only(right: 12.w),
                      child: Container(
                        width: 50.w,
                        height: 50.h,
                        clipBehavior: Clip.antiAlias,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          border: Border.all(color: AppColor.blackText),
                        ),
                        child: imagePath != null
                            ? Stack(
                                fit: StackFit.expand,
                                children: [
                                  Image.file(
                                    File(imagePath),
                                    fit: BoxFit.cover,
                                  ),
                                  Center(
                                    child: GestureDetector(
                                      onTap: () => _removeImage(index),
                                      child: Image.asset(
                                        Assets.iconsDelete,
                                        width: 24.w,
                                        height: 24.w,
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            : Center(
                                child: Image.asset(Assets.iconsPerson, width: 24.w),
                              ),
                      ),
                    );
                  }),
                );
              }),

              const Spacer(),

              Obx(() {
                final isEnabled = _pictures.isNotEmpty;

                return PrimaryButton(
                  onTap: isEnabled ? () {
                    Get.to(CompleteProfileSevenView());

                  } : () {
                    Get.to(CompleteProfileSevenView());

                  },
                  width: double.infinity,
                  bgColor: AppColor.white,
                  borderRadius: 30.0,
                  childWidget: Text(
                    'Next',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.black,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              }),
              30.heightSpace,
            ],
          ),
        ),
      ),
    );
  }
}
