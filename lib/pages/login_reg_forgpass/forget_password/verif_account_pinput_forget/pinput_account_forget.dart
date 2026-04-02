// ignore_for_file: camel_case_types, must_be_immutable, unused_field

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pinput/pinput.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/repo_forget_password.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_bloc.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_event.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/forget_password/password_screen.dart';
import 'package:usmile/pages/timerBtn.dart';
import 'package:usmile/widgets/button_widget.dart';

class Verif_account_ForgetPassword extends StatefulWidget {
  final String? from;
  final String? type;
  Verif_account_ForgetPassword({
    super.key,
    this.from,
    this.type,
  });

  @override
  State<Verif_account_ForgetPassword> createState() =>
      _Verif_account_ForgetPasswordState();
}

class _Verif_account_ForgetPasswordState
    extends State<Verif_account_ForgetPassword> {
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  String? valuecode;
  final TranslationController _translationController = Get.find();
  @override
  void dispose() {
    pinController.dispose();
    focusNode.dispose();
    super.dispose();
  }

  BlocResetPassword? _blocResetPassword;
  void initState() {
    super.initState();
    _blocResetPassword = BlocProvider.of<BlocResetPassword>(context);
    startTimer();
  }

  int resendTry = 0;
  late Timer _timer;
  int remainingTime = 0;

  void startTimer() async {
    int delay = calculateRemainingTime(resendTry);

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (remainingTime <= 0) {
        timer.cancel();
      
      } else {
        setState(() {
          remainingTime--;
        });
      }
    });

    DateTime now = DateTime.now();
    DateTime endTime = now.add(Duration(seconds: delay));
    remainingTime = endTime.difference(now).inSeconds;
  }

  ForgetPassRepo regEmailRepo = ForgetPassRepo();
  ForgetPassRepo regGsmRepo = ForgetPassRepo();
  @override
  Widget build(BuildContext context) {
   
    const fillColor = Color.fromRGBO(243, 246, 249, 0);
   
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final defaultPinTheme = 
    PinTheme(
        width: width * .126,
        height: height * .076,
        textStyle: TextStyle(
          fontSize: 22,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppConst.green
                : AppConst.slidebtnright,
          ),
        ));

     return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
          child: AlertDialog(
            backgroundColor: Theme.of(context).colorScheme.background,
            insetPadding: const EdgeInsets.only(top: 67),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(30)),
            ),
            content: SizedBox(
              width: MediaQuery.of(context).size.width * 0.92,
              height: MediaQuery.of(context).size.height * 0.73,
              child: Column(children: [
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
                  _translationController.translations["pages"]["reset_password"]
                      ["step_1_title"],
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 21.sp,
                      ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(
                  height: 10.h,
                ),
                Text(
                  _translationController.translations["pages"]["reset_password"]
                      ["entrer_code"],
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 12.sp,
                      ),
                  textAlign: TextAlign.center,
                ),
                Form(
                  key: formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      SizedBox(
                        height: 30.h,
                      ),
                      Directionality(
                        textDirection: TextDirection.ltr,
                        child: Pinput(
                          length: 6,
                          controller: pinController,
                          focusNode: focusNode,
                          androidSmsAutofillMethod:
                              AndroidSmsAutofillMethod.smsUserConsentApi,
                          listenForMultipleSmsOnAndroid: true,
                          defaultPinTheme: defaultPinTheme,
                          separatorBuilder: (index) => const SizedBox(width: 3),
                          hapticFeedbackType: HapticFeedbackType.lightImpact,
                          onChanged: (value) {
                            valuecode = value;
                          },
                          cursor: Column(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(bottom: 9),
                                width: 22,
                                height: 1,
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? AppConst
                                        .green 
                                    : AppConst
                                        .slidebtnright, 
                              ),
                            ],
                          ),
                          focusedPinTheme: defaultPinTheme.copyWith(
                            decoration: defaultPinTheme.decoration!.copyWith(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? AppConst.green
                                    : AppConst.inactiveInd,
                              ),
                            ),
                          ),
                          submittedPinTheme: defaultPinTheme.copyWith(
                            decoration: defaultPinTheme.decoration!.copyWith(
                              color: fillColor,
                              borderRadius: BorderRadius.circular(19),
                              border: Border.all(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? AppConst.green
                                    : AppConst.inactiveInd,
                              ),
                            ),
                          ),
                          errorPinTheme: defaultPinTheme.copyBorderWith(
                            border: Border.all(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.orange
                                  : Colors.red,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 50,
                      ),
                      BlocListener<BlocResetPassword, ResetpasswordState>(
                          listener: (context, state) {
                            if (state is ForgetPasswordVerifLoading) {
                              Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                  size: 35,
                ),
              );
                            } else if (state is ForgetPasswordVerifSuccessful) {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => MultiBlocProvider(
                                    providers: [
                                      BlocProvider(
                                        create: (context) =>
                                            BlocResetPassword(ForgetPassRepo()),
                                      ),
                                    ],
                                    child: Password_Screen(
                                      code: valuecode,
                                    ),
                                  ),
                                ),
                              );
                            } else if (state is ForgetPasswordVerifError) {
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return FailureDialog(
                                    failureMessage: _translationController
                                            .translations["pages"]
                                        ["reset_password"]["check_code"],
                                  );
                                },
                              );
                            }
                          },
                          child: Button_swipe(
                              title:
                                  _translationController.translations["pages"]
                                      ["create_profile"]["confirm"],
                              action: () {
                                if (formKey.currentState!.validate()) {
                                  _blocResetPassword!.add(
                                    ForgetPasswordVerifEvent(
                                      code: valuecode,
                                    ),
                                  );
                                }
                              })),
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      widget.type == "email"
                          ? _translationController.translations["pages"]
                              ["reset_password"]["get_code"]
                          : _translationController.translations["pages"]
                              ["reset_password"]["get_code"],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 11.sp,
                          ),
                    ),
                    TimerButton(
                      onTap: () async {
                        setState(() {
                          widget.type == "email"
                              ? regEmailRepo
                                  .resetPasswordSendEmail(widget.from)
                              : regGsmRepo.resetPasswordSendGsm(widget.from);
                        });
                      },
                    ),
                  ],
                ),
              ]),
            ),
          ),
        ),
      ),
    );
  }

  String calculateResendDelay() {
    if (resendTry < 3) {
      int remainingTime = calculateRemainingTime(resendTry);
      return formatDuration(remainingTime);
    } else {
      return "N/A";
    }
  }

  int calculateRemainingTime(int tryCount) {
    int delay;
    if (tryCount == 0) {
      delay = 30;
    } else if (tryCount == 1) {
      delay = 60;
    } else if (tryCount == 2) {
      delay = 5 * 60;
    } else {
      return 0;
    }

    DateTime now = DateTime.now();
    DateTime endTime = now.add(Duration(seconds: delay));
    return endTime.difference(now).inSeconds;
  }

  String formatDuration(int seconds) {
    Duration duration = Duration(seconds: seconds);
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    return "$twoDigitMinutes:$twoDigitSeconds";
  }
}
