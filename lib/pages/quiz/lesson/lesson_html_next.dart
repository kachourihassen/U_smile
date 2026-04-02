// ignore_for_file: unnecessary_null_comparison

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_widget_from_html/flutter_widget_from_html.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_quiz/repo_lesson.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:usmile/widgets/button_widget.dart';

class LessonNextWidget extends StatefulWidget {
  final int index;
  final int lessonid;
  final String lessonName;
  LessonNextWidget(
      {Key? key,
      required this.lessonid,
      required this.index,
      required this.lessonName})
      : super(key: key);

  @override
  State<LessonNextWidget> createState() => _LessonNextWidgetState();
}

class _LessonNextWidgetState extends State<LessonNextWidget> {
  late Map<String, dynamic> data;
  bool isLoading = true;
  final TranslationController _translationController =
      Get.put(TranslationController());
  late int currentLocal = 1;

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    //print("object fetchQuizLesson Data ${widget.lessonid == "finished"}");
    _loadCurrentLocal();
    QuizLessonRepository()
        .LessonResponse(
      course_id: widget.lessonid,
    )
        .then((value) {
      if (mounted)
        setState(() {
          data = json.decode(value);
          print("Next Lesson :  $data");
          isLoading = false;
        });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: Center(
          child: LoadingAnimationWidget.inkDrop(
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : AppConst.text,
            size: 35,
          ),
        ),
      );
    } else {
      return _buildLessonWidget();
    }
  }

  Widget _buildLessonWidget() {
    String gradiantStartWhite = data["gradiant_start_white"].toString();
    gradiantStartWhite = gradiantStartWhite.replaceFirst("#", "0xFF");
    int gradiant_start_white = int.parse(gradiantStartWhite);

    String gradiantEndWhite = data["gradiant_end_white"].toString();
    gradiantEndWhite = gradiantEndWhite.replaceFirst("#", "0xFF");
    int gradiant_end_white = int.parse(gradiantEndWhite);

    String gradiantStartBlack = data["gradiant_start_black"].toString();
    gradiantStartBlack = gradiantStartBlack.replaceFirst("#", "0xFF");
    int gradiant_start_black = int.parse(gradiantStartBlack);

    String gradiantEndBlack = data["gradiant_end_black"].toString();
    gradiantEndBlack = gradiantEndBlack.replaceFirst("#", "0xFF");
    int gradiant_end_black = int.parse(gradiantEndBlack);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: (gradiant_start_black != null && gradiant_end_black != null)
              ? [
                  Color(gradiant_start_black),
                  Color(gradiant_end_black),
                ]
              : (gradiant_start_white != null && gradiant_end_white != null)
                  ? [
                      Color(gradiant_start_white),
                      Color(gradiant_end_white),
                    ]
                  : [Colors.blue],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          title: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              widget.lessonName,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 16.sp,
                  ),
            ),
          ),
          centerTitle: true,
          elevation: 0,
          leading: GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Quetes(
                      index1: widget.index,
                    ),
                  ),
                );
              });
            },
            child: Padding(
              padding: EdgeInsets.only(left: 7.w),
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/backbtn_dark.svg"
                    : "assets/images/backbtn.svg",
              ),
            ),
          ),
        ),
        body: SingleChildScrollView(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // data["gradiant_start_white"]
                //   data["gradiant_end_white"]
                //   data["gradiant_start_black"]
                //   data["gradiant_end_black"]
                Padding(
                  padding: const EdgeInsets.all(28.0),
                  child: HtmlWidget(
                    data["translation"]["data"]["body"][currentLocal]["value"],
                    textStyle: TextStyle(
                      fontSize: 18,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : Colors.black,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: MediaQuery.of(context).size.width * .12,
                    vertical: MediaQuery.of(context).size.height * .02,
                  ),
                  child: Button_swipe(
                    action: () {
                      QuizLessonRepository()
                          .LessonResponse(
                        course_id: data["id"],
                      )
                          .then((value) {
                        if (value.length == 10) {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  surveysuccess(index: widget.index),
                            ),
                          );
                        } else {
                          Map<String, dynamic> newData = json.decode(value);
                          var isId = newData["id"];

                          Navigator.pushReplacement(
                            context,
                            isId.runtimeType == int
                                ? MaterialPageRoute(
                                    builder: (context) => LessonNextWidget(
                                      lessonName: widget.lessonName,
                                      index: widget.index,
                                      lessonid: data["id"],
                                    ),
                                  )
                                : MaterialPageRoute(
                                    builder: (context) =>
                                        surveysuccess(index: widget.index),
                                  ),
                          );
                        }
                      });
                    },
                    title: _translationController.translations["pages"]
                        ["exchange"]['next_step'],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}


//   @override
//   Widget build(BuildContext context) {
//     return new WillPopScope(
//       onWillPop: () async => false,
//       child: Container(
//         child: Scaffold(
//           backgroundColor: Theme.of(context).colorScheme.background,
//           appBar: AppBar(
//             title: FittedBox(
//               fit: BoxFit.scaleDown,
//               child: Text(
//                 widget.lessonName,
//                 style: Theme.of(context).textTheme.bodyLarge?.copyWith(
//                       fontSize: 16.sp,
//                     ),
//               ),
//             ),
//             centerTitle: true,
//             elevation: 0,
//             backgroundColor:
//                 Theme.of(context).colorScheme.background.withOpacity(1),
//             leading: GestureDetector(
//               onTap: () {
//                 setState(() {
//                   Navigator.pushReplacement(
//                     context,
//                     MaterialPageRoute(
//                       builder: (context) => Quetes(
//                         index1: widget.index,
//                       ),
//                     ),
//                   );
//                 });
//               },
//               child: Padding(
//                 padding: EdgeInsets.only(left: 7.w),
//                 child: SvgPicture.asset(
//                   Theme.of(context).brightness == Brightness.dark
//                       ? "assets/images/backbtn_dark.svg"
//                       : "assets/images/backbtn.svg",
//                 ),
//               ),
//             ),
//           ),
//           body: isLoading
//               ? Scaffold(
//                   backgroundColor: Theme.of(context).colorScheme.background,
//                   body: Center(
//                     child: LoadingAnimationWidget.inkDrop(
//                       color: Theme.of(context).brightness == Brightness.dark
//                           ? Colors.white
//                           : AppConst.text,
//                       size: 35,
//                     ),
//                   ))
//               : SingleChildScrollView(
//                   child: Center(
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Column(
//                           children: [
//                             // Text(data["gradiant_start_white"]),
//                             // Text(data["gradiant_end_white"]),
//                             // Text(data["gradiant_start_black"]),
//                             // Text(data["gradiant_end_black"]),
//                             Padding(
//                               padding: const EdgeInsets.all(28.0),
//                               child: HtmlWidget(
//                                 data["translation"]["data"]["body"]
//                                     [currentLocal]["value"],
//                                 textStyle: TextStyle(
//                                   fontSize: 18,
//                                   color: Theme.of(context).brightness ==
//                                           Brightness.dark
//                                       ? Colors.white
//                                       : Colors.black,
//                                 ),
//                               ),
//                             ),
//                             Padding(
//                               padding: EdgeInsets.symmetric(
//                                 horizontal:
//                                     MediaQuery.of(context).size.width * .12,
//                                 vertical:
//                                     MediaQuery.of(context).size.height * .02,
//                               ),
//                               child: Button_swipe(
//                                 action: () {
//                                   QuizLessonRepository()
//                                       .LessonResponse(
//                                     course_id: data["id"],
//                                   )
//                                       .then((value) {
//                                     if (value.length == 10) {
//                                       Navigator.pushReplacement(
//                                         context,
//                                         MaterialPageRoute(
//                                           builder: (context) => surveysuccess(
//                                               index: widget.index),
//                                         ),
//                                       );
//                                     } else {
//                                       Map<String, dynamic> newData =
//                                           json.decode(value);
//                                       var isId = newData["id"];

//                                       Navigator.pushReplacement(
//                                         context,
//                                         isId.runtimeType == int
//                                             ? MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     LessonNextWidget(
//                                                   lessonName: widget.lessonName,
//                                                   index: widget.index,
//                                                   lessonid: data["id"],
//                                                 ),
//                                               )
//                                             : MaterialPageRoute(
//                                                 builder: (context) =>
//                                                     surveysuccess(
//                                                         index: widget.index),
//                                               ),
//                                       );
//                                     }
//                                   });
//                                 },
//                                 title:
//                                     _translationController.translations["pages"]
//                                         ["exchange"]['next_step'],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }
// }
