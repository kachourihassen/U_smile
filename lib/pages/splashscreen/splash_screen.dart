// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/register_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/repo_register_email.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_money/repo_money.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/Create_profile/creation_profile_email.dart';
import 'package:usmile/pages/Profile/Create_profile/creation_profile_phone.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_email.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_gsm.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput_lead/pinput_account_email_lead.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  UcoinsExchangeApiService apiService = UcoinsExchangeApiService();
  late AnimationControllerManager
      _animationControllerManager; // Marking it as 'late'
  @override
  void initState() {
    super.initState();
    _navigatetohome();
    _animationControllerManager = AnimationControllerManager();
    _animationControllerManager.initAnimationController(this);
  }

  @override
  void dispose() {
    _animationControllerManager.dispose();
    super.dispose();
  }

  UserService userService = UserService();
  RegEmailRepo regEmailRepo = RegEmailRepo();
  RegGsmRepo regGsmRepo = RegGsmRepo();

  _navigatetohome() async {
    await Future.delayed(Duration(milliseconds: 4500), () {});
    await TokenManager().loadToken();
    var token = TokenManager().token;

    token != "" ? apiService.getcurrenciesexchange() : "";

    token != ""
        ? userService.getUserDetailsall().then((value) {
            String token = TokenManager().token;
            var data = User.fromJson(value);
            if (data.email != null &&
                data.emailVerifiedAt == null &&
                data.phone == null &&
                data.phoneVerifiedAt == null) {
              regEmailRepo.sendVerificationCode(token, 'email');
              return Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => BlocRegEmailBloc(RegEmailRepo()),
                        ),
                      ],
                      child: Verif_account_email(
                          emailfrom: data.email, status: "not")),
                ),
              );
            } else if (data.phone != null &&
                data.phoneVerifiedAt == null &&
                data.email == null &&
                data.emailVerifiedAt == null) {
              regGsmRepo.sendVerificationCodeGsm(token, "phone");
              return Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => BlocRegGsmBloc(RegGsmRepo()),
                        ),
                      ],
                      child:
                          Verif_account_gsm(phone: data.phone, status: "not")),
                ),
              );
            } else if (data.email != null &&
                data.emailVerifiedAt != null &&
                data.phone == null &&
                data.phoneVerifiedAt == null) {
              return Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => BlocRegGsmBloc(RegGsmRepo()),
                      ),
                    ],
                    child: creation_profile_gsm(
                      email: data.email,
                    ),
                  ),
                ),
              );
            } else if (data.phone != null &&
                data.phoneVerifiedAt != null &&
                data.email == null &&
                data.emailVerifiedAt == null) {
              return Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => BlocRegEmailBloc(RegEmailRepo()),
                      ),
                    ],
                    child: creation_profile_email(
                      phone: data.phone,
                    ),
                  ),
                ),
              );
            } else if (data.email != null &&
                data.emailVerifiedAt != null &&
                data.phone != null &&
                data.phoneVerifiedAt == null) {
              regGsmRepo.sendVerificationCodeGsm(token, "phone");
              return Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => BlocRegGsmBloc(RegGsmRepo()),
                        ),
                      ],
                      child:
                          Verif_account_gsm(phone: data.phone, status: "yes")),
                ),
              );
            } else if (data.phone != null &&
                data.phoneVerifiedAt != null &&
                data.email != null &&
                data.emailVerifiedAt == null) {
              regEmailRepo.sendVerificationCode(token, 'email');
              return Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => BlocRegEmailBloc(RegEmailRepo()),
                        ),
                      ],
                      child: Verif_account_email(
                          emailfrom: data.email, status: "yes")),
                ),
              );
            } else if (data.phone != null &&
                data.phoneVerifiedAt == null &&
                data.email != null &&
                data.emailVerifiedAt == null) {
              regEmailRepo.sendVerificationCode(token, 'email');
              return Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => BlocRegEmailBloc(RegEmailRepo()),
                        ),
                      ],
                      child: Verif_account_email_lead(
                          emailfrom: data.email,
                          phonefrom: data.phone,
                          status: "yes")),
                ),
              );
            } else if (data.email != null &&
                data.emailVerifiedAt != null &&
                data.phone != null &&
                data.phoneVerifiedAt != null) {
              return Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => DashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => BalenceDashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => LeadfieulleBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => UserBloc((UserService())),
                      ),
                    ],
                    child: const Dashbord(),
                  ),
                ),
              );
            }
          })
        : Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => LoginTabbar(),
            ),
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
              Color.fromARGB(255, 193, 126, 245),
              Color.fromARGB(255, 117, 59, 245)
            ])),
        child: Center(
          child: Lottie.asset(
            "assets/images/splash_animation.json",
            height: 100.h,
            width: 100.w,
            controller: _animationControllerManager
                .controller, // Utiliser le controller de l'AnimationControllerManager
            onLoaded: (composition) {
              // Diminuer la vitesse de l'animation
              _animationControllerManager.controller
                ..duration = composition.duration
                ..forward();
              _animationControllerManager.controller.animateTo(1.0,
                  duration: Duration(
                      milliseconds:
                          (composition.duration.inMilliseconds * 2).round()),
                  curve: Curves
                      .linear); // Modifier la vitesse ici (2.0 pour une moitié de la vitesse normale)
            },
          ),
        ),
      ),
    );
  }
}

class AnimationControllerManager {
  late AnimationController _controller; // Marking it as 'late'

  AnimationController get controller => _controller;

  void initAnimationController(TickerProvider vsync) {
    _controller = AnimationController(
      vsync: vsync,
      animationBehavior: AnimationBehavior.preserve,
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          // Animation finished, start it again in reverse
          _controller.reverse();
        } else if (status == AnimationStatus.dismissed) {
          // Reverse finished, start the animation from the beginning
          _controller.forward();
        }
      });
  }

  void dispose() {
    _controller.dispose();
  }
}
