import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/Dashboard/widgets/app_tour_value.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';
// import 'package:usmile/widgets/tokenmanager.dart';
import '../../bloc/bloc_dash/repo_dash.dart';
import '../../bloc/bloc_user/repo_user.dart';

class SixthPage extends StatefulWidget {
  const SixthPage({super.key});

  @override
  State<SixthPage> createState() => _SixthPageState();
}

final TranslationController _translationController = Get.find();

class _SixthPageState extends State<SixthPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
            gradient: LinearGradient(colors: [
          Color(0xff33006F).withOpacity(0.28),
          Color(0xff4900AD).withOpacity(0.28),
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 80.h),
            Container(
              width: double.infinity,
              child: Lottie.asset(
                "assets/images/Gift_1.json",
                height: 350.h,
              ),
            ),
            SizedBox(height: 30.h),
            Padding(
              padding: EdgeInsets.only(left: 30.w, right: 30.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["congrats"] ??
                        "Félicitations !!",
                    style: TextStyle(
                        fontSize: 36.sp,
                        color: Color(0xff561FE4),
                        fontWeight: FontWeight.bold),
                  ),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["mission_success"] ??
                        "Tu as réussi ton défi avec talent !!",
                    style: TextStyle(
                      fontSize: 17.sp,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    _translationController.translations["pages"]
                            ["first_ucoins_gift"]["u_coin_refill"] ??
                        "Dés qu’une promo a été sélectionnée, nous remplirons ton Coffre de U-coins",
                    style: TextStyle(
                        fontSize: 17.sp,
                        color: Colors.white,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            Center(
              child: Button_swipe(
                title: _translationController.translations["pages"]
                        ["first_ucoins_gift"]["join_app"] ??
                    "Rejoindre l'appli",
                action: () async {
                  // Update the values
                  await AppTourManager().loadAppTour();
                  updateLaunchAppTour(true).then((_) {
                    updateAppTourTermination(0).then((_) {
                      // Retrieve the values
                      getLaunchAppTour().then((launchAppTourValue) {
                        getAppTourTermination().then((appTourTerminationValue) {
                          // Print the values
                          print(
                              'launchAppTourValue before nav: $launchAppTourValue');
                          print(
                              'appTourTerminationValue before nav: $appTourTerminationValue');

                          // Navigate after both values are retrieved

                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => MultiBlocProvider(
                                providers: [
                                  BlocProvider(
                                    create: (context) =>
                                        DashbordBloc((DashRepo())),
                                  ),
                                  BlocProvider(
                                    create: (context) =>
                                        BalenceDashbordBloc((DashRepo())),
                                  ),
                                  BlocProvider(
                                    create: (context) =>
                                        LeadfieulleBloc((DashRepo())),
                                  ),
                                  BlocProvider(
                                    create: (context) =>
                                        UserBloc((UserService())),
                                  ),
                                ],
                                child: const Dashbord(),
                              ),
                            ),
                          );
                        });
                      });
                    });
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

 // FirstManager().setFirst(0);
                  // FirstAuthManager().setFirstAuth(0);
