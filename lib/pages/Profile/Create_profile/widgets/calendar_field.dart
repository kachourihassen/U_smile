import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/core/colors/app_const.dart';

class UserProfileInfos extends StatelessWidget {
  final FormFieldValidator<String>? validator;
  final String? hintText;
  final void Function(String)? onChanged;
  final String prefixIcon;
  final bool readOnly;
  final TextEditingController? controller;
  final bool? haveSuffix;
  final VoidCallback? onSuffixTap;
  final String? suffixIcon;
  final void Function()? onTap;
  final bool? enabled;

  const UserProfileInfos({
    Key? key,
    required this.readOnly,
    this.controller,
    required this.prefixIcon,
    this.haveSuffix = false,
    this.onSuffixTap,
    this.suffixIcon,
    this.onChanged,
    this.onTap,
    this.enabled,
    this.hintText,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final textColor = readOnly ? Colors.grey : AppConst.logintext;

    return Theme(
      data: Theme.of(context).copyWith(
        textSelectionTheme: const TextSelectionThemeData(
          cursorColor: AppConst.logintext,
        ),
      ),
      child: TextFormField(
        autovalidateMode: AutovalidateMode.onUserInteraction,
        validator: validator,
        enabled: enabled,
        onTap: onTap,
        onChanged: onChanged,
        style: TextStyle(
          color: textColor,
          height: 1.7,
          fontSize: 15.sp,
        ),
        readOnly: readOnly,
        controller: controller,
        decoration: InputDecoration(
          errorMaxLines: 3,
          contentPadding:
              EdgeInsets.only(top: 15.h), // Adjust the vertical padding
          hintText: hintText,
          hintStyle: TextStyle(fontSize: 14.sp, color: AppConst.text),
          border: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppConst.logintext,
            ),
          ),
          focusedBorder: const UnderlineInputBorder(
            borderSide: BorderSide(color: AppConst.text),
          ),
          enabledBorder: const UnderlineInputBorder(
            borderSide: BorderSide(
              color: AppConst.logintext,
            ),
          ),
          prefixIcon: Padding(
            padding: EdgeInsets.symmetric(vertical: 12.h),
            child: SvgPicture.asset(
              prefixIcon,
              height: 15.0.h,
              width: 15.0.w,
            ),
          ),
          suffixIcon: haveSuffix ?? false
              ? GestureDetector(
                  onTap: onSuffixTap,
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 20.h),
                    child: SvgPicture.asset(
                      suffixIcon!,
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }
}
