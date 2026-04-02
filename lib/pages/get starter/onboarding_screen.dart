import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/get%20starter/onboarding_new.dart';
import 'package:usmile/pages/get%20starter/widgets/balanceWidget.dart';
import '../../internationalization/translation_controller.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({Key? key}) : super(key: key);

  @override
  _OnboardingScreenState createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final TranslationController _translationController = Get.find();
  final PageController _pageController = PageController();
  int _currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          decoration: BoxDecoration(
              gradient: LinearGradient(
            colors: _currentPage >= 5
                ? Theme.of(context).brightness == Brightness.dark
                    ? [Color(0xff5810E0), Color(0xff320090)]
                    : [Color(0xff5810E0), Color(0xffFCFCFC)]
                : _currentPage >= 3
                    ? Theme.of(context).brightness == Brightness.dark
                        ? [Color(0xff81D7FF), Color(0xff3000D0)]
                        : [Color(0xff81D7FF), Color(0xffFAF7FF)]
                    : Theme.of(context).brightness == Brightness.dark
                        ? [Color(0xffAA8CFE), Color(0xff0E0867)]
                        : [Color(0xffAA8CFE), Color(0xffFAF7FF)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          )),
          width: double.infinity,
          height: double.infinity,
        ),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: PageView(
                controller: _pageController,
                onPageChanged: (index) {
                  setState(() {
                    _currentPage = index;
                  });
                },
                children: [
                  OnboardingPage(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (context) => DashbordBloc((DashRepo())),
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
                                create: (context) => UserBloc((UserService())),
                              ),
                            ],
                            child: Dashbord(),
                          ),
                        ),
                      );
                    },
                    child: Column(
                      children: [
                        SizedBox(height: 50.h),
                        Obx(() => SizedBox(
                              width: 300.w,
                              child: Text(
                                _translationController.translations["pages"]
                                        ["onboarding"]["welcome"] ??
                                    "BIENVENUE \n dans la U-APP",
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        fontSize: 28.sp,
                                        fontWeight: FontWeight.bold),
                                textAlign: TextAlign.center,
                              ),
                            )),
                        SizedBox(height: 50.h),
                        SvgPicture.asset("assets/images/u_onboarding.svg",
                            height: 121.h, width: 120.w),
                        SizedBox(height: 200.h),
                        Obx(() => Text(
                              _translationController.translations["pages"]
                                      ["onboarding"]["onboarding_first"] ??
                                  "Aidez - Développez - Gagnez",
                              style: GoogleFonts.poppins(
                                  fontSize: 23.sp,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.none,
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.white
                                      : AppConst.text),
                              textAlign: TextAlign.center,
                              
                            )),
                      ],
                    ),
                  ),
                  // OnboardingPage(
                  //   child: Column(
                  //     children: [
                  //       SvgPicture.asset("assets/images/onboarding_help1.svg",
                  //           height: 400.h, width: 325.w),
                  //       SizedBox(height: 50.h),
                  //       Obx(() => Text(
                  //             _translationController.translations["pages"]
                  //                     ["onboarding"]["help"] ??
                  //                 "Aidez",
                  //             style: Theme.of(context)
                  //                 .textTheme
                  //                 .bodyLarge
                  //                 ?.copyWith(
                  //                     fontSize: 35.sp,
                  //                     fontWeight: FontWeight.bold),
                  //           )),
                  //       SizedBox(height: 10.h),
                  //       Obx(() => Padding(
                  //             padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //             child: RichText(
                  //               textAlign: TextAlign.center,
                  //               text: TextSpan(
                  //                 children: [
                  //                   TextSpan(
                  //                     text:
                  //                         "${_translationController.translations["pages"]["onboarding"]["transformer"]} ",
                  //                     style: GoogleFonts.poppins(
                  //                         fontSize: 17.sp,
                  //                         fontWeight: FontWeight.w400,
                  //                         decoration: TextDecoration.none,
                  //                         color: Theme.of(context).brightness ==
                  //                                 Brightness.dark
                  //                             ? Colors.white
                  //                             : AppConst.text),
                  //                   ),
                  //                   TextSpan(
                  //                     text: _translationController
                  //                                 .translations["pages"]
                  //                             ["onboarding"]["en_amusant"] ??
                  //                         "en t'amusant",
                  //                     style: GoogleFonts.poppins(
                  //                       fontSize: 17.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       decoration: TextDecoration.none,
                  //                       color: Theme.of(context).brightness ==
                  //                               Brightness.dark
                  //                           ? Colors.white
                  //                           : AppConst.text,
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           )),
                  //       // Padding(
                  //       //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //       //   child: Obx(() => Text(
                  //       //         _translationController.translations["pages"]
                  //       //                 ["onboarding"]["transformer"] ??
                  //       //             "Transforme ta vie et celle des autres en t'amusant",
                  //       //         style: GoogleFonts.poppins(
                  //       //             fontSize: 17.sp,
                  //       //             fontWeight: FontWeight.w400,
                  //       //             decoration: TextDecoration.none,
                  //       //             color: Theme.of(context).brightness ==
                  //       //                     Brightness.dark
                  //       //                 ? Colors.white
                  //       //                 : AppConst.text),

                  //       //         textAlign: TextAlign.center,
                  //       //       )),
                  //       // ),
                  //     ],
                  //   ),
                  //   onPressed: () {
                  //     Navigator.of(context).pushReplacement(
                  //       MaterialPageRoute(
                  //         builder: (context) => MultiBlocProvider(
                  //           providers: [
                  //             BlocProvider(
                  //               create: (context) => DashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   BalenceDashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   LeadfieulleBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) => UserBloc((UserService())),
                  //             ),
                  //           ],
                  //           child: Dashbord(),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                  OnboardingPage(
                    child: Column(
                      children: [
                        //TransactionWidget(),
                        SizedBox(
                          height: 40.h,
                        ),
                        Image.asset("assets/images/onboarding_help2.png",
                            height: 360.h, width: 500.w),
                        Obx(() => Text(
                              _translationController.translations["pages"]
                                      ["onboarding"]["help"] ??
                                  "Aidez",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      fontSize: 35.sp,
                                      fontWeight: FontWeight.bold),
                            )),
                        Obx(() => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.w),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          "${_translationController.translations["pages"]["onboarding"]["partager"]} ",
                                      style: GoogleFonts.poppins(
                                          fontSize: 17.sp,
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.none,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text),
                                    ),
                                    TextSpan(
                                      text: _translationController
                                                  .translations["pages"]
                                              ["onboarding"]["partager_2"] ??
                                          "en leur partageant des ",
                                      style: GoogleFonts.poppins(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        decoration: TextDecoration.none,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                      ),
                                    ),
                                    TextSpan(
                                      text:
                                          " ${_translationController.translations["pages"]["onboarding"]["partager_3"]} ",
                                      style: GoogleFonts.poppins(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.bold,
                                        decoration: TextDecoration.none,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                      ),
                                    ),
                                    TextSpan(
                                      text: _translationController
                                                  .translations["pages"]
                                              ["onboarding"]["partager_4"] ??
                                          "sur des produits et services du quotidien et gagne des U-coins en échange.",
                                      style: GoogleFonts.poppins(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        decoration: TextDecoration.none,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                        //   child: Obx(() => Text(
                        //         _translationController.translations["pages"]
                        //                 ["onboarding"]["partager"] ??
                        //             "Partage des offres exclusives, fais baisser les factures de tes proches et reçois des U-Coins en échange.",

                        //         style: GoogleFonts.poppins(
                        //             fontSize: 17.sp,
                        //             fontWeight: FontWeight.w400,
                        //             decoration: TextDecoration.none,
                        //             color: Theme.of(context).brightness ==
                        //                     Brightness.dark
                        //                 ? Colors.white
                        //                 : AppConst.text),
                        //         // style: Theme.of(context)
                        //         //     .textTheme
                        //         //     .bodyLarge
                        //         //     ?.copyWith(fontSize: 17.sp),
                        //         textAlign: TextAlign.center,
                        //       )),
                        // ),
                      ],
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (context) => DashbordBloc((DashRepo())),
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
                                create: (context) => UserBloc((UserService())),
                              ),
                            ],
                            child: Dashbord(),
                          ),
                        ),
                      );
                    },
                  ),
                  // OnboardingPage(
                  //   child: Column(
                  //     children: [
                  //       Image.asset("assets/images/developper_onboard.png",
                  //           height: 400.h, width: 325.w),
                  //       Obx(() => Text(
                  //             _translationController.translations["pages"]
                  //                     ["onboarding"]["developper"] ??
                  //                 "Développez",
                  //             style: Theme.of(context)
                  //                 .textTheme
                  //                 .bodyLarge
                  //                 ?.copyWith(
                  //                     fontSize: 35.sp,
                  //                     fontWeight: FontWeight.bold),
                  //           )),
                  //       SizedBox(height: 10.h),
                  //       Obx(() => Padding(
                  //             padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //             child: RichText(
                  //               textAlign: TextAlign.center,
                  //               text: TextSpan(
                  //                 children: [
                  //                   TextSpan(
                  //                     text: _translationController
                  //                                 .translations["pages"]
                  //                             ["onboarding"]["organisation"] ??
                  //                         "Organisation, communication, confiance en toi, gestion du stress, ... Développe rapidement ",
                  //                     style: GoogleFonts.poppins(
                  //                         fontSize: 17.sp,
                  //                         fontWeight: FontWeight.w400,
                  //                         decoration: TextDecoration.none,
                  //                         color: Theme.of(context).brightness ==
                  //                                 Brightness.dark
                  //                             ? Colors.white
                  //                             : AppConst.text),
                  //                   ),
                  //                   TextSpan(
                  //                     text:
                  //                         " ${_translationController.translations["pages"]["onboarding"]["organisation_1"]} ",
                  //                     style: GoogleFonts.poppins(
                  //                       fontSize: 17.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       decoration: TextDecoration.none,
                  //                       color: Theme.of(context).brightness ==
                  //                               Brightness.dark
                  //                           ? Colors.white
                  //                           : AppConst.text,
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           )),
                  //       // Padding(
                  //       //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //       //   child: Obx(() => Text(
                  //       //         _translationController.translations["pages"]
                  //       //                 ["onboarding"]["organisation"] ??
                  //       //             "Organisation, communication, confiance en toi, leadership…découvre du contenu exclusif et développe rapidement des compétences qui vont t’accompagner toute ta vie.",
                  //       //         style: GoogleFonts.poppins(
                  //       //             fontSize: 15.sp,
                  //       //             fontWeight: FontWeight.w400,
                  //       //             decoration: TextDecoration.none,
                  //       //             color: Theme.of(context).brightness ==
                  //       //                     Brightness.dark
                  //       //                 ? Colors.white
                  //       //                 : AppConst.text),
                  //       //         // style: Theme.of(context)
                  //       //         //     .textTheme
                  //       //         //     .bodyLarge
                  //       //         //     ?.copyWith(fontSize: 15.sp),
                  //       //         textAlign: TextAlign.center,
                  //       //       )),
                  //       // ),
                  //     ],
                  //   ),
                  //   onPressed: () {
                  //     Navigator.of(context).pushReplacement(
                  //       MaterialPageRoute(
                  //         builder: (context) => MultiBlocProvider(
                  //           providers: [
                  //             BlocProvider(
                  //               create: (context) => DashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   BalenceDashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   LeadfieulleBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) => UserBloc((UserService())),
                  //             ),
                  //           ],
                  //           child: Dashbord(),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                  OnboardingPage(
                    child: Column(
                      children: [
                        Image.asset("assets/images/developper_onboard2.png",
                            height: 400.h, width: 325.w),
                        Obx(() => Text(
                              _translationController.translations["pages"]
                                      ["onboarding"]["developper"] ??
                                  "Développez",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      fontSize: 35.sp,
                                      fontWeight: FontWeight.bold),
                            )),
                        SizedBox(height: 10.h),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 25.w),
                          child: Obx(() => Text(
                                _translationController.translations["pages"]
                                        ["onboarding"]["header_quote"] ??
                                    "“Seul on va vite, ensemble on va loin.”",
                                style: GoogleFonts.poppins(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.w400,
                                    decoration: TextDecoration.none,
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : AppConst.text),
                                // style: Theme.of(context)
                                //     .textTheme
                                //     .bodyLarge
                                //     ?.copyWith(fontSize: 17.sp),
                                textAlign: TextAlign.center,
                              )),
                        ),
                        SizedBox(height: 5.h),
                        Obx(() => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.w),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          "${_translationController.translations["pages"]["onboarding"]["invite_friends"]} ",
                                      style: GoogleFonts.poppins(
                                          fontSize: 17.sp,
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.none,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text),
                                    ),
                                    TextSpan(
                                      text: _translationController
                                                      .translations["pages"]
                                                  ["onboarding"]
                                              ["invite_friends_1"] ??
                                          "et formez une équipe prête à relever tous les défis",
                                      style: GoogleFonts.poppins(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        decoration: TextDecoration.none,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                        //   child: Obx(() => Text(
                        //         _translationController.translations["pages"]
                        //                 ["onboarding"]["invite_friends"] ??
                        //             "Invite tes amis à rejoindre l’aventure et formez une équipe prête à relever tous les défis.",
                        //         style: GoogleFonts.poppins(
                        //             fontSize: 17.sp,
                        //             fontWeight: FontWeight.w400,
                        //             decoration: TextDecoration.none,
                        //             color: Theme.of(context).brightness ==
                        //                     Brightness.dark
                        //                 ? Colors.white
                        //                 : AppConst.text),
                        //         // style: Theme.of(context)
                        //         //     .textTheme
                        //         //     .bodyLarge
                        //         //     ?.copyWith(fontSize: 17.sp),
                        //         textAlign: TextAlign.center,
                        //       )),
                        // ),
                      ],
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (context) => DashbordBloc((DashRepo())),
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
                                create: (context) => UserBloc((UserService())),
                              ),
                            ],
                            child: Dashbord(),
                          ),
                        ),
                      );
                    },
                  ),
                  // OnboardingPage(
                  //   child: Column(
                  //     children: [
                  //       SizedBox(height: 60.h),
                  //       LevelWidget(
                  //         text:
                  //             "${_translationController.translations["pages"]["dashboard"]["level"]} 1",
                  //         imgPath: "assets/images/level1_.png",
                  //         textColor: Color(0xff902DAB),
                  //         currentValue: 100,
                  //         targetValue: 100,
                  //         startDelay: Duration(seconds: 0),
                  //       ),
                  //       LevelWidget(
                  //         text:
                  //             "${_translationController.translations["pages"]["dashboard"]["level"]} 2",
                  //         imgPath: "assets/images/level2.png",
                  //         textColor: Color(0xffC4FF24),
                  //         currentValue: 60,
                  //         targetValue: 100,
                  //         startDelay: Duration(seconds: 2),
                  //       ),
                  //       LevelWidget(
                  //         text:
                  //             "${_translationController.translations["pages"]["dashboard"]["level"]} 3",
                  //         imgPath: "assets/images/level3.png",
                  //         textColor: Color(0xffFFA702),
                  //         currentValue: 0,
                  //         targetValue: 100,
                  //         startDelay: Duration(seconds: 4),
                  //       ),
                  //       SizedBox(height: 60.h),
                  //       Obx(() => Text(
                  //             _translationController.translations["pages"]
                  //                     ["onboarding"]["win"] ??
                  //                 "Gagnez",
                  //             style: Theme.of(context)
                  //                 .textTheme
                  //                 .bodyLarge
                  //                 ?.copyWith(
                  //                     fontSize: 35.sp,
                  //                     fontWeight: FontWeight.bold),
                  //           )),
                  //       SizedBox(height: 15.h),
                  //       Obx(() => Padding(
                  //             padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //             child: RichText(
                  //               textAlign: TextAlign.center,
                  //               text: TextSpan(
                  //                 children: [
                  //                   TextSpan(
                  //                     text: _translationController
                  //                                 .translations["pages"]
                  //                             ["onboarding"]["missions"] ??
                  //                         "Avec la team ou en solo, ",
                  //                     style: GoogleFonts.poppins(
                  //                         fontSize: 17.sp,
                  //                         fontWeight: FontWeight.w400,
                  //                         decoration: TextDecoration.none,
                  //                         color: Theme.of(context).brightness ==
                  //                                 Brightness.dark
                  //                             ? Colors.white
                  //                             : AppConst.text),
                  //                   ),
                  //                   TextSpan(
                  //                     text:
                  //                         " ${_translationController.translations["pages"]["onboarding"]["missions_1"]} ",
                  //                     style: GoogleFonts.poppins(
                  //                       fontSize: 17.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       decoration: TextDecoration.none,
                  //                       color: Theme.of(context).brightness ==
                  //                               Brightness.dark
                  //                           ? Colors.white
                  //                           : AppConst.text,
                  //                     ),
                  //                   ),
                  //                   TextSpan(
                  //                     text: _translationController
                  //                                 .translations["pages"]
                  //                             ["onboarding"]["missions_2"] ??
                  //                         "niveau après niveau, challenge après challenge... ",
                  //                     style: GoogleFonts.poppins(
                  //                         fontSize: 17.sp,
                  //                         fontWeight: FontWeight.w400,
                  //                         decoration: TextDecoration.none,
                  //                         color: Theme.of(context).brightness ==
                  //                                 Brightness.dark
                  //                             ? Colors.white
                  //                             : AppConst.text),
                  //                   ),
                  //                   TextSpan(
                  //                     text:
                  //                         "\n${_translationController.translations["pages"]["onboarding"]["missions_3"]}",
                  //                     style: GoogleFonts.poppins(
                  //                       fontSize: 17.sp,
                  //                       fontWeight: FontWeight.bold,
                  //                       decoration: TextDecoration.none,
                  //                       color: Theme.of(context).brightness ==
                  //                               Brightness.dark
                  //                           ? Colors.white
                  //                           : AppConst.text,
                  //                     ),
                  //                   ),
                  //                 ],
                  //               ),
                  //             ),
                  //           )),
                  //       // Padding(
                  //       //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                  //       //   child: Obx(() => Text(
                  //       //         _translationController.translations["pages"]
                  //       //                 ["onboarding"]["missions"] ??
                  //       //             "Missions, aventures, challenges…seul ou en équipe…relève les défis et gravis les marches du succès niveaux après niveaux…jusqu’où iras-tu ?",
                  //       //         style: GoogleFonts.poppins(
                  //       //             fontSize: 17.sp,
                  //       //             fontWeight: FontWeight.w400,
                  //       //             decoration: TextDecoration.none,
                  //       //             color: Theme.of(context).brightness ==
                  //       //                     Brightness.dark
                  //       //                 ? Colors.white
                  //       //                 : AppConst.text),
                  //       //         // style: Theme.of(context)
                  //       //         //     .textTheme
                  //       //         //     .bodyLarge
                  //       //         //     ?.copyWith(fontSize: 17.sp),
                  //       //         textAlign: TextAlign.center,
                  //       //       )),
                  //       // ),
                  //     ],
                  //   ),
                  //   onPressed: () {
                  //     Navigator.of(context).pushReplacement(
                  //       MaterialPageRoute(
                  //         builder: (context) => MultiBlocProvider(
                  //           providers: [
                  //             BlocProvider(
                  //               create: (context) => DashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   BalenceDashbordBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) =>
                  //                   LeadfieulleBloc((DashRepo())),
                  //             ),
                  //             BlocProvider(
                  //               create: (context) => UserBloc((UserService())),
                  //             ),
                  //           ],
                  //           child: Dashbord(),
                  //         ),
                  //       ),
                  //     );
                  //   },
                  // ),
                  OnboardingPage(
                    child: Column(
                      children: [
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                        //   child: Obx(() => Text(
                        //         _translationController.translations["pages"]
                        //                 ["onboarding"]["offer"] ??
                        //             "Une offre que tu as partagée a été validée ?",
                        //         style: GoogleFonts.poppins(
                        //             fontSize: 15.sp,
                        //             fontWeight: FontWeight.w400,
                        //             decoration: TextDecoration.none,
                        //             color: Theme.of(context).brightness ==
                        //                     Brightness.dark
                        //                 ? Colors.white
                        //                 : AppConst.text),
                        //         // style: Theme.of(context)
                        //         //     .textTheme
                        //         //     .bodyLarge
                        //         //     ?.copyWith(fontSize: 15.sp),
                        //         textAlign: TextAlign.center,
                        //       )),
                        // ),
                        // SizedBox(height: 10.h),
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                        //   child: Obx(() => Text(
                        //         _translationController.translations["pages"]
                        //                 ["onboarding"]["bonne_nouvelle"] ??
                        //             "Bonne Nouvelle !",
                        //         style: GoogleFonts.poppins(
                        //             fontSize: 15.sp,
                        //             fontWeight: FontWeight.w400,
                        //             decoration: TextDecoration.none,
                        //             color: Theme.of(context).brightness ==
                        //                     Brightness.dark
                        //                 ? Colors.white
                        //                 : AppConst.text),
                        //         // style: Theme.of(context)
                        //         //     .textTheme
                        //         //     .bodyLarge
                        //         //     ?.copyWith(fontSize: 15.sp),
                        //         textAlign: TextAlign.center,
                        //       )),
                        // ),
                        SizedBox(height: 50.h),
                        BalanceWidget(),
                        SizedBox(height: 95.h),
                        Obx(() => Text(
                              _translationController.translations["pages"]
                                      ["onboarding"]["win"] ??
                                  "Gagnez",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      fontSize: 35.sp,
                                      fontWeight: FontWeight.bold),
                            )),
                        SizedBox(height: 15.h),

                        SizedBox(height: 10.h),
                        Obx(() => Padding(
                              padding: EdgeInsets.symmetric(horizontal: 25.w),
                              child: RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                      text:
                                          "${_translationController.translations["pages"]["onboarding"]["reception_ucoins"]} ",
                                      style: GoogleFonts.poppins(
                                          fontSize: 17.sp,
                                          fontWeight: FontWeight.bold,
                                          decoration: TextDecoration.none,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text),
                                    ),
                                    TextSpan(
                                      text: _translationController
                                                      .translations["pages"]
                                                  ["onboarding"]
                                              ["reception_ucoins_1"] ??
                                          "contre des produits ou services dans la U-APP, des bons cadeaux... ou un virement en cash sur ton compte en banque",
                                      style: GoogleFonts.poppins(
                                        fontSize: 17.sp,
                                        fontWeight: FontWeight.w400,
                                        decoration: TextDecoration.none,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )),
                        // Padding(
                        //   padding: EdgeInsets.symmetric(horizontal: 25.w),
                        //   child: Obx(() => Text(
                        //         _translationController.translations["pages"]
                        //                 ["onboarding"]["reception_ucoins"] ??
                        //             "Reçois des U-Coins et échange-les contre des produits sélectionnés par U-App, des bons cadeaux…ou un virement en cash sur ton compte en banque.",
                        //         style: GoogleFonts.poppins(
                        //             fontSize: 16.sp,
                        //             fontWeight: FontWeight.w400,
                        //             decoration: TextDecoration.none,
                        //             color: Theme.of(context).brightness ==
                        //                     Brightness.dark
                        //                 ? Colors.white
                        //                 : AppConst.text),
                        //         // style: Theme.of(context)
                        //         //     .textTheme
                        //         //     .bodyLarge
                        //         //     ?.copyWith(fontSize: 15.sp),
                        //         textAlign: TextAlign.center,
                        //       )),
                        // ),
                      ],
                    ),
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (context) => MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (context) => DashbordBloc((DashRepo())),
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
                                create: (context) => UserBloc((UserService())),
                              ),
                            ],
                            child: Dashbord(),
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                    width: MediaQuery.of(context).size.width * .1,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      4,
                      (index) => buildDot(index, _currentPage == index),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : AppConst.text),
                    child: Center(
                      child: IconButton(
                        onPressed: () {
                          if (_currentPage < 3) {
                            _pageController.animateToPage(
                              _currentPage + 1,
                              duration: Duration(milliseconds: 500),
                              curve: Curves.ease,
                            );
                          } else {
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
                                  child: Dashbord(),
                                ),
                              ),
                            );
                          }
                        },
                        icon: Icon(
                          _currentPage == 3
                              ? CupertinoIcons.check_mark
                              : CupertinoIcons.chevron_forward,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppConst.text
                              : Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget buildDot(int index, bool isCurrentPage) {
    return AnimatedContainer(
      duration: Duration(milliseconds: 300),
      margin: EdgeInsets.all(2.0),
      width: isCurrentPage ? 28.0 : 8.0,
      height: 8.0,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        color: isCurrentPage
            ? Theme.of(context).brightness == Brightness.light
                ? AppConst.text
                : Colors.white // Change to your desired color in dark mode
            : Theme.of(context).brightness == Brightness.light
                ? AppConst.text.withOpacity(0.20)
                : Colors.white.withOpacity(0.58),
      ),
    );
  }
}
