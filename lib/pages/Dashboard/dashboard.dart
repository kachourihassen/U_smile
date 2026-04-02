// ignore_for_file: unnecessary_null_comparison
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:lite_rolling_switch/lite_rolling_switch.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/bloc/bloc_money/repo_money.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_state.dart';
import 'package:usmile/bloc/notifications/notification_service.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/bloc/userLanguage/update_user_app_tour.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
// import 'package:usmile/pages/Dashboard/Part1.dart';
import 'package:usmile/pages/Dashboard/Part1_mini.dart';
import 'package:usmile/pages/Dashboard/Part2.dart';
import 'package:usmile/pages/Dashboard/Part3.dart';
import 'package:usmile/pages/Dashboard/completer_profil.dart';
import 'package:usmile/pages/Dashboard/invite_parrainage.dart';
import 'package:usmile/pages/Dashboard/widgets/app_tour_value.dart';
import 'package:usmile/pages/Dashboard/widgets/card_widget.dart';
import 'package:usmile/pages/Dashboard/widgets/dashboardbtn.dart';
import 'package:usmile/pages/Dashboard/widgets/invite_app_user.dart';
import 'package:usmile/pages/Dashboard/widgets/visit_level.dart';
import 'package:usmile/pages/filleul_app_user/tab_filleul_app_user.dart';
import 'package:usmile/pages/first_ucoins_gift/1st_page.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:usmile/pages/notification.dart';
import 'package:usmile/pages/transation/mytransaction.dart';
import 'package:usmile/widgets/showBottomSheet/showBottomSheet.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import '../../bloc/notifications/get_notifications_controller.dart';
import '../../core/widgets/tutorialDesc.dart';
import '../get starter/onboarding_screen.dart';

class Dashbord extends StatefulWidget {
  const Dashbord({super.key});

  @override
  State<Dashbord> createState() => _DashbordState();
}

class _DashbordState extends State<Dashbord> {
  late GlobalKey levelsKeyFromPart1;
  late GlobalKey inviteFriendKeyFromPart1;
  final GetNotificationsController _getNotificationsController =
      Get.put(GetNotificationsController());
  DashbordBloc? _dashbordBloc;
  LeadfieulleBloc? _leadBloc;
  BalenceDashbordBloc? _balencedBloc;
  UserBloc? _userBloc;
  UcoinsExchangeApiService apiService = UcoinsExchangeApiService();
  bool showText = false;
  String? activebalance = "";
  String active = "0";
  String pending = " ";
  String image = "";
  String firstname = " ";
  bool balancestat = true;
  double somme = 1000.0;
  double score = 0;
  DashRepo dashRepoService = DashRepo();
  UserService userService = UserService();
  UserModel userModel = UserModel();
  TutorialCoachMark? tutorialCoachMark;
  List<TargetFocus> targets = [];
  GlobalKey appTourKey = GlobalKey();
  GlobalKey profileKey = GlobalKey();
  GlobalKey balanceKey = GlobalKey();
  GlobalKey balanceSwitcherKey = GlobalKey();
  GlobalKey showTutorial = GlobalKey();
// GlobalKey levelVisitKey = GlobalKey();
// GlobalKey inviteFriend = GlobalKey();

///////////////////////////////////////////////

  final TranslationController _translationController = Get.find();

  bool? launchAppTourValue;
  int current_level = 0;
  double? Ucoins;
  double? Devise;
  void doing() async {
    await UcoinsManager().loadUcoins();
    await DeviseManager().loadDevise();
  }

  @override
  void initState() {
    super.initState();
    apiService.getcurrenciesexchange();
    _dashbordBloc = BlocProvider.of<DashbordBloc>(context);
    _dashbordBloc!.add(DoFetchdashEvent());
    _leadBloc = BlocProvider.of<LeadfieulleBloc>(context);
    _leadBloc!.add(DoLeadfieulleEvent());
    _balencedBloc = BlocProvider.of<BalenceDashbordBloc>(context);
    _balencedBloc!.add(DoBalencedashEvent());
    _userBloc = BlocProvider.of<UserBloc>(context);
    _userBloc!.add(DogetUserEvent());
    Get.put(IosController());
    Get.put(LevelsController());
    data();
    _getNotificationsController.fetchNotificationsCount();
    NotificationService notificationService = NotificationService();
    notificationService.configureFirebaseMessaging(context);
    fetchDataAndUpdateSomme();
    activebalance = ActiveBalanceManager().activeBalance;
    levelsKeyFromPart1 = GlobalKey();
    inviteFriendKeyFromPart1 = GlobalKey();
    Devise = double.tryParse(DeviseManager().devise.replaceAll(' ', ''));
    Ucoins = double.tryParse(UcoinsManager().ucoins.replaceAll(' ', ''));
    doing();
    go();
    getLaunchAppTourValue();
    getAppTourTermination();

    // Future.delayed(Duration(seconds: 1), () async {
    //   if (FirstAuthManager().firstAuth == 0 || FirstManager().first == 0) {
    //     Future.delayed(Duration(seconds: 1, milliseconds: 0), () {
    //       showHelloPopup();
    //     });
    //   }
    // },
    // );

    Future.delayed(Duration(seconds: 1), () async {
      if (mounted) {
        int appTourTerminated = await getAppTourTermination();
        bool launchAppTourValue = await getLaunchAppTour();

        if (appTourTerminated == 0 && launchAppTourValue == true) {
          _showTutorialPart1();
        }
      }
    });
  }

  Future<void> loadDataAndShowPopup() async {
    await AppTourManager().loadAppTour();

    // print('App Tour Value from the user  : ${AppTourManager().appTour}');

    if (AppTourManager().appTour == true) {
      Future.delayed(Duration(seconds: 1), () {
        showHelloPopup();
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
    _dashbordBloc!.close();
    _leadBloc!.close();
    _balencedBloc!.close();
    _userBloc!.close();
  }

  Future<void> fetchDataAndUpdateSomme() async {
    double value = await calculscore();
    setState(() {
      try {
        somme = (value / 12 * 100);
      } catch (e) {
        somme = 0;
      }
    });
  }

  void data() async {
    var value = await userService.getUserDetailsall();
    print("value[level  id]${value["level"]["id"]}");
    CurrentLevelManager().set_Current_Level(value["level"]["id"]);
    print("value[level  id]${CurrentLevelManager().current_level}");
    current_level = CurrentLevelManager().current_level;
    var data = User.fromJson(value);
    EmailManager().setEmail((data.email).toString());
    PhoneManager().setPhone((data.phone).toString());
    CinManager().setCin((data.profile!.cin).toString());
    AppTourManager().setAppTour(data.profile!.preferences!.appTour!);
    AppTourManager().loadAppTour();
  }

  Future<double> calculscore() async {
    var value = await userService.getUserDetailsall();
    var data = User.fromJson(value);
    score = 0.0;
    var sex = data.profile!.sex.toString();
    (sex != "null") ? score += 1 : score;

    var prenom = data.profile!.firstName.toString();
    (prenom != "null") ? score += 1 : score;

    var nom = data.profile!.lastName.toString();
    (nom != "null") ? score += 1 : score;

    var dndata = data.profile!.birthDate.toString();
    (dndata != "null") ? score += 1 : score;

    var cinRectoImageBase64 = data.profile!.cinRecto.toString();
    (cinRectoImageBase64 != "null") ? score += 1 : score;

    var cinVersoImageBase64 = data.profile!.cinVerso.toString();
    (cinVersoImageBase64 != "null") ? score += 1 : score;

    var selfieImageBase64 = data.profile!.selfie.toString();
    (selfieImageBase64 != "null") ? score += 1 : score;

    var cinscore = data.profile!.cin.toString();
    (cinscore != "null") ? score += 1 : score;

    var iban = data.profile!.iban.toString();
    (iban != "null") ? score += 1 : score;

    var bic = data.profile!.bic.toString();
    (bic != "null") ? score += 1 : score;

    var adress = data.profile!.address.toString();
    (adress != "null") ? score += 1 : score;

    var numero = data.profile!.number.toString();
    (numero != "null") ? score += 1 : score;

    return score;
  }

  Future<void> getLaunchAppTourValue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      launchAppTourValue = prefs.getBool('launchAppTour');
    });
    print("launch app tour value after page 6 : $launchAppTourValue");
  }

  Future<void> loadFirstAuthValue() async {
    try {
      await FirstAuthManager().loadFirstAuth();
      // Print the loaded firstAuth value
      print('Loaded firstAuth: ${FirstAuthManager().firstAuth}');
    } catch (e) {
      // Handle errors, if any
      print('Error loading firstAuth: $e');
    }
  }

  void _showTutorialPart1() {
    if (mounted) {
      _initTargets();
      tutorialCoachMark =
          TutorialCoachMark(targets: targets, useSafeArea: true, hideSkip: true)
            ..show(context: context);
    }
  }

  void showHelloPopup() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return Dialog(
          child: Container(
            width: 294.0.w,
            height: 380.0.h,
            child: Column(
              children: [
                Container(
                  width: 294.0.w,
                  height: 250.0.h,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xff511DE3), Color(0xff3AF589)],
                    ),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(20.r),
                      topRight: Radius.circular(20.r),
                    ),
                  ),
                  child: Lottie.asset("assets/images/Gift1.json",
                      height: 250.h, width: 100.w),
                  //  Padding(
                  //   padding:
                  //       EdgeInsets.symmetric(horizontal: 40.w, vertical: 60.h),
                  //   child: Column(
                  //     crossAxisAlignment: CrossAxisAlignment.center,
                  //     children: [
                  //       Lottie.asset("assets/images/Gift1.json",
                  //           height: 100.h, width: 100.w),
                  //       // SizedBox(
                  //       //   height: 10.h,
                  //       // ),
                  //       // Text(
                  //       //   _translationController.translations["pages"]["login"]
                  //       //       ['perfect'],
                  //       //   style: TextStyle(
                  //       //       color: Colors.white,
                  //       //       fontSize: 24.sp,
                  //       //       fontFamily: "Montserrat"),
                  //       // )
                  //     ],
                  //   ),
                  // ),
                ),
                Expanded(
                  child: Container(
                    width: 294.0,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(20.r),
                        bottomRight: Radius.circular(20.r),
                      ),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal: 20.w, vertical: 10.h),
                      child: Column(
                        children: [
                          Flexible(
                            child: Text(
                              _translationController.translations["pages"]
                                      ["login"]["What_about"] ??
                                  "What about having some U-Coins as a gift ?",
                              style: TextStyle(
                                  fontSize: 14.sp, color: AppConst.text),
                              softWrap: true,
                            ),
                          ),
                          SizedBox(
                            height: 10.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  updateAppTourStatus().then((_) {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(
                                        builder: (BuildContext context) =>
                                            FirstPage(),
                                      ),
                                    );
                                  });
                                },
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    _splitText(
                                      _translationController
                                              .translations["pages"]["login"]
                                          ['continue_pop_up_gift'],
                                    ),
                                    style: TextStyle(
                                        fontSize: 12.sp, color: AppConst.text),
                                  ),
                                ),
                              ),
                            ],
                          )
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  String _splitText(String text) {
    if (text.length > 50) {
      int midIndex = text.length ~/ 2;
      int spaceIndex = text.lastIndexOf(' ', midIndex);
      if (spaceIndex != -1) {
        return text.substring(0, spaceIndex) +
            "\n" +
            text.substring(spaceIndex + 1);
      }
    }
    return text;
  }

  void _initTargets() {
    targets = [
      //appTour
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "appTourKey",
          keyTarget: appTourKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text: _translationController.translations["pages"]["app_tour"]
                          ["app_tour_sugg"] ??
                      "Que dirais-tu d’une visite guidée en moins d’1 min top chrono ?",
                  skip: _translationController.translations["pages"]
                          ["create_profile"]["skip"] ??
                      "Passer",
                  next: _translationController.translations["pages"]
                          ["onboarding"]["start"] ??
                      "Commencer",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                    saveAppTourTermination(1);
                    // if (FirstAuthManager().firstAuth == 0) {
                    //   Future.delayed(Duration(seconds: 1, milliseconds: 0), () {
                    //     showHelloPopup();
                    //   });
                    // }
                  },
                );
              },
            )
          ]),
      //levels visit

      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "levelVisitKey",
          keyTarget: levelsKeyFromPart1,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text: _translationController.translations["pages"]["app_tour"]
                          ["app_tour_level"] ??
                      "Apprends en t’amusant, relève des défis et sois récompensé !",
                  skip: _translationController.translations["pages"]
                          ["create_profile"]["skip"] ??
                      "Passer",
                  next: _translationController.translations["pages"]
                          ["onboarding"]["next"] ??
                      "Suivant",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                    saveAppTourTermination(1);
                  },
                );
              },
            )
          ]),
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "inviteFriendKey",
          keyTarget: inviteFriendKeyFromPart1,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  check: true,
                  secondText: _translationController.translations["pages"]
                          ["app_tour"]["validated_promo"] ??
                      "Promo validée ⇒  U-coins gagnés !",
                  text: _translationController.translations["pages"]["app_tour"]
                          ["app_tour_referral"] ??
                      "Clique ici chaque fois que tu veux partager une promo exclusive.",
                  skip: _translationController.translations["pages"]
                          ["create_profile"]["skip"] ??
                      "Passer",
                  next: _translationController.translations["pages"]
                          ["onboarding"]["next"] ??
                      "Suivant",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                    saveAppTourTermination(1);
                  },
                );
              },
            )
          ]),

      //balance
      TargetFocus(identify: "balanceKey", keyTarget: balanceKey, contents: [
        TargetContent(
          align: ContentAlign.bottom,
          builder: (context, controller) {
            return TutorialDescription(
              check: true,
              secondText: " 1 U-Coin = 1 Euro",
              text: _translationController.translations["pages"]["app_tour"]
                      ["app_tour_balance"] ??
                  "À tout moment, garde un œil sur le nombre de U-coins dans ton portefeuille... Dépense-les comme tu le souhaites ! \n  1 U-Coin = 1 Euro ",
              skip: _translationController.translations["pages"]
                      ["create_profile"]["skip"] ??
                  "Passer",
              next: _translationController.translations["pages"]["onboarding"]
                      ["next"] ??
                  "Suivant",
              onNext: () {
                controller.next();
              },
              onSkip: () {
                controller.skip();
                saveAppTourTermination(1);
              },
            );
          },
        )
      ]),
      //balanceSwitcher
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "balanceSwitcherKey",
          keyTarget: balanceSwitcherKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text: _translationController.translations["pages"]["app_tour"]
                          ["app_tour_balance_switcher"] ??
                      "Glisse ce bouton vers la droite pour voir le nombre de U-Coins actifs ou vers la gauche pour ceux qui sont en attente.",
                  skip: _translationController.translations["pages"]
                          ["create_profile"]["skip"] ??
                      "Passer",
                  next: _translationController.translations["pages"]
                          ["onboarding"]["next"] ??
                      "Suivant",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                    saveAppTourTermination(1);
                  },
                );
              },
            )
          ]),
      //balanceSwitcher
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "profileKey",
          keyTarget: profileKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text: _translationController.translations["pages"]["app_tour"]
                          ["app_tour_profile"] ??
                      "Ici, tu peux compléter ton profil pour une expérience personnalisée ! ",
                  skip: _translationController.translations["pages"]
                          ["create_profile"]["skip"] ??
                      "Passer",
                  next: _translationController.translations["pages"]
                          ["onboarding"]["next"] ??
                      "Suivant",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                    saveAppTourTermination(1);
                  },
                );
              },
            )
          ]),
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "levelVisitKey",
          keyTarget: levelsKeyFromPart1,
          contents: [
            TargetContent(
                align: ContentAlign.bottom,
                builder: (context, controller) {
                  return TutorialDescription(
                      text: _translationController.translations["pages"]
                              ["app_tour"]["app_tour_level_2"] ??
                          "MAINTENANT, clique ici pour rejoindre les missions du niveau 1.Elles te permettront de maîtriser toute l’app tout en gagnant des U-Coins.",
                      next: _translationController.translations["pages"]
                              ["app_tour"]["app_tour_terminated"] ??
                          "Visite terminée !",
                      onNext: () {
                        controller.skip();
                        saveAppTourTermination(1);
                        // if (FirstAuthManager().firstAuth == 0) {
                        //   Future.delayed(Duration(seconds: 1, milliseconds: 0), () {
                        //     showHelloPopup();
                        //   });
                        // }
                      });
                })
          ]),
    ];
  }

  void go() async {
    await ActiveBalanceManager().loadActiveBalance();
  }

  ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    AppTourManager().loadAppTour();
    loadDataAndShowPopup();
    final TranslationController _translationController = Get.find();
    activebalance = ActiveBalanceManager().activeBalance;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    _getNotificationsController.fetchNotificationsCount();
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        drawer: NavigationDrawerWidget(),
        body: Builder(
          builder: (BuildContext context) {
            return Stack(
              children: [
                Column(
                  children: [
                    Expanded(
                      child: Column(
                        children: [
                          Flexible(
                            child: NotificationListener<ScrollNotification>(
                              onNotification: (ScrollNotification scrollInfo) {
                                if (scrollInfo.metrics.axis == Axis.vertical) {
                                  setState(() {
                                    showText = scrollInfo.metrics.pixels > 0;
                                  });
                                }
                                return true;
                              },
                              child: CustomScrollView(
                                controller: _scrollController,
                                slivers: [
                                  SliverAppBar(
                                    expandedHeight: 265.h,
                                    collapsedHeight: 80.h,
                                    titleSpacing: 0,
                                    automaticallyImplyLeading: false,
                                    title: showText ? Part1_mini() : null,
                                    pinned: true,
                                    stretch: true,
                                    flexibleSpace: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.only(
                                          bottomRight: Radius.circular(30.r),
                                          bottomLeft: Radius.circular(30.r),
                                        ),
                                        gradient: const LinearGradient(
                                          colors: [
                                            Color(0xff511DE3),
                                            Color(0xff6124E6),
                                            Color(0xffA845F4),
                                            Color(0xffDEADF9),
                                          ],
                                          begin: Alignment.bottomLeft,
                                          end: Alignment.topRight,
                                        ),
                                      ),
                                      child: FlexibleSpaceBar(
                                          background: Padding(
                                        padding: EdgeInsets.only(
                                            right: 22.w, left: 22.w, top: 40.h),
                                        child: Column(
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                GestureDetector(
                                                  key: profileKey,
                                                  onTap: () {
                                                    setState(() {
                                                      Scaffold.of(context)
                                                          .openDrawer();
                                                    });
                                                  },
                                                  child: BlocConsumer<UserBloc,
                                                      UserState>(
                                                    builder: (context, state) {
                                                      if (state
                                                          is UserSuccState) {
                                                        image = state
                                                                .user
                                                                .profile
                                                                ?.image ??
                                                            "https://cdn.icon-icons.com/icons2/1378/PNG/512/avatardefault_92824.png";

                                                        firstname = state.user
                                                            .profile!.firstName
                                                            .toString();

                                                        NameuserManager()
                                                            .setNameuser(
                                                                ("$firstname ${state.user.profile!.lastName}")
                                                                    .toString());
                                                        ImageManager()
                                                            .setImage(image);
                                                      }
                                                      return Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          31.r)),
                                                          color:
                                                              Color(0xff162034)
                                                                  .withOpacity(
                                                                      0.39),
                                                        ),
                                                        child: Padding(
                                                          padding: EdgeInsets
                                                              .symmetric(
                                                                  horizontal:
                                                                      11.w,
                                                                  vertical:
                                                                      5.h),
                                                          child: Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              image != null
                                                                  ? Container(
                                                                      padding:
                                                                          const EdgeInsets
                                                                              .all(
                                                                              2),
                                                                      decoration:
                                                                          BoxDecoration(
                                                                        color: Colors
                                                                            .white,
                                                                        shape: BoxShape
                                                                            .circle,
                                                                        border:
                                                                            Border.all(
                                                                          color:
                                                                              AppConst.text,
                                                                          width:
                                                                              2,
                                                                        ),
                                                                      ),
                                                                      child:
                                                                          CircleAvatar(
                                                                        radius:
                                                                            15,
                                                                        child:
                                                                            Center(
                                                                          child:
                                                                              CachedNetworkImage(
                                                                            imageUrl:
                                                                                image,
                                                                            imageBuilder: (context, imageProvider) =>
                                                                                Container(
                                                                              decoration: BoxDecoration(
                                                                                shape: BoxShape.circle,
                                                                                image: DecorationImage(
                                                                                  image: imageProvider,
                                                                                  fit: BoxFit.cover,
                                                                                ),
                                                                              ),
                                                                            ),
                                                                            placeholder: (context, url) =>
                                                                                LoadingAnimationWidget.inkDrop(
                                                                              color: Colors.white,
                                                                              size: 10,
                                                                            ),
                                                                            errorWidget: (context, url, error) =>
                                                                                const Icon(Icons.person_2_outlined),
                                                                          ),
                                                                        ),
                                                                      ))
                                                                  : CircleAvatar(
                                                                      radius:
                                                                          20,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      child: Image
                                                                          .asset(
                                                                              'assets/images/avatar_usmile.png'),
                                                                    ),
                                                              SizedBox(
                                                                  width: width *
                                                                      .02),
                                                              Text(
                                                                firstname.isNotEmpty ==
                                                                        true
                                                                    ? '${firstname[0].toUpperCase()}${firstname.substring(1)}'
                                                                    : '',
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        14.sp,
                                                                    color: Colors
                                                                        .white,
                                                                    fontFamily:
                                                                        "Montserrat"),
                                                              ),
                                                              const Icon(
                                                                  Icons
                                                                      .navigate_next_outlined,
                                                                  color: Colors
                                                                      .white),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                    listener: (context, state) {
                                                      GestureDetector(
                                                        onTap: () {
                                                          setState(() {
                                                            Scaffold.of(context)
                                                                .openDrawer();
                                                          });
                                                        },
                                                        child: Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            borderRadius:
                                                                const BorderRadius
                                                                    .all(Radius
                                                                        .circular(
                                                                            40)),
                                                            color: const Color(
                                                                    0xff162034)
                                                                .withOpacity(
                                                                    0.6),
                                                          ),
                                                          child: Row(
                                                            children: [
                                                              SizedBox(
                                                                width:
                                                                    width * .02,
                                                              ),
                                                              image != null
                                                                  ? CircleAvatar(
                                                                      radius:
                                                                          20,
                                                                      child:
                                                                          Center(
                                                                        child: Image
                                                                            .network(
                                                                          image,
                                                                          width:
                                                                              20.0,
                                                                          height:
                                                                              20.0,
                                                                          fit: BoxFit
                                                                              .contain,
                                                                        ),
                                                                      ),
                                                                    )
                                                                  : const CircleAvatar(
                                                                      radius:
                                                                          22,
                                                                      backgroundColor:
                                                                          Colors
                                                                              .transparent,
                                                                      backgroundImage:
                                                                          AssetImage(
                                                                              'assets/images/avatar_usmile.png'),
                                                                    ),
                                                              SizedBox(
                                                                  width: width *
                                                                      .02),
                                                              Text(
                                                                firstname,
                                                                style:
                                                                    const TextStyle(
                                                                        fontSize:
                                                                            16),
                                                              ),
                                                              SizedBox(
                                                                  width: width *
                                                                      .01),
                                                              const Icon(
                                                                  Icons
                                                                      .navigate_next_outlined,
                                                                  color: Colors
                                                                      .white),
                                                              SizedBox(
                                                                  width: width *
                                                                      .02),
                                                            ],
                                                          ),
                                                        ),
                                                      );
                                                    },
                                                  ),
                                                ),
                                                Spacer(),
                                                // Padding(
                                                //   padding: EdgeInsets.only(left: 55.w),
                                                //   child: listicons(),
                                                // ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.pushReplacement(
                                                      context,
                                                      MaterialPageRoute(
                                                          builder: (context) =>
                                                              OnboardingScreen()),
                                                    );
                                                  },
                                                  child: DashboardButton(
                                                    svgPath:
                                                        "assets/images/book.svg",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 7.w,
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    _showTutorialPart1();
                                                    saveAppTourTermination(0);
                                                  },
                                                  child: DashboardButton(
                                                    key: appTourKey,
                                                    svgPath:
                                                        "assets/images/rewind.svg",
                                                  ),
                                                ),
                                                SizedBox(
                                                  width: 7.w,
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).push(
                                                        MaterialPageRoute(
                                                            builder: (context) =>
                                                                NotificationWidget()));
                                                  },
                                                  child: Stack(
                                                    children: [
                                                      Container(
                                                        width: 60.w,
                                                        height: 45.h,
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius.all(
                                                                  Radius
                                                                      .circular(
                                                                          28.r)),
                                                          color: Colors.white
                                                              .withOpacity(
                                                                  0.53),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(12),
                                                          child: SvgPicture.asset(
                                                              "assets/images/notif_icon.svg"),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        top: 0.h,
                                                        child: Obx(() =>
                                                            Visibility(
                                                              visible: _getNotificationsController
                                                                      .notifCount
                                                                      .value
                                                                      .unseenCount >
                                                                  0,
                                                              child: Container(
                                                                height: 15.h,
                                                                width: 15.w,
                                                                decoration:
                                                                    BoxDecoration(
                                                                  shape: BoxShape
                                                                      .circle,
                                                                  color: Colors
                                                                      .orange,
                                                                ),
                                                              ),
                                                            )),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            SizedBox(height: 20.h),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Row(
                                                  key: balanceKey,
                                                  children: [
                                                    Padding(
                                                      padding: EdgeInsets.only(
                                                          bottom: 14.h),
                                                      child: SvgPicture.asset(
                                                          "assets/images/u_white.svg"),
                                                    ),
                                                    SizedBox(width: 6.w),
                                                    BlocConsumer<
                                                        BalenceDashbordBloc,
                                                        DashbordState>(
                                                      builder:
                                                          (context, state) {
                                                        if (state
                                                            is BalenceSuccess) {
                                                          active = state
                                                              .balance![0]
                                                              .activeBalance!
                                                              .toString();

                                                          ActiveBalanceManager()
                                                              .setActiveBalance(
                                                                  active);
                                                          pending = state
                                                              .balance![0]
                                                              .pendingBalance!
                                                              .toString();
                                                        }
                                                        return Text(
                                                          balancestat == true
                                                              ? active
                                                              : pending,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 42.sp),
                                                        );
                                                      },
                                                      listener:
                                                          (context, state) {
                                                        Text(
                                                          balancestat == true
                                                              ? active
                                                              : pending,
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .bold,
                                                              fontSize:
                                                                  height * .05),
                                                        );
                                                      },
                                                    ),
                                                  ],
                                                ),
                                                Transform.scale(
                                                  key: balanceSwitcherKey,
                                                  scale: 0.8,
                                                  child: Obx(() =>
                                                      LiteRollingSwitch(
                                                        textSize: 11.sp,
                                                        value: true,
                                                        width: 132.w,
                                                        textOffColor:
                                                            Color(0xff6024E6),
                                                        textOnColor:
                                                            Color(0xff6024E6),
                                                        textOn: _translationController
                                                                    .translations[
                                                                "pages"][
                                                            "dashboard"]["active"],
                                                        textOff:
                                                            _translationController
                                                                            .translations[
                                                                        "pages"]
                                                                    ["exchange"]
                                                                ["pending"],
                                                        colorOn: Colors.white
                                                            .withOpacity(0.28),
                                                        colorOff: Colors.white
                                                            .withOpacity(0.28),
                                                        animationDuration:
                                                            const Duration(
                                                                milliseconds:
                                                                    300),
                                                        onChanged:
                                                            (bool state) {
                                                          print(
                                                              'turned ${(state) ? 'on' : 'off'}');
                                                        },
                                                        onDoubleTap: () {},
                                                        onSwipe: () {
                                                          setState(() {
                                                            balancestat =
                                                                !balancestat;
                                                          });
                                                        },
                                                        onTap: () {
                                                          setState(() {
                                                            balancestat =
                                                                !balancestat;
                                                          });
                                                        },
                                                      )),
                                                ),
                                              ],
                                            ),
                                            // Align(
                                            //   alignment: Alignment.topLeft,
                                            //   child: Text(
                                            //     "≃ ${resultString} € ",
                                            //     style: TextStyle(color: Color(0xff9EF6DE), fontSize: 17.sp),
                                            //   ),
                                            // ),
                                            SizedBox(height: 10.h),
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                GestureDetector(
                                                  onTap: () {
                                                    //To do design Bottom_Sheet
                                                    Bottom_Sheet(context);
                                                  },
                                                  child: contrectangel(
                                                    context,
                                                    "assets/images/echange_icon.svg",
                                                    Obx(() => Text(
                                                          _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["dashboard"]
                                                              ["exchange"],
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 10.sp),
                                                        )),
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.push(
                                                        context,
                                                        MaterialPageRoute(
                                                            builder: (BuildContext
                                                                    context) =>
                                                                tab_filleul_app_user()));
                                                    // Navigator.of(context).push(
                                                    //   MaterialPageRoute(
                                                    //     builder: (context) => MultiBlocProvider(
                                                    //       providers: [
                                                    //         BlocProvider(
                                                    //           create: (context) => LeadfieulleBloc((DashRepo())),
                                                    //         ),
                                                    //       ],
                                                    //       child: const MesFilleuls(),
                                                    //     ),
                                                    //   ),
                                                    // );
                                                  },
                                                  child: contrectangel(
                                                    context,
                                                    "assets/images/fieulle_icon.svg",
                                                    Obx(() => Text(
                                                          _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["dashboard"]
                                                              ["referrals"],
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 10.sp),
                                                        )),
                                                  ),
                                                ),
                                                GestureDetector(
                                                  onTap: () {
                                                    Navigator.of(context).push(
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            MultiBlocProvider(
                                                          providers: [
                                                            BlocProvider(
                                                              create: (context) =>
                                                                  DashbordBloc(
                                                                      (DashRepo())),
                                                            ),
                                                          ],
                                                          child:
                                                              const Mytransation(),
                                                        ),
                                                      ),
                                                    );
                                                  },
                                                  child: contrectangel(
                                                    context,
                                                    "assets/images/transaction_icon.svg",
                                                    Obx(() => Text(
                                                          _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["dashboard"]
                                                              ["transactions"],
                                                          style: TextStyle(
                                                              color:
                                                                  Colors.white,
                                                              fontSize: 10.sp),
                                                        )),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      )
                                          //  Part1(
                                          //   key: UniqueKey(),
                                          //   inviteFriend:
                                          //       inviteFriendKeyFromPart1,
                                          //   levelsKey: levelsKeyFromPart1,
                                          // ),
                                          ),
                                    ),
                                    backgroundColor: Colors.transparent,
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.h, vertical: 10.h),
                                    sliver:
                                        SliverToBoxAdapter(child: SizedBox()),
                                  ),
                                  SliverPadding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.h),
                                    sliver: SliverToBoxAdapter(
                                        child: LevelVisit(
                                      key: levelsKeyFromPart1,
                                      levelsKey: levelsKeyFromPart1,
                                    )),
                                  ),
                                  // activebalance == "0"
                                  //     ?
                                  // SliverPadding(
                                  //         padding: EdgeInsets.symmetric(
                                  //             horizontal: 10.h),
                                  //         sliver: SliverToBoxAdapter(
                                  //             child: LevelVisit(
                                  //           key: levelsKeyFromPart1,
                                  //           levelsKey: levelsKeyFromPart1,
                                  //         )),
                                  //       )
                                  //     : SliverPadding(
                                  //         padding: EdgeInsets.symmetric(
                                  //             horizontal: 0.h, vertical: 0.h),
                                  //         sliver: SliverToBoxAdapter(
                                  //             child: SizedBox()),
                                  //       ),
                                  // SliverPadding(
                                  //   padding:
                                  //       EdgeInsets.symmetric(horizontal: 10.h),
                                  //   sliver: SliverToBoxAdapter(
                                  //     child: TextButton(
                                  //         onPressed: () {
                                  //           Navigator.of(context).push(
                                  //             MaterialPageRoute(
                                  //               builder: (context) =>
                                  //                   const FirstPage(),
                                  //             ),
                                  //           );
                                  //         },
                                  //         child: Text(
                                  //           "Go to ucoins",
                                  //         )),
                                  //   ),
                                  // ),
                                  SliverPadding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.h),
                                    sliver: SliverToBoxAdapter(
                                      child: InviteParrainage(
                                        key: inviteFriendKeyFromPart1,
                                      ),
                                    ),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.h, vertical: 20.h),
                                    sliver: SliverToBoxAdapter(
                                        child: InviteAppUser()),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.only(top: 0.h),
                                    sliver: SliverToBoxAdapter(
                                        child: CardWidget(
                                      child: Part3(),
                                    )),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.only(top: 20.h),
                                    sliver: SliverToBoxAdapter(
                                        child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 10.w),
                                      child: Container(
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(20.r),
                                            border: Border.all(
                                              width: 1,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? const Color(0xFFE3E3E3)
                                                      .withOpacity(0.2)
                                                  : Colors.transparent,
                                            ),
                                            color:
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFF4E4E4E)
                                                        .withOpacity(0.2)
                                                    : const Color(0xffD1C1FF)
                                                        .withOpacity(0.45),
                                          ),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SizedBox(height: 15.h),
                                              Padding(
                                                padding:
                                                    EdgeInsets.only(left: 18.w),
                                                child: Obx(() => Text(
                                                      _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["referral"][
                                                              'attention_req'] ??
                                                          "nécessite votre attention",
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 15.sp,
                                                          ),
                                                    )),
                                              ),
                                              SizedBox(height: 15.h),
                                              Part2(),
                                              SizedBox(height: 10.h),
                                              Align(
                                                  alignment:
                                                      Alignment.bottomRight,
                                                  child: TextButton(
                                                      onPressed: () {
                                                        Navigator.pushReplacement(
                                                            context,
                                                            MaterialPageRoute(
                                                                builder: (BuildContext
                                                                        context) =>
                                                                    tab_filleul_app_user()));
                                                        // Navigator.of(context)
                                                        //     .push(
                                                        //   MaterialPageRoute(
                                                        //     builder: (context) =>
                                                        //         MultiBlocProvider(
                                                        //       providers: [
                                                        //         BlocProvider(
                                                        //           create: (context) =>
                                                        //               LeadfieulleBloc(
                                                        //                   (DashRepo())),
                                                        //         ),
                                                        //       ],
                                                        //       child:
                                                        //           const MesFilleuls(),
                                                        //     ),
                                                        //   ),
                                                        // );
                                                      },
                                                      child: Padding(
                                                        padding: EdgeInsets
                                                            .symmetric(
                                                                horizontal:
                                                                    20.w),
                                                        child: Obx(() => Text(
                                                              _translationController
                                                                              .translations["pages"]
                                                                          [
                                                                          "referral"]
                                                                      [
                                                                      'see_more'] ??
                                                                  "voir plus",
                                                              style: TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w400,
                                                                  fontFamily:
                                                                      "Montserrat",
                                                                  color: Theme.of(context)
                                                                              .brightness ==
                                                                          Brightness
                                                                              .dark
                                                                      ? Color(
                                                                          0xff9DF6DE)
                                                                      : Color(
                                                                          0xff080F6C)),
                                                            )),
                                                      )))
                                            ],
                                          )),
                                    )),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.h, vertical: 20.h),
                                    sliver: SliverToBoxAdapter(
                                      child: somme >= 100.0
                                          ? SizedBox()
                                          : CompleterProfil(),
                                    ),
                                  ),
                                  SliverPadding(
                                    padding: EdgeInsets.only(top: 20.h),
                                    sliver: SliverToBoxAdapter(
                                        child: SizedBox(
                                      height: 210.h,
                                    )),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.only(
                    top: height * .8,
                  ),
                  child: const MyMenu(
                    img1: 'home_Select.svg',
                    img2: 'quiz.png',
                    img3: 'invit.png',
                    img4: 'u_smile.png',
                    img5: 'ranking.png',
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget contrectangel(BuildContext context, String image, Widget child) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w),
    child: Container(
      height: 90.h,
      width: 100.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21.r),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xffFFFFFF).withOpacity(0),
            Color(0xffFFFFFF).withOpacity(0.3),
          ],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            height: 50.h,
            width: 50.w,
            decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.28), shape: BoxShape.circle),
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: SvgPicture.asset(image),
            ),
          ),
          SizedBox(height: 5.h),
          FittedBox(fit: BoxFit.contain, child: child),
        ],
      ),
    ),
  );
}
