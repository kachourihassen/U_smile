import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:pinput/pinput.dart';
import 'package:usmile/bloc/bloc_auth/Logout/logout_user_repo.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/register_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/repo_register_email.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_state.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/Create_profile/creation_profile_email.dart';
import 'package:usmile/pages/get%20starter/onboarding_screen.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/showDialog.dart';
import 'package:usmile/pages/timerBtn.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class Verif_account_gsm extends StatefulWidget {
  final String? phone;
  final String? status;
  Verif_account_gsm({super.key, this.phone, this.status});

  @override
  State<Verif_account_gsm> createState() => _Verif_account_gsmState();
}

class _Verif_account_gsmState extends State<Verif_account_gsm> {
  final TranslationController _translationController = Get.find();
  int resendTry = 0;
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  final formKey = GlobalKey<FormState>();
  String? valuecode;
  BlocRegGsmBloc? _blocRegGsmBloc;
  late Timer _timer;
  int remainingTime = 0;
  String? last_name;
  String? first_name;
  DateTime? birth_date;
  String? sex;
  String? email;
  String? image;
  String? phoneupdate;
  void startTimer() {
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

  UserService userService = UserService();
  @override
  void initState() {
    super.initState();
    _blocRegGsmBloc = BlocProvider.of<BlocRegGsmBloc>(context);
    startTimer();
    if (widget.status == "yes")
      userService.getUserDetailsall().then((value) {
        var data = User.fromJson(value);
        last_name = data.profile!.lastName;
        first_name = data.profile!.firstName;
        birth_date = data.profile!.birthDate;
        sex = data.profile!.sex;
        email = data.email;
        image = data.profile!.image;
      });
  }

  @override
  void dispose() {
    super.dispose();
    pinController.dispose();
    focusNode.dispose();
    _timer.cancel();
  }

  RegGsmRepo regGsmRepo = RegGsmRepo();
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final defaultPinTheme = PinTheme(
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
          color: AppConst.slidebtnright,
        ),
      ),
    );

    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) {
        if (didPop) {
          SystemNavigator.pop();
        }
      },
      child: GestureDetector(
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
                  height: MediaQuery.of(context).size.height * 0.63,
                  child: Column(children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        widget.status == "yes"
                            ? IconButton(
                                onPressed: () async {
                                  showDialog(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return Dialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(10.0),
                                        ),
                                        elevation: 0.0,
                                        backgroundColor: Colors.transparent,
                                        child: dialogContent(
                                          context,
                                          "Phone",
                                          widget.phone,
                                          last_name,
                                          first_name,
                                          birth_date,
                                          sex,
                                          image,
                                        ),
                                      );
                                    },
                                  );
                                },
                                icon: Text(
                                  translationController.translations["pages"]
                                      ["login"]["update_your_gsm"],
                                  style: TextStyle(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : AppConst.text,
                                  ),
                                ),
                              )
                            : SizedBox.shrink(),
                        IconButton(
                          onPressed: () async {
                            LogoutApiService()
                                .logoutUser()
                                .then((result) async {
                              if (result == "true") {
                                TokenManager().setToken('');
                                IdManager().setId('');
                                RegionManager().setRegion('');
                                await Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => WillPopScope(
                                      onWillPop: () async {
                                        return false;
                                      },
                                      child: LoginTabbar(),
                                    ),
                                  ),
                                );
                              }
                            });
                          },
                          icon: Image.asset(
                            "assets/images/logout.png",
                            height: 20.h,
                            width: 25.w,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                          ),
                        ),
                      ],
                    ),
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
                          ["create_profile"]['code_verif'],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 21.sp,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      _translationController.translations["pages"]
                          ["create_profile"]['enter_code'],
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
                          const SizedBox(
                            height: 50,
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
                              separatorBuilder: (index) =>
                                  const SizedBox(width: 3),
                              onChanged: (value) {
                                valuecode = value;
                              },
                              hapticFeedbackType:
                                  HapticFeedbackType.lightImpact,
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
                                        : AppConst.slidebtnright,
                                  ),
                                ],
                              ),
                              focusedPinTheme: defaultPinTheme.copyWith(
                                decoration:
                                    defaultPinTheme.decoration!.copyWith(
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? AppConst
                                            .green 
                                        : AppConst
                                            .inactiveInd, 
                                  ),
                                ),
                              ),
                              submittedPinTheme: defaultPinTheme.copyWith(
                                decoration:
                                    defaultPinTheme.decoration!.copyWith(
                                  color: const Color.fromRGBO(243, 246, 249, 0),
                                  borderRadius: BorderRadius.circular(19),
                                  border: Border.all(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? AppConst
                                            .green 
                                        : AppConst
                                            .inactiveInd,
                                  ),
                                ),
                              ),
                              errorPinTheme: defaultPinTheme.copyBorderWith(
                                border: Border.all(
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors
                                          .orange 
                                      : Colors
                                          .red, 
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 50,
                          ),
                          BlocListener<BlocRegGsmBloc, BlocRegGsmState>(
                            listener: (context, state) {
                              if (state is RegGsmLoading) {
                                Center(
                                  child: LoadingAnimationWidget.inkDrop(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : AppConst.text,
                                    size: 35,
                                  ),
                                );
                              } else if (state is RegGsmSuccCodeEvent) {
                                FirstManager().setFirst(1);
                                Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                          create: (context) =>
                                              BlocRegEmailBloc(RegEmailRepo()),
                                        ),
                                      ],
                                      child: widget.status == "not"
                                          ? creation_profile_email(
                                              phone: widget.phone,
                                            )
                                          : OnboardingScreen(),
                                    ),
                                  ),
                                );
                              } else if (state is RegGsmConfError) {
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
                                      ["create_profile"]['confirm'],
                              action: () {
                                if (formKey.currentState!.validate()) {
                                  focusNode.unfocus();
                                  String token = TokenManager().token;
                                  if (widget.status == "yes") {
                                    userService
                                        .getUserDetailsall()
                                        .then((value) {
                                      var data = User.fromJson(value);
                                      phoneupdate = data.phone;
                                      _blocRegGsmBloc!.add(
                                        RegGsmConfCodeEvent(
                                          token: token,
                                          code: valuecode,
                                          gsm: widget.status == "yes"
                                              ? phoneupdate
                                              : widget.phone,
                                          type: "phone",
                                        ),
                                      );
                                    });
                                  } else {
                                    _blocRegGsmBloc!.add(
                                      RegGsmConfCodeEvent(
                                        token: token,
                                        code: valuecode,
                                        gsm: widget.phone,
                                        type: "phone",
                                      ),
                                    );
                                  }
                                }
                              },
                            ),
                          ),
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
                          _translationController.translations["pages"]
                              ["reset_password"]["get_code"],
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontSize: 11.sp,
                                  ),
                        ),
                        TimerButton(
                          onTap: () async {
                            setState(() {
                              String token = TokenManager().token;
                              regGsmRepo.sendVerificationCodeGsm(
                                  token, "phone");
                            });
                          },
                        ),
                      ],
                    ),
                  ]),
                )),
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
