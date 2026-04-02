import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_quiz/repo_quiz.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/quiz/contentlocked.dart';
import 'package:usmile/pages/quiz/mcq/GridViewMcq/MultiplegridMcq.dart';
import 'package:usmile/pages/quiz/mcq/GridViewMcq/MyGridViewMcq.dart';
import 'package:usmile/pages/quiz/mcq/ListViewMcq/MultipleListMcq.dart';
import 'package:usmile/pages/quiz/mcq/ListViewMcq/MyListViewMcq.dart';

class McqWidget extends StatefulWidget {
  final int index;
  final int? McqWidgets;
  final int? quesid;
  final String? mcqName;

  const McqWidget(
      {Key? key,
      required this.index,
      this.McqWidgets,
      this.quesid,
      this.mcqName})
      : super(key: key);

  @override
  State<McqWidget> createState() => _McqWidgetState();
}

class _McqWidgetState extends State<McqWidget> {
  final QuizRepository quizController = Get.put(QuizRepository());
  bool _mounted = false;

  @override
  void initState() {
    super.initState();
    _mounted = true;
    quizController.fetchQuizSlides(widget.McqWidgets!, widget.quesid!);
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Obx(() {
          if (quizController.quizSlides.isEmpty) {
            return Center(
              child: LoadingAnimationWidget.inkDrop(
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : AppConst.text,
                size: 35,
              ),
            );
          } else {
            return FutureBuilder(
              future: Future.delayed(Duration(seconds: 1)),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(top: 400.h),
                        child: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        ),
                      ),
                    ],
                  );
                } else {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    if (_mounted) {
                      setState(() {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => response(
                              context,
                              widget.index,
                              quizController.quizSlides[0].slide!.type!.name!,
                              quizController.quizSlides[0].slide!.dataType ==
                                      null
                                  ? ""
                                  : quizController
                                      .quizSlides[0].slide!.dataType!,
                              quizController.quizSlides[0],
                              widget.McqWidgets,
                              widget.mcqName,
                            ),
                          ),
                        );
                      });
                    }
                  });
                  return Container();
                }
              },
            );
          }
        }),
      ),
    );
  }

  Widget response(
    BuildContext context,
    int index,
    String responseType,
    String? datatype,
    Slides quizSlid,
    int? mcqWidgets,
    String? mcqName,
  ) {
    Widget widget;

    switch (responseType) {
      case "Réponse choix multiples":
        widget = datatype == "text"
            ? MyListViewMultipleMcq(
                index: index,
                predefinedAnswers: quizSlid,
                mcqWidgets: mcqWidgets,
                mcqName: mcqName)
            : MyGridViewMultipleMcq(
                index: index,
                predefinedAnswers: quizSlid,
                mcqWidgets: mcqWidgets,
                mcqName: mcqName);
        break;

      case "Réponse choix unique":
        widget = datatype == "text"
            ? MyListViewMcq(
                index: index,
                predefinedAnswers: quizSlid,
                mcqWidgets: mcqWidgets,
                mcqName: mcqName)
            : MyGridViewMcq(
                index: index,
                predefinedAnswers: quizSlid,
                surveyWidgets: mcqWidgets,
                mcqName: mcqName);
        break;

      default:
        widget = ContentLockedScreen();
        break;
    }
    return widget;
  }
}
