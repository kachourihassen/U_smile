import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';
import 'package:usmile/pages/quiz/lesson/lessondash.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/surveydash.dart';

class level_surprise extends StatefulWidget {
  final LevelsController levelsController;
  final List<QuestElement> questshort;
  final int index1;
  level_surprise(this.levelsController, this.questshort, this.index1,
      {super.key});

  @override
  State<level_surprise> createState() => _level_surpriseState();
}

class _level_surpriseState extends State<level_surprise> {
  String image_name = "noempty.png";
  late int currentLocal = 1;
  int sommeparrainage = 0;
  final TranslationController _translationController = Get.find();
  @override
  void initState() {
    super.initState();
    currentLocal = 1;
    _loadCurrentLocal();
  }

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  void loadUserData() async {
    await Get.put(LevelsController());
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10.r),
            color: Theme.of(context).brightness == Brightness.dark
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Padding(
                        padding: EdgeInsets.only(
                          top: 10.h,
                        ),
                        child: Text(
                            widget.questshort[0].translation!.data!
                                .name![currentLocal].value
                                .toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                    fontSize: 17.sp,
                                    fontWeight: FontWeight.bold)),
                      ),
                    ),
                    widget.questshort[0].userQuest != null &&
                            widget.questshort[0].userQuest!.finishedAt !=
                                null &&
                            widget.questshort[0].userQuest!.rewarded == 1
                        ? Visibility(
                            visible: widget.questshort[0].reward != null,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Image.asset(
                                "assets/images/empty.png",
                                width: 33.w,
                                height: 38.h,
                              ),
                            ),
                          )
                        : checkContents(
                                widget.questshort[0].contents!,
                                widget
                                    .levelsController.levels[0].userLeadsCount!,
                                widget
                                    .levelsController.levels[0].appUsersCount!)
                            ? GestureDetector(
                                onTap: () {
                                  ApiRepositoryQuiz()
                                      .rewardmyquest(
                                    id: widget.questshort[0].userQuest!.id ?? 0,
                                  )
                                      .then(
                                    (value) {
                                      setState(() {
                                        image_name = "empty.png";
                                      });
                                    },
                                  );
                                },
                                child: Visibility(
                                  visible: widget.questshort[0].reward != null,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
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
                visible: widget.questshort[0].reward != null,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Row(
                    children: [
                      Text("${widget.questshort[0].reward}",
                          style: TextStyle(
                              color: Theme.of(context).brightness ==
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
                        _translationController.translations["pages"]
                                ["dashboard"]['quest_reward'] ??
                            "à la fin de la quête",
                        style: TextStyle(
                            color:
                                Theme.of(context).brightness == Brightness.dark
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
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 25.h),
                child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 15.0,
                      mainAxisSpacing: 8,
                    ),
                    physics: BouncingScrollPhysics(),
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: widget.questshort[0].contents!.length,
                    itemBuilder: (context, index) {
                      sommeparrainage = (sommeparrainage) +
                          (int.tryParse(widget.questshort[0].contents![index]
                                  .requiredLeadsCount
                                  .toString()) ??
                              0);

                      return Column(
                        children: [
                          Expanded(
                            child: GestureDetector(
                              onTap: () {
                                final shortid = widget
                                    .questshort[0].contents![index].surveyId;
                                final quest_content_id =
                                    widget.questshort[0].contents![index].id;
                                if (widget
                                        .questshort[0].contents![index].type ==
                                    "lesson") {
                                  Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                        builder: (context) => lessondash(
                                              index: widget.index1,
                                              lesson: widget.questshort[0]
                                                  .contents![index],
                                            )),
                                  );
                                }
                                (widget.questshort[0].contents![index]
                                                    .userQuestContent !=
                                                null &&
                                            widget
                                                    .questshort[0]
                                                    .contents![index]
                                                    .userQuestContent!
                                                    .finishedAt !=
                                                null) ||
                                        widget.questshort[0].contents![index]
                                                    .type ==
                                                "lead" &&
                                            (widget
                                                    .questshort[0]
                                                    .contents![index]
                                                    .requiredLeadsCount! <=
                                                widget.levelsController
                                                    .levels[0].userLeadsCount!)
                                    ? ""
                                    : widget.questshort[0].contents![index]
                                                .type ==
                                            "survey"
                                        ? Navigator.pushReplacement(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    surveydash(
                                                        index: widget.index1,
                                                        survey: shortid!,
                                                        quesid:
                                                            quest_content_id)),
                                          )
                                        : widget.questshort[0].contents![index]
                                                    .type ==
                                                "lead"
                                            ? Navigator.pushReplacement(
                                                context,
                                                MaterialPageRoute(
                                                    builder: (context) =>
                                                        const Parrinage_ios()),
                                              )
                                            : null;
                              },
                              child: Container(
                                width: 200.w,
                                decoration: BoxDecoration(
                                  border: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Border.all(
                                          color: Color(0xFFF3DEFF)
                                              .withOpacity(0.46),
                                          width: 2.0)
                                      : null,
                                  gradient: LinearGradient(
                                    colors: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? [
                                            Color(0xff0E0867).withOpacity(0.17),
                                            Color(0xffC51EF7).withOpacity(0.2)
                                          ]
                                        : [
                                            Color(0xff9E7DFF),
                                            Color(0xff8055FA)
                                          ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(22.r),
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      (widget.questshort[0].contents![index]
                                                          .userQuestContent !=
                                                      null &&
                                                  widget
                                                          .questshort[0]
                                                          .contents![index]
                                                          .userQuestContent!
                                                          .finishedAt !=
                                                      null) ||
                                              widget
                                                          .questshort[0]
                                                          .contents![index]
                                                          .type ==
                                                      "lead" &&
                                                  (widget
                                                          .questshort[0]
                                                          .contents![index]
                                                          .requiredLeadsCount! <=
                                                      widget
                                                          .levelsController
                                                          .levels[0]
                                                          .userLeadsCount!)

                                          // widget.questshort[0].contents![index].type == "lesson"

                                          ? Align(
                                              alignment: Alignment.topRight,
                                              child: SvgPicture.asset(
                                                  "assets/images/quete_complet.svg"),
                                            )
                                          : SizedBox(
                                              height: 10.h,
                                            ),
                                      SvgPicture.asset(
                                        "${widget.questshort[0].contents![index].type == "survey" ? Theme.of(context).brightness == Brightness.dark ? "assets/images/questionnaire_dark.svg" : "assets/images/questio_light.svg" : widget.questshort[0].contents![index].type == "lead" ? Theme.of(context).brightness == Brightness.dark ? "assets/images/parra_quete_dark.svg" : "assets/images/parra_quete_light.svg" : Theme.of(context).brightness == Brightness.dark ? "assets/images/lesson_dark.svg" : "assets/images/lesson_light.svg"}",
                                      ),
                                      SizedBox(
                                        height: 10.h,
                                      ),
                                      Flexible(
                                        child: Text(
                                          textAlign: TextAlign.center,
                                          "${widget.questshort[0].contents![index].type == "survey" ? widget.questshort[0].contents![index].translation!.data!.name![currentLocal].value : widget.questshort[0].contents![index].type == "lead" ? widget.questshort[0].contents![index].translation!.data!.name![currentLocal].value : widget.questshort[0].contents![index].translation!.data!.name![currentLocal].value}"
                                              .toUpperCase(),
                                          style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 8.sp,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
