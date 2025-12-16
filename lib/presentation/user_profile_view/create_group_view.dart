import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import 'package:wink_up/generated/assets.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import '../../core/global_components/custom_search_bar.dart';
import '../../core/global_components/customfield_component.dart';

class CreateGroupView extends StatefulWidget {
  const CreateGroupView({super.key});

  @override
  State<CreateGroupView> createState() => _CreateGroupViewState();
}

class _CreateGroupViewState extends State<CreateGroupView> {
  final nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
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
              'Create Group',
              style: FontHelper.defaultTextStyle.copyWith(
                color: AppColor.white,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  17.heightSpace,

                  Text(
                    'Add Group Pictures',
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontSize: 18.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  17.heightSpace,

                  _buildImageGrid(),

                  30.heightSpace,

                  CustomFieldComponents(
                    controller: nameController,
                    hint: 'Group Name',
                    hintText: "Friends Forever",
                  ),

                  20.heightSpace,
                  SizedBox(
                    height: 120.h,
                    child: CustomFieldComponents(
                      controller: nameController,
                      hint: 'Group Bio',
                      hintText: "Lorem ipsum dolor ist amet",
                    ),
                  ),

                  17.heightSpace,

                  Text(
                    'Invite Friends',
                    style: FontHelper.f14w500MediumStyle.copyWith(
                      color: AppColor.white.withOpacity(0.7),
                    ),
                  ),

                  11.heightSpace,

                  CustomSearchBar(),

                  20.heightSpace,

                  _buildFriendsList(),

                  50.heightSpace,
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: PrimaryButton(
              height: 56.h,
              width: double.infinity,
              onTap: () {},
              bgColor: AppColor.white,
              borderRadius: 100.r,
              childWidget: Text(
                "Create",
                style: FontHelper.defaultFontStyle.copyWith(
                  color: AppColor.black,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImageGrid() {
    return SizedBox(
      height: 200.h,
      child: Wrap(
        spacing: 10.w,
        runSpacing: 10.h,
        children: [
          _buildImagePlaceholder(Assets.imagesHomeGroup),
          _buildImagePlaceholder(Assets.imagesHomeGroup),
          _buildImagePlaceholder(Assets.imagesHomeGroup),
          _buildImagePlaceholder(Assets.imagesHomeGroup),

          Container(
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
          ),
        ],
      ),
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



  Widget _buildFriendsList() {
    final List<String> friends = [
      'Courtney Tess',
      'Courtney Tess',
      'Courtney Tess',
      'Courtney Tess',
    ];

    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: friends.length,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.only(bottom: 15.h),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 40.w,
                    height: 40.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        image: AssetImage(Assets.imagesHomeGroup),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  12.widthSpace,
                  Text(
                    friends[index],
                    style: FontHelper.defaultTextStyle.copyWith(
                      color: AppColor.white,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    width: 30.w,
                    height: 30.w,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: AppColor.white),
                    ),
                    child: Center(
                      child: Icon(Icons.add, color: AppColor.white, size: 18.w),
                    ),
                  ),
                ],
              ),
              Divider(color: AppColor.white.withOpacity(0.05)),
            ],
          ),
        );
      },
    );
  }
}
