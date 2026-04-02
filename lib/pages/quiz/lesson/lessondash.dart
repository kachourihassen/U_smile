import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/core/user_language.dart';
// import 'package:get/get.dart';
// import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/levels_model.dart';
import 'package:usmile/pages/quiz/lesson/lesson_html.dart';

class lessondash extends StatefulWidget {
  final int index;
  final Content lesson;
  lessondash({
    super.key,
    required this.lesson,
    required this.index,
  });

  @override
  State<lessondash> createState() => _lessondashState();
}

class _lessondashState extends State<lessondash> {
  // final TranslationController _translationController =
  //   Get.put(TranslationController());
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).brightness == Brightness.dark
            ? Color(0xff162034)
            : Color(0xff9F7FFF),
        body: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 200.h),
              SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/lessons_dark.svg"
                    : "assets/images/lessons_light.svg",
                height: 145.h,
                width: 145.w,
              ),
              SizedBox(height: 50.h),
              Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        left: width * .075, right: width * .075),
                    child: Container(
                      width: width * 1.09,
                      height: height * .35,
                      padding: EdgeInsets.only(
                          left: width * .075, right: width * .075),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(31.r)),
                        color: Color(0xffFFFFFF),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            height: height * .03,
                          ),
                          Text(
                            "${widget.lesson.lesson!.translation!.data!.name![currentLocal].value}",
                            // "${widget.lesson.lesson!.name}",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 26.sp,
                              color: Color(0xff280A82),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: height * .01,
                          ),
                          Text(
                            "${widget.lesson.lesson!.translation!.data!.description![currentLocal].value}",
                            // "${widget.lesson.lesson!.description}",
                            style: TextStyle(
                              fontSize: 14.sp,
                              color: Color(0xffA7A7A7),
                            ),
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(
                            height: height * .12,
                          ),
                        ],
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => LessonWidget(
                            index: widget.index,
                            lessonid: widget.lesson,
                            lessonName: widget.lesson.lesson!.translation!.data!
                                .name![currentLocal].value
                                .toString(),
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.only(top: height * .18),
                      child: Center(
                          child: Image.asset("assets/images/buttonsurvey.png")),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
