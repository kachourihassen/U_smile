import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/quiz/mcq/mcq.dart';
import 'package:usmile/pages/quiz/mcq/mcqfailed.dart';
import 'package:usmile/pages/quiz/mcq/mcqsuccess.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/widgets/button_widget.dart';

class MyListViewMultipleMcq extends StatefulWidget {
  final int index;
  final Slides predefinedAnswers;
  final int? mcqWidgets;
  final String? mcqName;
  MyListViewMultipleMcq(
      {Key? key,
      required this.index,
      required this.predefinedAnswers,
      required this.mcqWidgets,
      this.mcqName})
      : super(key: key);

  @override
  _MyListViewMultipleMcqState createState() => _MyListViewMultipleMcqState();
}

class _MyListViewMultipleMcqState extends State<MyListViewMultipleMcq> {
  late int currentLocal = 1;

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();

    _loadCurrentLocal();
  }

  final TranslationController _translationController = Get.find();
  Set<int> selectedCardIndices = Set();
  Set<int> selectedCardIndicesdata = Set();
  @override
  Widget build(BuildContext context) {
    return new WillPopScope(
      onWillPop: () async => false,
      child: Material(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: 25.h),
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 15.w, vertical: 5.h),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: GestureDetector(
                      onTap: () {
                        setState(() {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => Quetes(
                                      index1: widget.index,
                                    )),
                          );
                        });
                      },
                      child: SvgPicture.asset(
                        Theme.of(context).brightness == Brightness.dark
                            ? "assets/images/backbtn_dark.svg"
                            : "assets/images/backbtn.svg",
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 45.h),
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white.withOpacity(0.08)
                          : Colors.grey.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20.r),
                      border: Border.all(
                        width: 2,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white.withOpacity(0.48)
                            : const Color(0xFF7F52FF).withOpacity(0.48),
                      )),
                  child: Center(
                      child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 10.h),
                    child: Text(
                      widget.mcqName.toString(),
                      style: TextStyle(
                        fontSize: 19.sp,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : const Color(0xFF0E0867),
                      ),
                    ),
                  )),
                ),
                SizedBox(height: 50.h),
                Text(
                  "${widget.predefinedAnswers.slide!.translation!.data!.name![currentLocal].value}",
                  style: TextStyle(
                    fontSize: 19.sp,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : const Color(0xFF0E0867),
                  ),
                  textAlign: TextAlign.center,
                ),
                SizedBox(height: 20.h),
                ListView.builder(
                  padding: EdgeInsets.zero,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  itemCount:
                      widget.predefinedAnswers.slide!.predefinedAnswers!.length,
                  itemBuilder: (BuildContext context, int index) {
                    return GestureDetector(
                      onTap: () {
                        setState(() {
                          if (selectedCardIndices.contains(index)) {
                            selectedCardIndices.remove(index);
                            selectedCardIndicesdata.remove(widget
                                .predefinedAnswers
                                .slide!
                                .predefinedAnswers![index]
                                .id);
                          } else {
                            selectedCardIndices.add(index);
                            selectedCardIndicesdata.add(widget.predefinedAnswers
                                .slide!.predefinedAnswers![index].id!);
                          }
                        });
                      },
                      child: Card(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Color(0xff26324E).withOpacity(0.64)
                              : Color(0xffDBD4F0).withOpacity(0.17),
                          // elevation: 2.0,
                          shape: RoundedRectangleBorder(
                            side: BorderSide(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xff7F52FF)
                                  : Color(0xff7F52FF),
                              // selectedCardIndices.contains(index)
                              //     ? Colors.green
                              //     : Colors.grey,
                              width: 3.0,
                            ),
                            borderRadius: BorderRadius.circular(20.r),
                          ),
                          child: Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 18.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Text(
                                    "${widget.predefinedAnswers.slide!.predefinedAnswers![index].translation!.data!.name![currentLocal].value}",
                                    style: TextStyle(
                                      fontSize: 19.sp,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.white
                                          : const Color(0xFF0E0867),
                                    ),
                                    overflow: TextOverflow
                                        .visible, // Set to visible to allow text to wrap
                                  ),
                                ),
                                if (selectedCardIndices.contains(index))
                                  Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.white
                                          : Color(0xFF7F52FF),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(4.0),
                                      child: Icon(
                                        Icons.check,
                                        size: 15,
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Color(0xff511CE3)
                                            : Colors.white,
                                      ),
                                    ),
                                  )
                                else
                                  Container(),
                              ],
                            ),
                          )),
                    );
                  },
                ),
                SizedBox(height: 60.h),
                Button_swipe(
                    title: _translationController.translations["pages"]
                        ["exchange"]['next_step'],
                    action: () {
                      if (selectedCardIndicesdata.isEmpty) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                                failureMessage:
                                    _translationController.translations["pages"]
                                            ["referral"]['select_product'] ??
                                        "selectionner au moins une carte"
                                //!!TODO

                                // "Veuillez séléctionner au moins un partenaire",
                                );
                          },
                        );
                      } else {
                        print("object ${widget.predefinedAnswers.slide!.id!}");
                        ApiRepositoryQuiz()
                            .createSlideResponseList(
                                slideId: widget.predefinedAnswers.slide!.id!,
                                responses: selectedCardIndicesdata.toList(),
                                action: 'next')
                            .then((value) {
                          if (value.length == 10 || value.length == 8) {
                            value.length == 10
                                ? Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Mcqsuccess(index: widget.index),
                                    ),
                                  )
                                : Navigator.pushReplacement(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          Mcqfailed(index: widget.index),
                                    ),
                                  );
                          } else {
                            Map<String, dynamic> data = json.decode(value);
                            var isid = data["id"];
                            print("id is here ${data}");
                            Map<String, dynamic> survey = data["survey"];

                            int surveyId = survey["id"];
                            print("id is here ${surveyId}");
                            Navigator.pushReplacement(
                              context,
                              isid.runtimeType == int
                                  ? MaterialPageRoute(
                                      builder: (context) => McqWidget(
                                          index: widget.index,
                                          McqWidgets: widget.mcqWidgets,
                                          quesid: surveyId,
                                          mcqName: widget.mcqName),
                                    )
                                  : MaterialPageRoute(
                                      builder: (context) =>
                                          Mcqsuccess(index: widget.index),
                                    ),
                            );
                          }
                        });
                      }
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
