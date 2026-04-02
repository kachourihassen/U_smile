// QuestionCustomTextform.dart - Updated widget with default fillColor

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/core/colors/app_const.dart';

// ignore: must_be_immutable
class QuestionCustomTextform extends StatelessWidget {
  final TextAlignVertical? textAlignVertical;
  final bool readOnly;
  final Widget? suffix;
  final bool isTablet;
  final bool obscureText;
  final String? prefixe;
  final String placeholder;
  final String? iconPath;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onsave;
  final TextInputType? keyboardType;
  final VoidCallback? onChangeCompleted;
  final ValueChanged<String>? onChanged;
  final String? initialValue;
  final TextEditingController? controller;
  final int? maxLenght;
  final bool? enabled;
  final InputDecoration? inputDecoration;
  final Function()? onSuffixTap;
  late final Color fillColor;
  void Function()? onTap;

  QuestionCustomTextform({
    Key? key,
    this.suffix,
    this.onTap,
    this.isTablet = false,
    this.obscureText = false,
    this.prefixe,
    required this.placeholder,
    this.iconPath,
    this.validator,
    this.onsave,
    this.keyboardType,
    this.onChangeCompleted,
    this.onChanged,
    this.initialValue,
    this.controller,
    this.maxLenght,
    this.enabled,
    this.inputDecoration,
    this.readOnly = false,
    this.textAlignVertical,
    this.onSuffixTap,
    Color? fillColor, // Optional parameter to allow customization
  })  : fillColor = fillColor ?? AppConst.inactiveInd.withOpacity(0.62),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      cursorColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.white // Set text color to white in dark mode
          : AppConst.text, // Set text color to AppConst.text in light mode
      style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white // Set text color to white in dark mode
              : AppConst.text, // Set text color to AppConst.text in light mode
          fontSize: 13.sp),
      readOnly: readOnly,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: maxLenght,
      controller: controller,
      obscureText: obscureText,
      initialValue: initialValue,
      onChanged: onChanged,
      onEditingComplete: () {
        if (onChangeCompleted != null) {
          onChangeCompleted!();
        }
      },
      onSaved: onsave,
      enabled: enabled,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      decoration: 
      InputDecoration(
        errorStyle: TextStyle(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.red // Set the error message color for light mode
              : Colors.orange, // Set the error message color for dark mode
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.red // Set the error border color for light mode
                : Colors.orange, // Set the error border color for dark mode
          ),
          borderRadius: BorderRadius.circular(31.0), // Set rounded borders
        ),
        errorMaxLines: 2,
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: GestureDetector(
            onTap: onSuffixTap,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: suffix,
            ),
          ),
        ),
        suffixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 20.h,
          minWidth: isTablet ? 29.w : 18.w,
        ),
        prefixIcon: iconPath == null
            ? null
            : Padding(
                padding: EdgeInsets.only(
                    left: 32.h, top: 6.w, bottom: 6.w, right: 10.w),
                child: SvgPicture.asset(
                  iconPath!,
                ),
              ),
        prefixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 18.h,
          minWidth: isTablet ? 29.w : 20.w,
        ),
        prefixText: prefixe,
        hintText: placeholder,
        hintStyle: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 13.sp,
          color: Theme.of(context).brightness == Brightness.light
              ? AppConst.text // Light theme color
              : Colors.white, // Dark theme color
        ),

        border: Theme.of(context).brightness == Brightness.dark
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide(
                  width: 2,
                  color: Color(0xff6024E6),
                ), // Set the border color for dark mode
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide(
                  width: 2,
                  color: Color(0xff6024E6),
                ), // Set the border color for dark mode
              ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(31.0), // Set rounded borders
          borderSide: BorderSide(
            width: 2,
            color: Color(0xff6024E6),
          ), // Set the border color for dark mode
        ),

        filled: true, // Set filled to true
        fillColor: fillColor, // Customizable fill color
      ),
    );
  }
}

// ignore: must_be_immutable
class ReadOnlyQuestionCustomTextform extends StatelessWidget {
  final TextAlignVertical? textAlignVertical;
  final bool readOnly;
  final Widget? suffix;
  final bool isTablet;
  final bool obscureText;
  final String? prefixe;
  final String placeholder;
  final String? iconPath;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onsave;
  final TextInputType? keyboardType;
  final VoidCallback? onChangeCompleted;
  final ValueChanged<String>? onChanged;
  final String? initialValue;
  final TextEditingController? controller;
  final int? maxLenght;
  final bool? enabled;
  final InputDecoration? inputDecoration;
  final Function()? onSuffixTap;
  late final Color fillColor;
  void Function()? onTap;

  ReadOnlyQuestionCustomTextform({
    Key? key,
    this.suffix,
    this.onTap,
    this.isTablet = false,
    this.obscureText = false,
    this.prefixe,
    required this.placeholder,
    this.iconPath,
    this.validator,
    this.onsave,
    this.keyboardType,
    this.onChangeCompleted,
    this.onChanged,
    this.initialValue,
    this.controller,
    this.maxLenght,
    this.enabled,
    this.inputDecoration,
    this.readOnly = false,
    this.textAlignVertical,
    this.onSuffixTap,
    Color? fillColor, // Optional parameter to allow customization
  })  : fillColor = fillColor ?? AppConst.inactiveInd.withOpacity(0.62),
        super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      cursorColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.white // Set text color to white in dark mode
          : AppConst.text, // Set text color to AppConst.text in light mode
      style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white // Set text color to white in dark mode
              : AppConst.text, // Set text color to AppConst.text in light mode
          fontSize: 13.sp),
      readOnly: readOnly,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      maxLength: maxLenght,
      controller: controller,
      obscureText: obscureText,
      initialValue: initialValue,
      onChanged: onChanged,
      onSaved: onsave,
      enabled: false,
      validator: validator,
      keyboardType: keyboardType ?? TextInputType.text,
      decoration: InputDecoration(
        errorStyle: TextStyle(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.red // Set the error message color for light mode
              : Colors.orange, // Set the error message color for dark mode
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.red // Set the error border color for light mode
                : Colors.orange, // Set the error border color for dark mode
          ),
          borderRadius: BorderRadius.circular(31.0), // Set rounded borders
        ),
        errorMaxLines: 2,
        suffixIcon: Padding(
          padding: EdgeInsets.only(right: 20.w),
          child: GestureDetector(
            onTap: onSuffixTap,
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 20.h),
              child: suffix,
            ),
          ),
        ),
        suffixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 20.h,
          minWidth: isTablet ? 29.w : 18.w,
        ),
        prefixIcon: iconPath == null
            ? null
            : Padding(
                padding: EdgeInsets.only(
                    left: 32.h, top: 6.w, bottom: 6.w, right: 10.w),
                child: SvgPicture.asset(
                  iconPath!,
                  height: 25.h,
                  width: 25.w,
                ),
              ),
        prefixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 18.h,
          minWidth: isTablet ? 29.w : 20.w,
        ),
        prefixText: prefixe,
        hintText: placeholder,
        hintStyle: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 13.sp,
          color: Theme.of(context).brightness == Brightness.light
              ? AppConst.text // Light theme color
              : Colors.white, // Dark theme color
        ),

        border: Theme.of(context).brightness == Brightness.dark
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide.none,
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide.none,
              ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(31.0), // Set rounded borders
          borderSide: BorderSide.none, // Remove the border color
        ),
        filled: true, // Set filled to true
        fillColor: fillColor, // Customizable fill color
      ),
    );
  }
}
