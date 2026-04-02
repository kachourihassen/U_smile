// // ignore_for_file: must_be_immutable

// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:usmile/bloc/bloc_user/repo_user.dart';
// import 'package:usmile/core/colors/app_const.dart';
// import 'package:usmile/pages/parrinage/parrinage_ios.dart';
// import '../../internationalization/translation_controller.dart';
// import 'package:usmile/models/user_model.dart';

// class InviteParrainage extends StatelessWidget {
//   InviteParrainage({
//     super.key,
//   });

//   UserService userService = UserService();

//   Future<int> level() async {
//     var value = await userService.getUserDetailsall();
//     var data = User.fromJson(value);
//     return data.profile!.level!;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final TranslationController _translationController = Get.find();
//     int lvl;
//     level() async {
//       lvl = await this.level();
//       print("leveeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeel ${lvl}");
//       return lvl;
//     }

//     return Container(
//       decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(30.r),
//           color: Theme.of(context).brightness == Brightness.dark
//               ? Color(0xff0D006F).withOpacity(0.28)
//               : Color(0xff511DE3).withOpacity(0.12),
//           border: Border.all(
//               color: Theme.of(context).brightness == Brightness.dark
//                   ? Colors.transparent
//                   : Color(0xffA62FFF).withOpacity(0.20),
//               width: 1)
//           // image: DecorationImage(
//           //   image: AssetImage(Theme.of(context).brightness == Brightness.dark
//           //       ? "assets/images/transaction_bg_dark.png"
//           //       : "assets/images/transaction_bg_white.png"),
//           //   fit: BoxFit.cover,
//           // ),
//           ),
//       child: Padding(
//         padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 15.h),
//         child: Padding(
//           padding: EdgeInsets.only(left: 7),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//                        lvl
//                                                               ? Align(
//                                                                   alignment:
//                                                                       Alignment
//                                                                           .topRight,
//                                                                   child:
//                                                                       SvgPicture
//                                                                           .asset(
//                                                                     "assets/images/lockquest.svg",
//                                                                     height:
//                                                                         12.5,
//                                                                     width: 12.5,
//                                                                   ),
//                                                                 )
//                                                               : SizedBox(
//                                                                   height: 10.h,
//                                                                 ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Obx(() => Text(
//                             _translationController.translations["pages"]
//                                     ["dashboard"]['start_adventure'] ??
//                                 "Envoie une offre et gagne des",
//                             style: Theme.of(context)
//                                 .textTheme
//                                 .bodyLarge
//                                 ?.copyWith(
//                                     fontSize: 13.sp, fontFamily: "Montserrat"),
//                           )),
//                       SizedBox(height: 3.h),
//                       Obx(() => RichText(
//                             text: TextSpan(
//                               text: 'U-Coins ',
//                               style: TextStyle(
//                                   decoration: TextDecoration.none,
//                                   color: Theme.of(context).brightness ==
//                                           Brightness.dark
//                                       ? Color(0xff9DF6DE)
//                                       : Color(0xff7F52FF),
//                                   fontSize: 22.sp,
//                                   fontFamily: "Montserrat"),
//                               children: <TextSpan>[
//                                 TextSpan(
//                                   text: _translationController
//                                               .translations["pages"]
//                                           ["dashboard"]['adventure_body'] ??
//                                       " facilement",
//                                   style: TextStyle(
//                                       decoration: TextDecoration.none,
//                                       color: Theme.of(context).brightness ==
//                                               Brightness.dark
//                                           ? Colors.white
//                                           : AppConst.text,
//                                       fontSize: 13.sp,
//                                       fontFamily: "Montserrat"),
//                                 ),
//                                 TextSpan(
//                                   text: " !",
//                                   style: TextStyle(
//                                       decoration: TextDecoration.none,
//                                       color: Theme.of(context).brightness ==
//                                               Brightness.dark
//                                           ? Color(0xff9DF6DE)
//                                           : Color(0xff7F52FF),
//                                       fontSize: 22.sp,
//                                       fontFamily: "Montserrat"),
//                                 )
//                               ],
//                             ),
//                           )),
//                       SizedBox(height: 6.h),
//                       GestureDetector(
//                           onTap: () {
//                             Navigator.of(context).push(
//                               MaterialPageRoute(
//                                   builder: (context) => const Parrinage_ios()),
//                             );
//                           },
//                           child: Container(
//                             decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(7.r),
//                                 gradient: LinearGradient(
//                                     colors: Theme.of(context).brightness ==
//                                             Brightness.dark
//                                         ? [
//                                             Colors.white.withOpacity(0.01),
//                                             Colors.white.withOpacity(0.08),
//                                           ]
//                                         : [
//                                             Colors.white.withOpacity(0.01),
//                                             Color(0xff7F52FF).withOpacity(0.37),
//                                           ],
//                                     begin: Alignment.topCenter,
//                                     end: Alignment.bottomCenter)),
//                             child: Padding(
//                               padding: EdgeInsets.symmetric(
//                                   horizontal: 12.w, vertical: 8.h),
//                               child: Obx(() => Text(
//                                     _translationController.translations["pages"]
//                                             ["dashboard"]['share_offer'] ??
//                                         "Je partage une offre maintenant",
//                                     style: TextStyle(
//                                         fontSize: 11.sp,
//                                         fontWeight: FontWeight.w400,
//                                         fontFamily: "Montserrat",
//                                         color: Theme.of(context).brightness ==
//                                                 Brightness.dark
//                                             ? Color(0xff9DF6DE)
//                                             : Color(0xff7F52FF)),
//                                   )),
//                             ),
//                           )),
//                     ],
//                   ),
//                   SvgPicture.asset("assets/images/coins_dashboard.svg")
//                 ],
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import '../../internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';

class InviteParrainage extends StatefulWidget {
  final GlobalKey? invitekey;

  InviteParrainage({
    Key? key,
    this.invitekey,
  }) : super(key: key);

  @override
  State<InviteParrainage> createState() => _InviteParrainageState();
}

class _InviteParrainageState extends State<InviteParrainage> {
  final UserService userService = UserService();
  // @override
  // void initState() async {
  //   super.initState();
  //   var value = await userService.getUserDetailsall();
  //   print("value[level  id]${value["level"]["id"]}");
  //   CurrentLevelManager().set_Current_Level(value["level"]["id"]);
  //   await CurrentLevelManager().load_Current_Level();
  //   print("value[level  id]${CurrentLevelManager().current_level}");
  // }

  Future<int> level() async {
    await CurrentLevelManager().load_Current_Level();
    var value = await userService.getUserDetailsall();
    var data = User.fromJson(value);
    return data.profile!.level!;
  }

  @override
  Widget build(BuildContext context) {
    int current_level = CurrentLevelManager().current_level;
    final TranslationController _translationController = Get.find();
    int lvl = 0;
    return FutureBuilder<int>(
      future: level(),
      builder: (BuildContext context, AsyncSnapshot<int> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          lvl = snapshot.data ?? 0;
          print("lvl2 $current_level");
        }

        return GestureDetector(
          onTap: () {
            print("leveeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeel ${lvl == 1}");
            current_level == 1
                ? ""
                : Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const Parrinage_ios(),
                    ),
                  );
          },
          child: Stack(
            children: [
              Opacity(
                opacity: current_level == 1 ? 0.5 : 1.0,
                child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.r),
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xff0D006F).withOpacity(0.28)
                          : Color(0xff511DE3).withOpacity(0.12),
                      border: Border.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.transparent
                            : Color(0xffA62FFF).withOpacity(0.20),
                        width: 1,
                      ),
                    ),
                    child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 13.w, vertical: 15.h),
                        child: Padding(
                          padding: EdgeInsets.only(left: 7),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Obx(() => Text(
                                              _translationController
                                                              .translations[
                                                          "pages"]["dashboard"]
                                                      ['start_adventure'] ??
                                                  "Envoie une offre et gagne des",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 13.sp,
                                                    fontFamily: "Montserrat",
                                                  ),
                                            )),
                                        SizedBox(height: 3.h),
                                        Obx(() => RichText(
                                              text: TextSpan(
                                                text: _translationController
                                                                .translations[
                                                            "pages"]["dashboard"]
                                                        ['help_adventure'] ??
                                                    "Aide",
                                                style: TextStyle(
                                                  decoration:
                                                      TextDecoration.none,
                                                  color: Theme.of(context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? Color(0xff9DF6DE)
                                                      : Color(0xff7F52FF),
                                                  fontSize: 22.sp,
                                                  fontFamily: "Montserrat",
                                                ),
                                                children: <TextSpan>[
                                                  TextSpan(
                                                    text:
                                                        " ${_translationController.translations["pages"]["dashboard"]['adventure_body']}",
                                                    style: TextStyle(
                                                      decoration:
                                                          TextDecoration.none,
                                                      color: Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? Colors.white
                                                          : AppConst.text,
                                                      fontSize: 13.sp,
                                                      fontFamily: "Montserrat",
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: " !",
                                                    style: TextStyle(
                                                      decoration:
                                                          TextDecoration.none,
                                                      color: Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? Color(0xff9DF6DE)
                                                          : Color(0xff7F52FF),
                                                      fontSize: 22.sp,
                                                      fontFamily: "Montserrat",
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )),
                                        SizedBox(height: 6.h),
                                        GestureDetector(
                                          onTap: () {
                                            current_level == 1
                                                ? ""
                                                : Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (context) =>
                                                          const Parrinage_ios(),
                                                    ),
                                                  );
                                          },
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(7.r),
                                              gradient: LinearGradient(
                                                colors: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? [
                                                        Colors.white
                                                            .withOpacity(0.01),
                                                        Colors.white
                                                            .withOpacity(0.08),
                                                      ]
                                                    : [
                                                        Colors.white
                                                            .withOpacity(0.01),
                                                        Color(0xff7F52FF)
                                                            .withOpacity(0.37),
                                                      ],
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                              ),
                                            ),
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12.w,
                                                  vertical: 8.h),
                                              child: Obx(() => Text(
                                                    _translationController
                                                                        .translations[
                                                                    "pages"]
                                                                ["dashboard"]
                                                            ['share_offer'] ??
                                                        "Je partage une offre maintenant",
                                                    style: TextStyle(
                                                      fontSize: 11.sp,
                                                      fontWeight:
                                                          FontWeight.w400,
                                                      fontFamily: "Montserrat",
                                                      color: Theme.of(context)
                                                                  .brightness ==
                                                              Brightness.dark
                                                          ? Color(0xff9DF6DE)
                                                          : Color(0xff7F52FF),
                                                    ),
                                                  )),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  SvgPicture.asset(
                                      "assets/images/coins_dashboard.svg"),
                                ],
                              ),
                            ],
                          ),
                        ))),
              ),
              current_level == 1
                  ? Padding(
                      padding: EdgeInsets.only(top: 50.h),
                      child: Center(
                        child: SvgPicture.asset(
                          Theme.of(context).brightness == Brightness.dark
                              ? "assets/images/lockquest.svg"
                              : "assets/images/lockquest.svg",
                          height: 50.5,
                          width: 50.5,
                        ),
                      ),
                    )
                  : SizedBox.shrink(),
            ],
          ),
        );
      },
    );
  }
}
