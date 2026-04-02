// ignore_for_file: camel_case_types, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_bloc.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_event.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/forget_password/password_reset_succes.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/widgets/button_widget.dart';

class Password_Screen extends StatefulWidget {
  String? code;
  Password_Screen({super.key, this.code});

  @override
  State<Password_Screen> createState() => _Password_ScreenState();
}

class _Password_ScreenState extends State<Password_Screen> {
  final TranslationController _translationController = Get.find();
  TextEditingController password = TextEditingController();
  TextEditingController confirmpassword = TextEditingController();
  bool obscureText = true;
  final formKey = GlobalKey<FormState>(); 

  BlocResetPassword? _blocResetPassword;
  void initState() {
    super.initState();
    _blocResetPassword = BlocProvider.of<BlocResetPassword>(context);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return GestureDetector(
      onTap: () {
       
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor:
            Theme.of(context).colorScheme.background.withOpacity(1),
        appBar: AppBar(
            title: Text(
              "",
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 16.sp,
                  ),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor:
                Theme.of(context).colorScheme.background.withOpacity(1),
            leading: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Padding(
                  padding: EdgeInsets.only(left: 7.w),
                  child: SvgPicture.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/backbtn_dark.svg"
                        : "assets/images/backbtn.svg", 
                  ),
                ))),
        body: SingleChildScrollView(
          child: Center(
              child: Padding(
            padding: EdgeInsets.only(left: width * .03, right: width * .03),
            child: Form(
              key: formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 20.h,
                  ),
                  SvgPicture.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/unlock_dark.svg" 
                        : "assets/images/unlock.svg", 
                  ),
                  SizedBox(
                    height: 20.h,
                  ),
                  Text(
                    _translationController.translations["pages"]
                        ["reset_password"]["step_3_title"],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 16.sp,
                        ),
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Text(
                    _translationController.translations["pages"]
                        ["reset_password"]["step_3_body"],
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                        ),
                  ),
                  SizedBox(
                    height: height * .043,
                  ),
                  CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      controller: password,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["login"]["password_required"];
                        }
                        if (value.length < 8 || value.length > 30) {
                          return _translationController.translations["pages"]
                              ["login"]["password_length"];
                        }
                        return null;
                      },
                      placeholder: _translationController.translations["pages"]
                          ["login"]["password"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                      obscureText: obscureText,
                      suffix: Padding(
                        padding: EdgeInsets.only(right: 25.w),
                        child: GestureDetector(
                            onTap: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },
                            child:
                                Theme.of(context).brightness == Brightness.light
                                    ? SvgPicture.asset(
                                        obscureText
                                            ? 'assets/images/password_off.svg'
                                            : 'assets/images/password_on.svg',
                                      )
                                    : SvgPicture.asset(
                                        obscureText
                                            ? 'assets/images/password_off_dark.svg'
                                            : 'assets/images/password_on_dark.svg',
                                      )),
                      )),
                  SizedBox(
                    height: 20.h,
                  ),
                  CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      controller: confirmpassword,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["login"]['password_required'];
                        }
                        if (value.length < 8 || value.length > 30) {
                          return _translationController.translations["pages"]
                              ["login"]['password_length'];
                        }
                        if (value != password.text) {
                          return _translationController.translations["pages"]
                              ["login"]['password_match'];
                        }
                        return null;
                      },
                      placeholder: _translationController.translations["pages"]
                          ["signup"]['confirm_password'],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                      obscureText: obscureText,
                      suffix: Padding(
                        padding: EdgeInsets.only(right: 25.w),
                        child: GestureDetector(
                            onTap: () {
                              setState(() {
                                obscureText = !obscureText;
                              });
                            },
                            child:
                                Theme.of(context).brightness == Brightness.light
                                    ? SvgPicture.asset(
                                        obscureText
                                            ? 'assets/images/password_off.svg'
                                            : 'assets/images/password_on.svg',
                                      )
                                    : SvgPicture.asset(
                                        obscureText
                                            ? 'assets/images/password_off_dark.svg'
                                            : 'assets/images/password_on_dark.svg',
                                      )),
                      )),
                  SizedBox(
                    height: 50.h,
                  ),
                  BlocListener<BlocResetPassword, ResetpasswordState>(
                    listener: (context, state) {
                      if (state is ForgetPasswordChngLoading) {
                        Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        );
                      } else if (state is ForgetPasswordChngSuccessful) {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => PasswordResetSucces(),
                          ),
                        );
                      } else if (state is ForgetPasswordChngError) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                              failureMessage:
                                  _translationController.translations["pages"]
                                      ["reset_password"]['error_reset_password'],

                              
                            );
                          },
                        );
                      }
                    },
                    child: Button_swipe(
                      title: _translationController.translations["pages"]
                          ["create_profile"]['confirm'],
                      action: () {
                        if (formKey.currentState!.validate()) {
                          _blocResetPassword!.add(
                            ForgetPasswordChngEvent(
                              code: widget.code,
                              password: password.text,
                              confirmpassword: confirmpassword.text,
                            ),
                          );
                        }
                      },
                    ),
                  ),
                ],
              ),
            ),
          )),
        ),
      ),
    );
  }
}
