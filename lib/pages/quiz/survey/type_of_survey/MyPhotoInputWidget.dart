// ignore_for_file: unnecessary_type_check

import 'dart:convert';
import 'dart:io';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:usmile/bloc/bloc_quiz/repo_response_quiz.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/slides.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/pages/quiz/survey/survey.dart';
import 'package:usmile/pages/quiz/survey/surveysuccess.dart';
import 'package:image/image.dart' as img;
import 'package:usmile/pages/quiz/survey/surveysuccessqualification.dart';
import 'dart:typed_data';

import 'package:usmile/widgets/button_widget.dart';

class MyPhotoInputWidget extends StatefulWidget {
  final int index;
  final Slides predefinedAnswers;
  final int? surveyWidgets;
  final String? surveyName;
  const MyPhotoInputWidget(
      {super.key,
      required this.index,
      required this.predefinedAnswers,
      required this.surveyWidgets,
      this.surveyName});
  @override
  _MyPhotoInputWidgetState createState() => _MyPhotoInputWidgetState();
}

class _MyPhotoInputWidgetState extends State<MyPhotoInputWidget> {
  final TranslationController _translationController = Get.find();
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

  XFile? _selectedImage;
  String imageBase64 = "";
  _pickImage1() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: IntrinsicHeight(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.camera_alt_outlined),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _translationController.translations["pages"]
                                  ["create_profile"]["open_camera"],
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.camera);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.file_copy),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["open_gallery"],
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.gallery);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  // _pickImage1() {
  //   showDialog(
  //     context: context,
  //     builder: (BuildContext context) {
  //       return AlertDialog(
  //         title: const Text("Select Image Source"),
  //         actions: [
  //           ElevatedButton(
  //             onPressed: () async {
  //               Navigator.of(context).pop();
  //               await _pickImage(ImageSource.gallery);
  //             },
  //             child: const Text("Gallery"),
  //           ),
  //           ElevatedButton(
  //             onPressed: () async {
  //               Navigator.of(context).pop();
  //               await _pickImage(ImageSource.camera);
  //             },
  //             child: const Text("Camera"),
  //           ),
  //         ],
  //       );
  //     },
  //   );
  // }

  Uint8List resizeImage(Uint8List bytes,
      {int maxWidth = 800, int maxHeight = 800}) {
    img.Image? imageNullable = img.decodeImage(bytes);

    if (imageNullable != null) {
      if (imageNullable.width > maxWidth || imageNullable.height > maxHeight) {
        imageNullable =
            img.copyResize(imageNullable, width: maxWidth, height: maxHeight);
      }

      return Uint8List.fromList(img.encodeJpg(imageNullable));
    } else {
      print('Error: Failed to decode the image.');
      return Uint8List(0);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();

      final resizedBytes = resizeImage(bytes, maxWidth: 100, maxHeight: 100);

      setState(() {
        imageBase64 = base64Encode(Uint8List.fromList(resizedBytes));

        //apiService.uploadImage(token, 'data:image/jpeg;base64,$imageBase64');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return new WillPopScope(
      onWillPop: () async => false,
      child: Material(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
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
                    padding:
                        EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
                    child: Text(
                      widget.surveyName.toString(),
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
                SizedBox(height: 50.h),
                if (_selectedImage != null)
                  Image.file(
                    File(_selectedImage!.path),
                    height: 150,
                    width: 150,
                  ),
                Center(
                  child: DottedBorder(
                    borderType: BorderType.RRect,
                    radius: Radius.circular(20.r),
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFFE0D5FF)
                        : Color(0xff0E0867),
                    child: GestureDetector(
                      onTap: () {
                        _pickImage1();
                      },
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              Theme.of(context).brightness == Brightness.light
                                  ? "assets/images/upload.svg"
                                  : "assets/images/upload_dark.svg",
                              height: 35.h,
                              width: 35.w,
                            ),
                            SizedBox(height: 30.h),
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: _translationController
                                                .translations["pages"]
                                            ["dashboard"]['upload'] ??
                                        'Télécharger',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                  TextSpan(
                                      text:
                                          " ${_translationController.translations["pages"]["dashboard"]['or']} "),
                                  TextSpan(
                                    text: _translationController
                                                .translations["pages"]
                                            ["dashboard"]['take_photo'] ??
                                        'prendre une photo',
                                    style: TextStyle(
                                      decoration: TextDecoration.underline,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        height: 179.h,
                        width: 270.w,
                        decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF0E0867).withOpacity(0.27)
                              : AppConst.inactiveInd.withOpacity(0.62),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 60.h),
                Button_swipe(
                    title: _translationController.translations["pages"]
                        ["exchange"]['next_step'],
                    action: () {
                      ApiRepositoryQuiz()
                          .createSlideResponse(
                              slideId: widget.predefinedAnswers.slide!.id!,
                              responses: "data:image/png;base64," + imageBase64,
                              action: 'next')
                          .then((value) {
                        var value1 = value.replaceAll('"', '');

                        if (value1 == "finished") {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  surveysuccess(index: widget.index),
                            ),
                          );
                        } else {
                          if (json.decode(value) is Map<String, dynamic>) {
                            Map<String, dynamic> data = json.decode(value);
                            var isid = data["id"];
                            print("id is here ${value}");
                            Map<String, dynamic> survey = data["survey"];

                            int surveyId = survey["id"];
                            print("id is here ${surveyId}");
                            Navigator.pushReplacement(
                              context,
                              isid.runtimeType == int
                                  ? MaterialPageRoute(
                                      builder: (context) => SurveyWidget(
                                          index: widget.index,
                                          SurveyWidgets: widget.surveyWidgets,
                                          quesid: surveyId,
                                          surveyName: widget.surveyName),
                                    )
                                  : MaterialPageRoute(
                                      builder: (context) =>
                                          surveysuccess(index: widget.index),
                                    ),
                            );
                          } else {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    surveysuccessQualification(
                                        index: widget.index,
                                        qualification: value1),
                              ),
                            );
                          }
                        }
                      });
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
