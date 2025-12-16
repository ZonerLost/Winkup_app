// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:google_fonts/google_fonts.dart';
// import '../configs/colors/app_colors.dart';
// import '../configs/font_style.dart';
//
// class CustomFieldComponents extends StatelessWidget {
//   final String hint;
//   final Widget? suffixIconWidget;
//   final VoidCallback? onSuffixIconTap;
//   final String? prefixIcon;
//   final TextEditingController controller;
//   final VoidCallback? onTap;
//   final String? Function(String?)? validator;
//   final bool obscureText;
//   final TextInputType? keyboardType;
//   final Function(String)? onChanged;
//   final List<TextInputFormatter>? inputFormatters;
//   final bool enabled;
//
//   const CustomFieldComponents({
//     super.key,
//     required this.hint,
//     this.suffixIconWidget,
//     this.onSuffixIconTap,
//     this.enabled = false,
//     this.inputFormatters,
//     this.prefixIcon,
//     this.validator,
//     required this.controller,
//     this.obscureText = false,
//     this.keyboardType,
//     this.onChanged,
//     this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return TextFormField(
//       contextMenuBuilder: (context, editableTextState) => const SizedBox.shrink(),
//       keyboardType: keyboardType,
//       inputFormatters: inputFormatters,
//       readOnly: enabled,
//       onTapOutside: (v) => FocusScope.of(context).unfocus(),
//       onTap: onTap ?? () {},
//       cursorColor: AppColor.white,
//       style: TextStyle(
//         fontFamily: 'Montserrat',
//         fontSize: 16.sp,
//         color: AppColor.white,
//         fontWeight: FontWeight.w500,
//       ),
//       obscureText: obscureText,
//       controller: controller,
//       validator: validator,
//       onChanged: onChanged,
//       decoration: InputDecoration(
//         labelText: hint,  // ye floating label ka kaam karega
//         floatingLabelBehavior: FloatingLabelBehavior.always, // hamesha upar left corner me show hoga
//         labelStyle: GoogleFonts.poppins(
//           fontSize: 12.sp,
//           color: AppColor.hintColor,
//           fontWeight: FontWeight.w400,
//         ),
//         filled: true,
//         fillColor: AppColor.black,
//         contentPadding: EdgeInsets.symmetric(vertical: 16.sp, horizontal: 12.w),
//
//         prefixIcon: prefixIcon != null
//             ? Padding(
//           padding: EdgeInsets.only(left: 12.w, right: 8.h),
//           child: Image.asset(
//             prefixIcon!,
//             width: 10.w,
//             height: 10.h,
//           ),
//         )
//             : null,
//         suffixIcon: suffixIconWidget != null
//             ? GestureDetector(
//           onTap: onSuffixIconTap,
//           child: Padding(
//             padding: EdgeInsets.only(right: 8.w),
//             child: suffixIconWidget,
//           ),
//         )
//             : null,
//
//         border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20.r),
//           borderSide: const BorderSide(color: AppColor.blackText),
//         ),
//         enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20.r),
//           borderSide: const BorderSide(color: AppColor.blackText),
//         ),
//         focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20.r),
//           borderSide: const BorderSide(color: AppColor.blackText),
//         ),
//         errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20.r),
//           borderSide: const BorderSide(color: Colors.red),
//         ),
//         focusedErrorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(20.r),
//           borderSide: const BorderSide(color: Colors.red),
//         ),
//         errorStyle: TextStyle(color: Colors.red, fontSize: 12.sp, height: 1.2),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wink_up/core/utils/extensions.dart';
import '../configs/colors/app_colors.dart';
import '../configs/font_style.dart';

class CustomFieldComponents extends StatelessWidget {
  final String? hint;
  final String? hintText;
  final Widget? suffixIconWidget;
  final VoidCallback? onSuffixIconTap;
  final String? prefixIcon;
  final TextEditingController controller;
  final VoidCallback? onTap;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final bool enabled;

  const CustomFieldComponents({
    super.key,
    this.hint,
    this.hintText,
    this.suffixIconWidget,
    this.onSuffixIconTap,
    this.enabled = false,
    this.inputFormatters,
    this.prefixIcon,
    this.validator,
    required this.controller,
    this.obscureText = false,
    this.keyboardType,
    this.onChanged,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 13.h),
      decoration: BoxDecoration(
        color: AppColor.black,
        borderRadius: BorderRadius.circular(20.r),

        border: Border.all(color: AppColor.white.withOpacity(0.05), width: 1.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (hint != null && hint!.isNotEmpty) ...[
            Text(
              hint!,
              style: FontHelper.f12w500MediumStyle.copyWith(
                color: AppColor.white70Color,
              ),
            ),
            4.heightSpace,
          ],

          TextFormField(
            contextMenuBuilder: (context, editableTextState) =>
                const SizedBox.shrink(),
            keyboardType: keyboardType,
            inputFormatters: inputFormatters,
            onTapOutside: (v) => FocusScope.of(context).unfocus(),
            onTap: onTap ?? () {},
            cursorColor: AppColor.white,
            style: FontHelper.f16w500MediumStyle,
            obscureText: obscureText,
            controller: controller,
            validator: validator,
            onChanged: onChanged,

            decoration: InputDecoration(
              isDense: true,
              contentPadding: EdgeInsets.zero,
              hintText: hintText,
              hintStyle: FontHelper.f16w500MediumStyle,
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
              errorBorder: InputBorder.none,
              focusedErrorBorder: InputBorder.none,

              suffixIcon: suffixIconWidget != null
                  ? GestureDetector(
                      onTap: onSuffixIconTap,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 8.w),
                        child: SizedBox(
                          width: 24.w,
                          height: 24.h,
                          child: suffixIconWidget,
                        ),
                      ),
                    )
                  : null,
              suffixIconConstraints: BoxConstraints(
                minWidth: 24.w,
                minHeight: 24.h,
              ),
              errorStyle: TextStyle(
                color: Colors.red,
                fontSize: 12.sp,
                height: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
