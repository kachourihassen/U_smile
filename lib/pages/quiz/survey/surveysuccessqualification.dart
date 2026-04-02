import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/widgets/button_widget.dart';

class surveysuccessQualification extends StatefulWidget {
  final int index;
  final String? qualification;
  const surveysuccessQualification(
      {super.key, required this.index, this.qualification});

  @override
  State<surveysuccessQualification> createState() =>
      _surveysuccessQualificationState();
}

class _surveysuccessQualificationState
    extends State<surveysuccessQualification> {
  bool _mounted = false;
  @override
  void initState() {
    super.initState();
    _mounted = true;
  }

  @override
  void dispose() {
    _mounted = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    final TranslationController _translationController = Get.find();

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
              // Padding(
              //   padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 40.h),
              //   child: Align(
              //     alignment: Alignment.topLeft,
              //     child: GestureDetector(
              //       onTap: () {
              //         setState(() {
              //           Navigator.pushReplacement(
              //             context,
              //             MaterialPageRoute(
              //                 builder: (context) => Quetes(
              //                       index1: widget.index,
              //                     )),
              //           );
              //         });
              //       },
              //       child: SvgPicture.asset(
              //         Theme.of(context).brightness == Brightness.dark
              //             ? "assets/images/backbtn_dark.svg"
              //             : "assets/images/backbtn.svg",
              //       ),
              //     ),
              //   ),
              // ),
              SizedBox(height: 100.h),

              SvgPicture.asset(Theme.of(context).brightness == Brightness.dark
                  ? "assets/images/survey_succ_dark.svg"
                  : "assets/images/survey_succ_light.svg"),
              // SvgPicture.asset(Theme.of(context).brightness == Brightness.dark
              //     ? "assets/images/stars_dark.svg"
              //     : "assets/images/stars_light.svg"),
              SizedBox(height: 75.h),
              Text(
                _translationController.translations["pages"]["dashboard"]
                        ['good_job'] ??
                    "Good job",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: "Montserrat",
                  fontSize: 28.sp,
                  color: Color(0xffffffff),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 20.h,
              ),
              Text(
                _translationController.translations["pages"]["dashboard"]
                        ['good_job_body'] ??
                    "Tu viens de gagner",
                style: TextStyle(
                  fontSize: 20.sp,
                  color: Color(0xffFFFFFF),
                ),
                textAlign: TextAlign.center,
              ),
              Text(
                "${widget.qualification ?? ""}",
                style: TextStyle(
                  fontSize: 20.sp,
                  color: Color(0xffFFFFFF),
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(
                height: 50.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Button_swipe(
                  action: () {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_mounted) {
                        setState(() {
                          _playAudioAndNavigate(context, widget.index);
                        });
                      }
                    });
                  },
                  title: _translationController.translations["pages"]
                      ["referral"]['back_home'],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

void _playAudioAndNavigate(BuildContext context, int index) async {
  AudioPlayer audioPlayer = AudioPlayer();
  await audioPlayer.play(AssetSource('money.mp3'));
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => Quetes(
        index1: index,
      ),
    ),
  );
}
