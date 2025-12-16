import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:wink_up/core/utils/extensions.dart';

import '../../../core/configs/colors/app_colors.dart';
import '../../../core/configs/font_style.dart';
import '../../../core/global_components/primary_button.dart';

void showFilterSheet() {
  Get.bottomSheet(
    FilterSheetContent(),
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
  );
}

class FilterSheetContent extends StatefulWidget {
  @override
  State<FilterSheetContent> createState() => _FilterSheetContentState();
}

class _FilterSheetContentState extends State<FilterSheetContent> {
  int _selectedGenderIndex = 1;
  RangeValues _ageRange = const RangeValues(18, 38);
  RangeValues _distanceRange = const RangeValues(10, 90);

  final List<Color> _colorProfiles = [
    Colors.yellow,
    Colors.deepOrangeAccent,
    Colors.lightGreen,
    Colors.blue,
  ];
  final List<bool> _selectedColors = [false, false, false, false];
  final List<bool> _selectedDesigns = [false, false, false, false, false, false];

  bool _selectAllDesigns = false;
  bool _selectAllColors = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.9,
      padding: EdgeInsets.only(top: 20.h, left: 20.w, right: 20.w),
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.r),
          topRight: Radius.circular(30.r),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: () => Get.back(),
                  child: Icon(Icons.arrow_back, color: AppColor.white, size: 18.w),
                ),
                5.widthSpace,
                Text(
                  'Back',
                  style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white),
                ),
              ],
            ),
            20.heightSpace,
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Select Filters',
                        style: FontHelper.f18BoldStyle.copyWith(color: AppColor.white)),
                    Text('Please select the filters as per your preferences.',
                        style: FontHelper.f14w500MediumStyle.copyWith(
                          color: AppColor.white.withOpacity(0.7),
                        )),
                    _header('Gender'),
                    _genderToggle(),
                    _header('Age Range'),
                    _ageSlider(),
                    _header('Distance (0-100m)'),
                    _distanceSlider(),
                    _header('Choose Human Design'),
                    _humanDesignSelector(),
                    _header('Choose Color Profiles'),
                    _colorProfileSelector(),
                    40.heightSpace,
                  ],
                ),
              ),
            ),
            _bottomButtons(),
          ],
        ),
      ),
    );
  }

  Widget _header(String title) => Padding(
    padding: EdgeInsets.only(top: 20.h, bottom: 8.h),
    child: Text(title, style: FontHelper.f16BoldStyle.copyWith(color: AppColor.white)),
  );

  Widget _genderToggle() {
    return Row(
      children: [
        _genderItem('Males', 0),
        4.widthSpace,
        _genderItem('Females', 1),
        4.widthSpace,
        _genderItem('All', 2),
      ],
    );
  }

  Widget _genderItem(String title, int index) {
    final bool selected = index == _selectedGenderIndex;

    return GestureDetector(
      onTap: () => setState(() => _selectedGenderIndex = index),
      child: Container(
        height: 45.h,
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: selected ? AppColor.white : AppColor.black,
          borderRadius: BorderRadius.circular(15.r),
          border: Border.all(
            color: selected ? AppColor.white : AppColor.blackText,
            width: 1,
          ),
        ),
        child: Text(title,
            style: FontHelper.f14w500MediumStyle.copyWith(
                color: selected ? AppColor.black : AppColor.white)),
      ),
    );
  }

  Widget _ageSlider() => Column(
    children: [
      RangeSlider(
        values: _ageRange,
        min: 18,
        max: 100,
        divisions: 82,
        activeColor: AppColor.white,
        inactiveColor: AppColor.blackText,
        onChanged: (newValues) => setState(() => _ageRange = newValues),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${_ageRange.start.round()} yrs', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
          Text('${_ageRange.end.round()} yrs', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
        ],
      ),
    ],
  );

  Widget _distanceSlider() => Column(
    children: [
      RangeSlider(
        values: _distanceRange,
        min: 0,
        max: 100,
        divisions: 100,
        activeColor: AppColor.white,
        inactiveColor: AppColor.blackText,
        onChanged: (newValues) => setState(() => _distanceRange = newValues),
      ),
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('${_distanceRange.start.round()}m', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
          Text('${_distanceRange.end.round()}m', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
        ],
      ),
    ],
  );

  Widget _humanDesignSelector() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Human Designs', style: FontHelper.f16BoldStyle.copyWith(color: AppColor.white)),
          Row(
            children: [
              Radio(
                value: true,
                groupValue: _selectAllDesigns,
                onChanged: (value) {
                  setState(() {
                    _selectAllDesigns = value!;
                    _selectedDesigns.fillRange(0, _selectedDesigns.length, value);
                  });
                },
                activeColor: AppColor.white,
                fillColor: MaterialStateProperty.all(AppColor.blackText),
              ),
              Text('Select All', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
            ],
          ),
        ],
      ),
      10.heightSpace,
      Row(
        children: List.generate(
          _selectedDesigns.length,
              (i) => _circleBox(
            selected: _selectedDesigns[i],
            onTap: () => setState(() => _selectedDesigns[i] = !_selectedDesigns[i]),
          ),
        ),
      ),
    ],
  );

  Widget _colorProfileSelector() => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text('Color Profiles', style: FontHelper.f16BoldStyle.copyWith(color: AppColor.white)),
          Row(
            children: [
              Radio(
                value: true,
                groupValue: _selectAllColors,
                onChanged: (value) {
                  setState(() {
                    _selectAllColors = value!;
                    _selectedColors.fillRange(0, _selectedColors.length, value);
                  });
                },
                activeColor: AppColor.white,
                fillColor: MaterialStateProperty.all(AppColor.blackText),
              ),
              Text('Select All', style: FontHelper.f14w500MediumStyle.copyWith(color: AppColor.white)),
            ],
          ),
        ],
      ),
      10.heightSpace,
      Row(
        children: List.generate(
          _colorProfiles.length,
              (i) => _circleBox(
            selected: _selectedColors[i],
            color: _colorProfiles[i],
            onTap: () => setState(() => _selectedColors[i] = !_selectedColors[i]),
          ),
        ),
      ),
    ],
  );

  Widget _circleBox({required bool selected, Color? color, required VoidCallback onTap}) =>
      GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40.w,
          height: 40.w,
          margin: EdgeInsets.only(right: 12.w),
          decoration: BoxDecoration(
            color: color ?? AppColor.lightGrey,
            shape: BoxShape.circle,
            border: selected ? Border.all(color: AppColor.white, width: 2) : null,
          ),
        ),
      );

  Widget _bottomButtons() => Padding(
    padding: EdgeInsets.only(bottom: 20.h, top: 10.h),
    child: Row(
      children: [
        Expanded(
          child: PrimaryButton(
            onTap: () => setState(() {
              _selectedGenderIndex = 1;
              _ageRange = const RangeValues(18, 38);
              _distanceRange = const RangeValues(10, 90);
              _selectedDesigns.fillRange(0, _selectedDesigns.length, false);
              _selectedColors.fillRange(0, _selectedColors.length, false);
              _selectAllColors = false;
              _selectAllDesigns = false;
            }),
            childWidget: Text('Reset', style: FontHelper.f16BoldStyle.copyWith(color: AppColor.white)),
            width: double.infinity,
            height: 55.h,
            borderRadius: 30,
            bgColor: AppColor.black,
          ),
        ),
        SizedBox(width: 15.w),
        Expanded(
          child: PrimaryButton(
            onTap: () => Get.back(),
            childWidget: Text('Apply', style: FontHelper.f16BoldStyle.copyWith(color: AppColor.black)),
            width: double.infinity,
            height: 55.h,
            borderRadius: 30,
            bgColor: AppColor.white,
          ),
        ),
      ],
    ),
  );
}
