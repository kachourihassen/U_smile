// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Profile/Create_profile/widgets/custom_progress_bar.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import 'package:usmile/pages/quiz/levels/levels.dart';

class quete_header extends StatefulWidget {
  String imagedata;
  LevelsController levelsController;
  quete_header(this.imagedata, this.levelsController, {Key? key})
      : super(key: key);

  @override
  State<quete_header> createState() => _quete_headerState();
}

String namedata = "";
late double scores = 0.0;
late int indexs = 0;
final TranslationController _translationController = Get.find();

class _quete_headerState extends State<quete_header> {
  @override
  void initState() {
    super.initState();
    loadUserData();
  }

  void loadUserData() async {
    await ActiveBalanceManager().loadActiveBalance();
    await NameuserManager().loadNameuser();
    namedata = NameuserManager().nameuser;
    await ImageManager().loadImage();
  }

  @override
  Widget build(BuildContext context) {
    namedata = NameuserManager().nameuser;
    var width = MediaQuery.of(context).size.width;
    indexs = widget.levelsController.levels.length;
    double totalQuests = widget
        .levelsController.levels[0].levels![indexs - 1].quests!.length
        .toDouble();
    scores = (widget.levelsController.levels[0].levels![indexs - 1].quests!
                .where((quest) => quest.userQuest?.finishedAt != null)
                .length
                .toDouble() /
            totalQuests) *
        100;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 17.w),
              child: Container(
                height: 103.h,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(50.r),
                  child: Image.network(
                    widget.imagedata,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
            ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(top: 60.h),
                height: 193.h,
                child: ListTile(
                  title: Padding(
                      padding: const EdgeInsets.only(bottom: 2),
                      child: Text(
                        namedata.isNotEmpty
                            ? namedata[0].toUpperCase() + namedata.substring(1)
                            : namedata,
                        style: TextStyle(
                          fontFamily: "Montserrat",
                          fontSize: 27,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppConst.text,
                        ),
                      )),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Column(
                        children: [
                          Text(
                            _translationController.translations["pages"]
                                ["dashboard"]['level'],
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 12.sp,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xff9F7CFF)
                                  : Color(0xffE204C8),
                            ),
                          ),
                          Text(
                            "${widget.levelsController.levels[0].currentUserLevel!.id}",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: [
                          Text(
                            "U-COIN",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.bold,
                              fontSize: 12.sp,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xff9F7CFF)
                                  : Color(0xffE204C8),
                            ),
                          ),
                          Text(
                            "${ActiveBalanceManager().activeBalance}",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  isThreeLine: true,
                ),
              ),
            ),
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: Text(
            "${"${_translationController.translations["pages"]["dashboard"]['level']}  ${widget.levelsController.levels[0].currentUserLevel!.id}"} ${"-> "}${"${_translationController.translations["pages"]["dashboard"]['level']} ${widget.levelsController.levels[0].currentUserLevel!.id != null ? widget.levelsController.levels[0].currentUserLevel!.id! + 1 : 'Unknown'}"}",
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 14,
              color: Theme.of(context).brightness == Brightness.dark
                  ? Colors.white
                  : AppConst.text,
            ),
          ),
        ),
        SizedBox(
          height: 10.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 17.w),
          child: CustomProgressBarLevel(
            initialValue: 100,
            currentValue: scores,
            width: width,
            height: 11,
            backgroundColor: Colors.white,
            progressColor: AppConst.text,
            borderRadius: 15,
            borderColor: Colors.white,
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => LevelsPage()),
            );
          },
          child: Row(
            children: [
              SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/backbtn_dark.svg"
                    : "assets/images/backbtn.svg",
                height: 20.h,
                width: 20.w,
              ),
              SizedBox(width: 8.w),
              Text(
                _translationController.translations["pages"]["dashboard"]
                        ["back"] ??
                    "Back",
                style: TextStyle(
                  fontFamily: "Montserrat",
                  fontSize: 14.sp,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
