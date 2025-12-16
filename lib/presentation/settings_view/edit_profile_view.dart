import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';

import '../../core/configs/colors/app_colors.dart';
import '../../core/configs/font_style.dart';
import '../../core/global_components/customfield_component.dart';
import '../../core/global_components/primary_button.dart';
import '../../core/utils/extensions.dart';
import '../../generated/assets.dart';
import '../color_test/color_test.dart';
import '../human_test/human_test.dart';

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

    return SizedBox(
      width: double.infinity,
      child: LinearProgressIndicator(
        borderRadius: BorderRadius.circular(30.r),
        value: progress,
        minHeight: 8.h,
        backgroundColor: AppColor.white.withOpacity(0.05),
        valueColor: const AlwaysStoppedAnimation<Color>(AppColor.white),
      ),
    );
  }
}

class EditProfileView extends StatefulWidget {
  const EditProfileView({super.key});

  @override
  State<EditProfileView> createState() => _EditProfileViewState();
}

class _EditProfileViewState extends State<EditProfileView> {
  final currentStep = 3;
  final totalSteps = 9;

  final dateOfBirthController = TextEditingController(text: 'Oct 20, 1999');
  final businessNameController = TextEditingController();
  final bioController = TextEditingController();
  final aboutController = TextEditingController();
  final goalsController = TextEditingController();
  final interestController = TextEditingController();
  final studyController = TextEditingController();
  final relationController = TextEditingController();
  final livesController = TextEditingController();
  final professionController = TextEditingController();
  final lengthController = TextEditingController();
  final colorController = TextEditingController();
  final RxString selectedStatus = ''.obs;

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
                  child: Container(
                    width: 48.w,
                    height: 48.h,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColor.borderColors,
                        width: 1,
                      ),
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
              ),
              Text(
                'Edit Profile',
                style: FontHelper.defaultTextStyle.copyWith(
                  color: AppColor.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 16.sp,
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Complete your Profile',
                  style: FontHelper.defaultTextStyle.copyWith(
                    color: AppColor.white,
                  ),
                ),
                16.heightSpace,

                ProfileProgressBar(
                  currentStep: currentStep,
                  totalSteps: totalSteps,
                ),

                8.heightSpace,
                Text(
                  '70% / 100',
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white,
                  ),
                ),
                24.heightSpace,

                _buildImageGrid(),
                18.heightSpace,
                CustomFieldComponents(
                  controller: dateOfBirthController,
                  hint: 'Date of Birth',
                  enabled: true,
                  onTap: () {},
                  suffixIconWidget: const Icon(
                    Icons.calendar_month,
                    color: AppColor.white,
                  ),
                ),
                20.heightSpace,

                SizedBox(
                  height: 120.h,
                  child: CustomFieldComponents(hintText: "Lorem ipsum dolor ist amet",
                    controller: bioController,
                    hint: 'Biography',
                  ),
                ),
                20.heightSpace,

                SizedBox(
                  height: 120.h,
                  child: CustomFieldComponents(
                    controller: aboutController,
                    hintText: "Lorem ipsum dolor ist amet",
                    hint: 'About Me',
                  ),
                ),
                20.heightSpace,

                SizedBox(
                  height: 120.h,
                  child: CustomFieldComponents(
                    controller: interestController,
                    hint: 'Interests',
                    hintText: "Lorem ipsum dolor ist amet",
                  ),
                ),
                20.heightSpace,

                SizedBox(
                  height: 120.h,
                  child: CustomFieldComponents(
                    controller: goalsController,
                    hint: 'Goals',
                    hintText: "Lorem ipsum dolor ist amet",
                  ),
                ),
                20.heightSpace,
                GestureDetector(
                  onTap: (){
                    Get.to(HumanTestScreen());
                  },
                  child: Container(
                    // height: 72.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 18.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: AppColor.white.withOpacity(0.05)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Human Design",
                                style: FontHelper.defaultTextStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                              5.heightSpace,
                              Text(
                                "Make the Human design test here",
                                style: FontHelper.f12w500MediumStyle.copyWith(
                                  color: AppColor.white.withOpacity(0.7),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          Icons.arrow_forward_ios,
                          size: 20.w,
                          color: AppColor.white,
                        ),
                      ],
                    ),
                  ),
                ),
                12.heightSpace,
                GestureDetector(
                  onTap: (){
                    Get.to(ColorTestScreen());

                  },
                  child: Container(
                    // height: 72.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 20.w,
                      vertical: 18.h,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(color: AppColor.white.withOpacity(0.05)),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Color Test",
                                style: FontHelper.defaultTextStyle,
                                overflow: TextOverflow.ellipsis,
                              ),
                              5.heightSpace,
                              Text(
                                "Make the Color design test here",
                                style: FontHelper.f12w500MediumStyle.copyWith(
                                  color: AppColor.white.withOpacity(0.7),
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),

                        Icon(
                          Icons.arrow_forward_ios,
                          size: 20.w,
                          color: AppColor.white,
                        ),
                      ],
                    ),
                  ),
                ),

                12.heightSpace,
                Text(
                  "PERSONAL INFORMATION",
                  style: FontHelper.f12w500MediumStyle.copyWith(
                    color: AppColor.white.withOpacity(0.60),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: studyController,
                  hint: 'Studies',
                  hintText: "Type here...",
                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: relationController,
                  hint: 'Relationship status',
                  hintText: "Type here...",

                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: livesController,
                  hint: 'Lives in',
                  hintText: "Type here...",

                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: professionController,
                  hint: 'Profession',
                  hintText: "Type here...",

                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: lengthController,
                  hint: 'Length',
                  hintText: "Type here...",

                ),
                8.heightSpace,
                CustomFieldComponents(
                  controller: colorController,
                  hint: 'Color Profile',
                  hintText: "Red",

                ),
                17.heightSpace,

                PrimaryButton(
                  onTap: () {},
                  height: 56.h,
                  width: double.infinity,
                  bgColor: AppColor.white70Color,
                  borderRadius: 100.r,
                  childWidget: Text(
                    'Update',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.black,
                    ),
                  ),
                ),
                17.heightSpace,

              ],
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildImageGrid() {
  return Wrap(
    spacing: 10.w,
    runSpacing: 10.h,
    children: [
      _buildImagePlaceholder(Assets.imagesHomeGroup),
      _buildImagePlaceholder(Assets.imagesHomeGroup),
      _buildImagePlaceholder(Assets.imagesHomeGroup),
      _buildImagePlaceholder(Assets.imagesHomeGroup),

      _addImageBox(),
      _addImageBox(),
    ],
  );
}

Widget _buildImagePlaceholder(String imagePath) {
  return Container(
    width: 100.w,
    height: 100.h,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(color: AppColor.white.withOpacity(0.1), width: 1),
      image: DecorationImage(image: AssetImage(imagePath), fit: BoxFit.cover),
    ),
  );
}

Widget _addImageBox() {
  return Container(
    width: 100.w,
    height: 100.h,
    decoration: BoxDecoration(
      color: AppColor.black,
      borderRadius: BorderRadius.circular(15.r),
      border: Border.all(color: AppColor.white),
    ),
    child: Center(
      child: Icon(Icons.add, color: AppColor.white, size: 24.w),
    ),
  );
}
