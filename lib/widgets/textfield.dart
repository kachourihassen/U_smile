import 'package:flutter/material.dart';
import 'package:usmile/core/colors/app_const.dart';

class TextFieldWidget extends StatelessWidget {
  final String hintText;
  final bool obscureText;
  final TextEditingController controller;
  final IconData? leftIconData;
  final IconData? rightIconData;
  final Color? leftIconColor;
  final Color? rightIconColor;

  const TextFieldWidget({
    Key? key,
    required this.hintText,
    required this.obscureText,
    required this.controller,
    this.leftIconData,
    this.rightIconData,
    this.leftIconColor,
    this.rightIconColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        filled: true,
        fillColor: AppConst.inactiveInd,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(30)),
        hintText: hintText,
        prefixIcon: leftIconData != null
            ? Icon(
                leftIconData,
                color: leftIconColor ?? Theme.of(context).colorScheme.tertiary,
              )
            : null,
        suffixIcon: rightIconData != null
            ? Icon(
                rightIconData,
                color: rightIconColor ?? Theme.of(context).colorScheme.tertiary,
              )
            : null,
      ),
      obscureText: obscureText,
    );
  }
}
