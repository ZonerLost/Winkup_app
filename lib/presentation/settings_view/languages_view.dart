import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/configs/font_style.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../../../core/configs/colors/app_colors.dart';
import '../../../core/global_components/primary_button.dart';
import '../../generated/assets.dart';

class LanguageOption {
  final String name;
  final String flagAsset;
  final String code;

  LanguageOption({required this.name, required this.flagAsset, required this.code});
}

class LanguagesView extends StatefulWidget {
  const LanguagesView({super.key});

  @override
  State<LanguagesView> createState() => _LanguagesViewState();
}

class _LanguagesViewState extends State<LanguagesView> {
  final List<LanguageOption> languages = [

    LanguageOption(name: 'English', flagAsset: Assets.iconsEnglish, code: 'en'),
    LanguageOption(name: 'German', flagAsset: Assets.iconsGerman, code: 'de'),
    LanguageOption(name: 'Chinese', flagAsset: Assets.iconsChinese, code: 'zh'),
    LanguageOption(name: 'Dutch', flagAsset: Assets.iconsDutch, code: 'nl'),
    LanguageOption(name: 'French', flagAsset: Assets.iconsFrench, code: 'fr'),
    LanguageOption(name: 'Arabic', flagAsset:Assets.iconsArabic, code: 'ar'),
  ];

  String _selectedLanguageCode = 'en';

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
              'Language',
              style: FontHelper.defaultTextStyle
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
              itemCount: languages.length,
              itemBuilder: (context, index) {
                final lang = languages[index];
                return _buildLanguageOption(lang);
              },
            ),
          ),

          Padding(
            padding:  EdgeInsets.symmetric(horizontal: 20.w,vertical: 10.h),
            child: PrimaryButton(
              height: 56.h,
              width: double.infinity,
              onTap: () {
                print('Selected Language: $_selectedLanguageCode');
              },
              bgColor: AppColor.white,
              borderRadius: 30.r,
              childWidget: Text(
                "Update",
                style: FontHelper.f16w500MediumStyle.copyWith(
                  color: AppColor.black,
                ),
              ),
            ),
          ),        ],
      ),
    );
  }

  Widget _buildLanguageOption(LanguageOption lang) {
    final bool isSelected = lang.code == _selectedLanguageCode;

    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: GestureDetector(
        onTap: () {
          setState(() {
            _selectedLanguageCode = lang.code;
          });
        },
        child: Container(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
          decoration: BoxDecoration(
            color: AppColor.white.withOpacity(0.05),
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: AppColor.white.withOpacity(0.05),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [

              SizedBox(
                width: 20.w,
                height: 20.h,
                child: Image.asset(
                  lang.flagAsset,
                  fit: BoxFit.cover,
                ),
              ),
              15.widthSpace,
              // Language Name
              Expanded(
                child: Text(
                  lang.name,
                  style: FontHelper.defaultTextStyle
                ),
              ),
              // Checkmark Icon
              if (isSelected)
                Container(
                  width: 20.w,
                  height: 20.h,
                  decoration: BoxDecoration(
                    color: AppColor.white,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.check,
                    color: AppColor.black,
                    size: 15.w,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }}

