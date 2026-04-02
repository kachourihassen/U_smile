// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/pages/parrinage/invite_user_app.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';
import 'package:usmile/pages/quiz/lesson/lesson_html.dart';
import 'package:usmile/pages/quiz/mcq/mcqdash.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quete_header.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/surveydash.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class quete_part extends StatefulWidget {
  LevelsController levelsController;
  List<QuestElement> questshort;
  int index1;
  quete_part(this.levelsController, this.questshort, this.index1, {Key? key})
      : super(key: key);

  @override
  State<quete_part> createState() => _quete_partState();
}

final TranslationController _translationController = Get.find();
int sommeparrainage = 0;
String namedata = "";
String imagedata = "";
String image_name = "noempty.png";
late double score = 0.0;
late int indexs = 0;
late double scores = 0.0;
late int currentLocal = 1;

class _quete_partState extends State<quete_part> {
  @override
  void initState() {
    super.initState();
    currentLocal = 1;
    sommeparrainage = 0;
    _loadCurrentLocal();
  }

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  void loadUserData() async {
    await Get.put(LevelsController());
    await ActiveBalanceManager().loadActiveBalance();
    await NameuserManager().loadNameuser();
    namedata = NameuserManager().nameuser;
    await ImageManager().loadImage();
    imagedata = ImageManager().image;
  }

  @override
  Widget build(BuildContext context) {
    imagedata = ImageManager().image;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        quete_header(imagedata, widget.levelsController),
        Expanded(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 17.w, vertical: 15.h),
            child: ListView.separated(
              separatorBuilder: (context, indexquest) => SizedBox(
                height: 10.h,
              ),
              physics: BouncingScrollPhysics(),
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              itemCount: widget.questshort.length + 1,
              itemBuilder: (BuildContext context, int indexquest) {
                if (indexquest < widget.questshort.length) {
                  return widget.levelsController.levels[0]
                              .levels![widget.index1].id !=
                          0
                      ? Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10.r),
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? const Color(0xFF0D006F).withOpacity(0.28)
                                    : const Color(0xFFD1C1FF).withOpacity(0.45),
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 20.w,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          child: Padding(
                                            padding: EdgeInsets.only(
                                              top: 10.h,
                                            ),
                                            child: Text(
                                                widget
                                                    .questshort[indexquest]
                                                    .translation!
                                                    .data!
                                                    .name![currentLocal]
                                                    .value
                                                    .toString(),
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                        fontSize: 17.sp,
                                                        fontWeight:
                                                            FontWeight.bold)),
                                          ),
                                        ),
                                        widget.questshort[indexquest]
                                                        .userQuest !=
                                                    null &&
                                                widget
                                                        .questshort[indexquest]
                                                        .userQuest!
                                                        .finishedAt !=
                                                    null &&
                                                widget.questshort[indexquest]
                                                        .userQuest!.rewarded ==
                                                    1
                                            ? Visibility(
                                                visible: widget
                                                        .questshort[indexquest]
                                                        .reward !=
                                                    null,
                                                child: Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: Image.asset(
                                                    "assets/images/empty.png",
                                                    width: 33.w,
                                                    height: 38.h,
                                                  ),
                                                ),
                                              )
                                            : checkContents(
                                                    widget
                                                        .questshort[indexquest]
                                                        .contents!,
                                                    widget
                                                        .levelsController
                                                        .levels[0]
                                                        .userLeadsCount!,
                                                    widget
                                                        .levelsController
                                                        .levels[0]
                                                        .appUsersCount!)
                                                ? GestureDetector(
                                                    onTap: () {
                                                      ApiRepositoryQuiz()
                                                          .rewardmyquest(
                                                        id: widget
                                                                .questshort[
                                                                    indexquest]
                                                                .userQuest!
                                                                .id ??
                                                            0,
                                                      )
                                                          .then(
                                                        (value) {
                                                          setState(() {
                                                            image_name =
                                                                "empty.png";
                                                          });
                                                        },
                                                      );
                                                    },
                                                    child: Visibility(
                                                      visible: widget
                                                              .questshort[
                                                                  indexquest]
                                                              .reward !=
                                                          null,
                                                      child: Padding(
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        child: Image.asset(
                                                          "assets/images/${image_name}",
                                                          width: 33.w,
                                                          height: 38.h,
                                                        ),
                                                      ),
                                                    ),
                                                  )
                                                : SizedBox()
                                      ],
                                    ),
                                  ),
                                  SizedBox(height: 10.h),
                                  Visibility(
                                    visible:
                                        widget.questshort[indexquest].reward !=
                                            null,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 20.w),
                                      child: Row(
                                        children: [
                                          Text(
                                              "${widget.questshort[indexquest].reward}",
                                              style: TextStyle(
                                                  color: Theme.of(context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? const Color(0xFF6DDEF2)
                                                      : const Color(0xFF302ACB),
                                                  fontSize: 11.sp,
                                                  fontWeight: FontWeight.bold)),
                                          SizedBox(width: 5.w),
                                          Image.asset(
                                            "assets/images/u_c.png",
                                            height: 12.h,
                                            width: 12.w,
                                          ),
                                          SizedBox(width: 5.w),
                                          Text(
                                            _translationController.translations[
                                                        "pages"]["dashboard"]
                                                    ['quest_reward'] ??
                                                "à la fin de la quête",
                                            style: TextStyle(
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFF6DDEF2)
                                                    : const Color(0xFF302ACB),
                                                fontSize: 11.sp,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 15.w, vertical: 15.h),
                                    child: GridView.builder(
                                        gridDelegate:
                                            SliverGridDelegateWithFixedCrossAxisCount(
                                          crossAxisCount: 3,
                                          crossAxisSpacing: 15.0,
                                          mainAxisSpacing: 8,
                                        ),
                                        physics: BouncingScrollPhysics(),
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        itemCount: widget.questshort[indexquest]
                                            .contents!.length,
                                        itemBuilder: (context, index) {
                                          if (widget.questshort[indexquest]
                                                  .contents![index].type ==
                                              "lead") {
                                            print(int.tryParse(widget
                                                    .questshort[indexquest]
                                                    .contents![index]
                                                    .requiredLeadsCount
                                                    .toString()) ??
                                                0);
                                            sommeparrainage = sommeparrainage +
                                                (int.tryParse(widget
                                                        .questshort[indexquest]
                                                        .contents![index]
                                                        .value
                                                        .toString()) ??
                                                    0);
                                            print(
                                                "le nombre de parrainages est ${sommeparrainage}");
                                          }

                                          return Column(
                                            children: [
                                              Expanded(
                                                child: GestureDetector(
                                                  onTap: () {
                                                    widget
                                                                    .questshort[
                                                                        indexquest]
                                                                    .contents![
                                                                        index]
                                                                    .userHasAccess ==
                                                                true ||
                                                            widget
                                                                    .questshort[
                                                                        indexquest]
                                                                    .contents![
                                                                        index]
                                                                    .type ==
                                                                "app_user" ||
                                                            widget
                                                                    .questshort[
                                                                        indexquest]
                                                                    .contents![
                                                                        index]
                                                                    .type ==
                                                                "lead"
                                                        ? handleGesture(
                                                            context,
                                                            indexquest,
                                                            index,
                                                            widget
                                                                .levelsController,
                                                            widget.index1,
                                                            widget.questshort)
                                                        : "";
                                                  },
                                                  child: Opacity(
                                                    opacity: widget
                                                                .questshort[
                                                                    indexquest]
                                                                .contents![
                                                                    index]
                                                                .userHasAccess ==
                                                            false
                                                        ? 0.5
                                                        : 1.0,
                                                    child: Stack(children: [
                                                      Container(
                                                        width: 200.w,
                                                        decoration:
                                                            BoxDecoration(
                                                          border: Theme.of(
                                                                          context)
                                                                      .brightness ==
                                                                  Brightness
                                                                      .dark
                                                              ? Border.all(
                                                                  color: Color(
                                                                          0xFFF3DEFF)
                                                                      .withOpacity(
                                                                          0.46),
                                                                  width: 2.0)
                                                              : null,
                                                          gradient:
                                                              LinearGradient(
                                                            colors: Theme.of(
                                                                            context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? [
                                                                    Color(0xff0E0867)
                                                                        .withOpacity(
                                                                            0.17),
                                                                    Color(0xffC51EF7)
                                                                        .withOpacity(
                                                                            0.2)
                                                                  ]
                                                                : [
                                                                    Color(
                                                                        0xff9E7DFF),
                                                                    Color(
                                                                        0xff8055FA)
                                                                  ],
                                                            begin: Alignment
                                                                .topCenter,
                                                            end: Alignment
                                                                .bottomCenter,
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.all(
                                                            Radius.circular(
                                                                22.r),
                                                          ),
                                                        ),
                                                        child: Padding(
                                                          padding:
                                                              const EdgeInsets
                                                                  .all(8.0),
                                                          child: Column(
                                                            children: [
                                                              Container(
                                                                decoration: BoxDecoration(
                                                                    shape: BoxShape
                                                                        .circle,
                                                                    color: Colors
                                                                        .transparent,
                                                                    border: Border.all(
                                                                        width:
                                                                            0.5,
                                                                        color: Colors
                                                                            .white)),
                                                                child: Padding(
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .all(
                                                                          10),
                                                                  child:
                                                                      SvgPicture
                                                                          .asset(
                                                                    height:
                                                                        30.h,
                                                                    width: 30.w,
                                                                    getAssetPath(
                                                                        context,
                                                                        widget.questshort[indexquest].contents![index].type ??
                                                                            "",
                                                                        Theme.of(context)
                                                                            .brightness,
                                                                        widget
                                                                            .questshort[indexquest]
                                                                            .contents![index]),
                                                                  ),
                                                                ),
                                                              ),
                                                              // SvgPicture.asset(
                                                              //   "${widget.questshort[indexquest].contents![index].type == "survey" ? Theme.of(context).brightness == Brightness.dark ? "assets/images/questionnaire_dark.svg" : "assets/images/questio_light.svg" : widget.questshort[indexquest].contents![index].type == "lead" ? Theme.of(context).brightness == Brightness.dark ? "assets/images/parra_quete_dark.svg" : "assets/images/parra_quete_light.svg" : Theme.of(context).brightness == Brightness.dark ? "assets/images/lesson_dark.svg" : "assets/images/lesson_light.svg"}",
                                                              // ),

                                                              SizedBox(
                                                                height: 8.h,
                                                              ),
                                                              Flexible(
                                                                child: RichText(
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                  text:
                                                                      TextSpan(
                                                                    text: getTextContent(
                                                                            indexquest,
                                                                            index,
                                                                            currentLocal,
                                                                            widget.questshort)
                                                                        .toUpperCase(),
                                                                    style:
                                                                        TextStyle(
                                                                      fontSize:
                                                                          8.sp,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold,
                                                                      color: Colors
                                                                          .white,
                                                                    ),
                                                                    children: [
                                                                      // if (widget
                                                                      //         .questshort[indexquest]
                                                                      //         .contents![index]
                                                                      //         .type ==
                                                                      //     "lead")
                                                                      //   TextSpan(
                                                                      //     text:
                                                                      //         " ${widget.questshort[indexquest].contents![index].requiredLeadsCount}",
                                                                      //     style:
                                                                      //         TextStyle(
                                                                      //       color:
                                                                      //           Colors.red,
                                                                      //     ),
                                                                      //   ),
                                                                      // if (widget
                                                                      //         .questshort[indexquest]
                                                                      //         .contents![index]
                                                                      //         .type ==
                                                                      //     "app_user")
                                                                      //   TextSpan(
                                                                      //     text:
                                                                      //         " ${widget.questshort[indexquest].contents![index].requiredAppUsersCount}",
                                                                      //     style:
                                                                      //         TextStyle(
                                                                      //       color:
                                                                      //           Colors.blue,
                                                                      //     ),
                                                                      //   ),
                                                                    ],
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        top: 10.h,
                                                        right: 7.w,
                                                        child: Visibility(
                                                          visible: (widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .userQuestContent !=
                                                                      null &&
                                                                  widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .userQuestContent!
                                                                          .finishedAt !=
                                                                      null) ||
                                                              widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .type ==
                                                                      "lead" &&
                                                                  (widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .requiredLeadsCount! <=
                                                                      widget
                                                                          .levelsController
                                                                          .levels[
                                                                              0]
                                                                          .userLeadsCount!) ||
                                                              widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .type ==
                                                                      "app_user" &&
                                                                  (widget
                                                                          .questshort[
                                                                              indexquest]
                                                                          .contents![
                                                                              index]
                                                                          .requiredAppUsersCount! <=
                                                                      widget
                                                                          .levelsController
                                                                          .levels[
                                                                              0]
                                                                          .appUsersCount!),
                                                          child:
                                                              SvgPicture.asset(
                                                            Theme.of(context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? "assets/images/quete_complet.svg"
                                                                : "assets/images/quete_complet.svg",
                                                            height: 14.5,
                                                            width: 14.5,
                                                          ),
                                                        ),
                                                      ),
                                                      Positioned(
                                                        top: 10.h,
                                                        right: 7.w,
                                                        child: Visibility(
                                                          visible: widget
                                                                  .questshort[
                                                                      indexquest]
                                                                  .contents![
                                                                      index]
                                                                  .userHasAccess ==
                                                              false,
                                                          child:
                                                              SvgPicture.asset(
                                                            Theme.of(context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? "assets/images/lockquest.svg"
                                                                : "assets/images/lockquest.svg",
                                                            height: 16.5,
                                                            width: 16.5,
                                                          ),
                                                        ),
                                                      ),
                                                    ]),
                                                  ),
                                                ),
                                              )
                                            ],
                                          );
                                        }),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        )
                      : SizedBox();
                } else {
                  return SizedBox();
                  // return GestureDetector(
                  //   onTap: () {
                  //     Navigator.of(context).push(
                  //       MaterialPageRoute(
                  //           builder: (context) => const Parrinage_ios()),
                  //     );
                  //   },
                  //   child: Container(
                  //     decoration: BoxDecoration(
                  //       borderRadius: BorderRadius.circular(20.r),
                  //       gradient: LinearGradient(
                  //         colors:
                  //             Theme.of(context).brightness == Brightness.dark
                  //                 ? [
                  //                     Color(0xff0E0867).withOpacity(0.17),
                  //                     Color(0xff0E0867).withOpacity(0.17),
                  //                   ]
                  //                 : [Color(0xff9E7DFF), Color(0xff8055FA)],
                  //         begin: Alignment.topCenter,
                  //         end: Alignment.bottomCenter,
                  //       ),
                  //     ),
                  //     child: Padding(
                  //       padding: EdgeInsets.symmetric(
                  //           horizontal: 13.w, vertical: 16.h),
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceAround,
                  //         children: [
                  //           Expanded(
                  //             child: Column(
                  //               crossAxisAlignment: CrossAxisAlignment.start,
                  //               children: [
                  //                 Text(
                  //                   _translationController.translations["pages"]
                  //                               ["dashboard"]['referring_count']
                  //                           .contains('{{value}}')
                  //                       ? _translationController
                  //                           .translations["pages"]["dashboard"]
                  //                               ['referring_count']
                  //                           .replaceAll('{{value}}',
                  //                               sommeparrainage.toString())
                  //                       : _translationController
                  //                                       .translations["pages"]
                  //                                   ["dashboard"]
                  //                               ['referring_count'] ??
                  //                           "Vous devez parrainer $sommeparrainage personnes",
                  //                   style: TextStyle(
                  //                     color: Colors.white,
                  //                     fontWeight: FontWeight.bold,
                  //                     fontSize: 12.sp,
                  //                   ),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 10.h,
                  //                 ),
                  //                 Text(
                  //                   _translationController.translations["pages"]
                  //                               ["dashboard"]
                  //                               ['referring_count_body']
                  //                           .contains('{{value}}')
                  //                       ? _translationController
                  //                           .translations["pages"]["dashboard"]
                  //                               ['referring_count_body']
                  //                           .replaceAll('{{value}}',
                  //                               sommeparrainage.toString())
                  //                       : _translationController
                  //                                       .translations["pages"]
                  //                                   ["dashboard"]
                  //                               ['referring_count_body'] ??
                  //                           "Afin de completer toutes les quêtes de ce niveau vous devez parrainer $sommeparrainage personnes au total.",
                  //                   style: TextStyle(
                  //                     color: Colors.white,
                  //                     fontSize: 12.sp,
                  //                   ),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //           SizedBox(width: 30.w),
                  //           SvgPicture.asset(
                  //             "assets/images/parr_10per.svg",
                  //             height: 66.h,
                  //             width: 66.w,
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  // );
                }
              },
            ),
          ),
        ),
      ],
    );
  }
}

String getAssetPath(
  BuildContext context,
  String type,
  Brightness brightness,
  Content content,
) {
  if (type == "survey") {
    if (content.survey!.type == "regular") {
      return brightness == Brightness.dark
          ? "assets/images/questionnaire_dark.svg"
          : "assets/images/questio_light.svg";
    } else if (content.survey!.type == "mcq") {
      return brightness == Brightness.dark
          ? "assets/images/qcm_dark.svg"
          : "assets/images/qcm_light.svg";
    } else {
      return brightness == Brightness.dark
          ? "assets/images/qualification_dark.svg"
          : "assets/images/qualification_light.svg";
    }
  } else if (type == "lead") {
    return brightness == Brightness.dark
        ? "assets/images/parra_quete_dark.svg"
        : "assets/images/parra_quete_light.svg";
  } else if (type == "app_user") {
    return brightness == Brightness.dark
        ? "assets/images/app_user_dark.svg"
        : "assets/images/app_user_light.svg";
  } else {
    return brightness == Brightness.dark
        ? "assets/images/lesson_dark.svg"
        : "assets/images/lesson_light.svg";
  }
}

void handleGesture(
    BuildContext context,
    int indexquest,
    int index,
    LevelsController levelsController,
    int index1,
    List<QuestElement> questshort) {
  final shortid = questshort[indexquest].contents![index].surveyId;
  final questContentId = questshort[indexquest].contents![index].id;

  if (questshort[indexquest].contents![index].type == "lesson") {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => LessonWidget(
          index: index1,
          lessonid: questshort[indexquest].contents![index],
          lessonName: questshort[indexquest]
              .contents![index]
              .lesson!
              .translation!
              .data!
              .name![currentLocal]
              .value
              .toString(),
        ),
      ),
    );
    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(
    //     builder: (context) => lessondash(
    //       index: index1,
    //       lesson: questshort[indexquest].contents![index],
    //     ),
    //   ),
    // );
  }

  if ((questshort[indexquest].contents![index].userQuestContent != null &&
          questshort[indexquest]
                  .contents![index]
                  .userQuestContent!
                  .finishedAt !=
              null) ||
      questshort[indexquest].contents![index].type == "lead" &&
          (questshort[indexquest].contents![index].requiredLeadsCount! <=
              levelsController.levels[0].userLeadsCount!)) {
    return;
  }
  if ((questshort[indexquest].contents![index].userQuestContent != null &&
          questshort[indexquest]
                  .contents![index]
                  .userQuestContent!
                  .finishedAt !=
              null) ||
      questshort[indexquest].contents![index].type == "app_user" &&
          (questshort[indexquest].contents![index].requiredAppUsersCount! <=
              levelsController.levels[0].appUsersCount!)) {
    return;
  }
  if (questshort[indexquest].contents![index].type == "survey") {
    if (questshort[indexquest].contents![index].survey!.type == "regular") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => surveydash(
            index: index1,
            survey: shortid!,
            quesid: questContentId,
          ),
        ),
      );
    }
    if (questshort[indexquest].contents![index].survey!.type == "mcq") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => Mcqdash(
            index: index1,
            mcq: shortid!,
            quesid: questContentId,
          ),
        ),
      );
    }
    if (questshort[indexquest].contents![index].survey!.type ==
        "qualification") {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => surveydash(
            index: index1,
            survey: shortid!,
            quesid: questContentId,
          ),
        ),
      );
    }
  }

  if (questshort[indexquest].contents![index].type == "lead") {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Parrinage_ios(),
      ),
    );
  }
  if (questshort[indexquest].contents![index].type == "app_user") {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const Invite_user_app(),
      ),
    );
  }
}

String getTextContent(int indexquest, int index, int currentLocal,
    List<QuestElement> questshort) {
  String contentText = questshort[indexquest]
      .contents![index]
      .translation!
      .data!
      .name![currentLocal]
      .value!
      .toUpperCase();

  return contentText;
}
