// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class OnboardingPage extends StatelessWidget {
  final Widget child;
  void Function()? onPressed;

  OnboardingPage({Key? key, required this.onPressed, required this.child})
      : super(key: key);

  final TranslationController _translationController = Get.find();

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 30.h, horizontal: 5.w),
            child: Align(
                alignment: Alignment.topRight,
                child: TextButton(
                    onPressed: onPressed,
                    child: Text(
                      _translationController.translations["pages"]
                          ["create_profile"]["skip"],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ))),
          ),
          child
        ],
      ),
    );
  }
}
