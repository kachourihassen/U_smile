import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/parrinage/invite_user_app.dart';
import 'package:usmile/widgets/tokenmanager.dart';

import '../../../core/colors/app_const.dart';
import '../../../internationalization/translation_controller.dart';

class InviteAppUser extends StatefulWidget {
  InviteAppUser({Key? key}) : super(key: key);

  @override
  State<InviteAppUser> createState() => _InviteAppUserState();
}

class _InviteAppUserState extends State<InviteAppUser> {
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
          print("lvl $lvl");
          print("lvl2 $current_level");
        }

        return GestureDetector(
          onTap: () {
            current_level == 1
                ? ""
                : Navigator.of(context).push(
                    MaterialPageRoute(
                        builder: (context) => const Invite_user_app()),
                  );
          },
          child: Stack(
            children: [
              Opacity(
                opacity: current_level == 1 ? 0.5 : 1.0,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.r),
                    image: DecorationImage(
                      image: AssetImage(
                          Theme.of(context).brightness == Brightness.dark
                              ? "assets/images/invite_app_ser_dark.png"
                              : "assets/images/invite_app_ser_light.png"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 13.w, vertical: 15.h),
                    child: Padding(
                      padding: EdgeInsets.only(left: 7),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // lvl <= 1
                          //     ? Align(
                          //         alignment: Alignment.topRight,
                          //         child: SvgPicture.asset(
                          //           "assets/images/lockquest.svg",
                          //           height: 20,
                          //           width: 20,
                          //         ),
                          //       )
                          //     : SizedBox(height: 10.h),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Image.asset(
                                "assets/images/message_dashboard.png",
                                width: 120.w,
                                height: 100.h,
                              ),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Obx(() => Text(
                                          _translationController
                                                      .translations["pages"]
                                                  ["dashboard"]['win_big'] ??
                                              "Invitez et gagnez Grand",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                fontSize: 10.sp,
                                                fontFamily: "Montserrat",
                                              ),
                                        )),
                                    SizedBox(height: 3.h),
                                    Obx(() => RichText(
                                          text: TextSpan(
                                            text: _translationController
                                                            .translations[
                                                        "pages"]["dashboard"]
                                                    ['your_rewards'] ??
                                                'tes récompenses !',
                                            style: TextStyle(
                                              decoration: TextDecoration.none,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                              fontSize: 16.sp,
                                              fontFamily: "Montserrat",
                                            ),
                                            children: <TextSpan>[
                                              TextSpan(
                                                text:
                                                    " ${_translationController.translations["pages"]["dashboard"]['invite_to_win']}",
                                                // 'Invitez votre proche et obtenez',
                                                style: TextStyle(
                                                    decoration:
                                                        TextDecoration.none,
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? Color(0xff9DF6DE)
                                                        : Color(0xff7F52FF),
                                                    fontSize: 17.sp,
                                                    fontFamily: "Montserrat",
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ],
                                          ),
                                        )),
                                    SizedBox(height: 6.h),
                                  ],
                                ),
                              ),
                              SizedBox(width: 10.w),
                              GestureDetector(
                                  onTap: () {
                                    current_level == 1
                                        ? ""
                                        : Navigator.of(context).push(
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    const Invite_user_app()),
                                          );
                                  },
                                  child: SvgPicture.asset(
                                      Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? "assets/images/arrow_go.svg"
                                          : "assets/images/arrow_go_dark.svg"))
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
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
