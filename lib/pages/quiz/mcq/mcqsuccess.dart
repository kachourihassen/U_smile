import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/widgets/button_widget.dart';

class Mcqsuccess extends StatefulWidget {
  final int index;
  const Mcqsuccess({super.key, required this.index});

  @override
  State<Mcqsuccess> createState() => _McqsuccessState();
}

class _McqsuccessState extends State<Mcqsuccess> {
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
    var width = MediaQuery.of(context).size.width;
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
              SizedBox(height: 100.h),

              Padding(
                padding: EdgeInsets.only(right: 25.w),
                child: SvgPicture.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/qcm_succ.svg"
                        : "assets/images/survey_succ_light.svg"),
              ),
              // SvgPicture.asset(Theme.of(context).brightness == Brightness.dark
              //     ? "assets/images/stars_dark.svg"
              //     : "assets/images/stars_light.svg"),
              Text(
                _translationController.translations["pages"]["dashboard"]
                        ['good_job_qcm'] ??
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
                        ['good_job_body_qcm'] ??
                    "Tu viens de gagner",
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
                padding: EdgeInsets.only(left: width * .12, right: width * .12),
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
