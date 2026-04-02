import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/bloc_auth_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/forget_password/widgets/button_swipe.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';

class PasswordResetSucces extends StatefulWidget {
  const PasswordResetSucces({super.key});

  @override
  State<PasswordResetSucces> createState() => _PasswordResetSuccesState();
}

class _PasswordResetSuccesState extends State<PasswordResetSucces> {
  final TranslationController _translationController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppConst.gradienttop, AppConst.gradientbottom])),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.h),
          child: Column(
            children: [
              SizedBox(height: 30.h),
              Lottie.asset(
                'assets/images/smile.json',
              ),
              SizedBox(height: 25.h),
              Text(
                _translationController.translations["pages"]["dashboard"]
                    ["congrats"],
                style: TextStyle(
                    fontSize: 28.sp,
                    fontWeight: FontWeight.bold,
                    color: Colors.white),
              ),
              Text(
                _translationController.translations["pages"]["reset_password"]
                    ["reset_password_success"],
                
                style: TextStyle(
                  fontSize: 20.sp,
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 80.h,
              ),
              SwipeableButton(
                  title: _translationController.translations["pages"]
                      ["onboarding"]["start"],
                  action: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MultiBlocProvider(providers: [
                          BlocProvider(
                              create: (context) => BlocAuthBloc(AuthRepo()))
                        ], child: LoginTabbar()),
                      ),
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}
