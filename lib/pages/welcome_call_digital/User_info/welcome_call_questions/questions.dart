// // ignore_for_file: unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/welcome_call/welcome_call_question.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/welcome_call_questions_Model.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/welcome_call_questions/SelectableCardList.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/welcome_call_questions/TextWithNumberInput.dart';
import 'package:usmile/pages/welcome_call_digital/liste_services.dart';
import 'package:usmile/widgets/button_widget.dart';

class questions_wc extends StatefulWidget {
  final dynamic result;
  final String typecontract;
  final String codeverif;
  questions_wc(this.typecontract, this.result, this.codeverif, {Key? key})
      : super(key: key);
  @override
  State<questions_wc> createState() => _questions_wcState();
}

class _questions_wcState extends State<questions_wc> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  TextEditingController _numberController = TextEditingController();
  TextEditingController _stringController = TextEditingController();
  late Set<int> selectedIndices;
  late WelcomeCallQuestionsModel _questions;
  List<Map<String, dynamic>> userAnswers = [];
  final QuestionDataApiService _apiService = QuestionDataApiService();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _questions = WelcomeCallQuestionsModel();
    _fetchQuestionsData();
    _numberController = TextEditingController();
    _stringController = TextEditingController();
  }

  @override
  void dispose() {
    _numberController.dispose();
    _stringController.dispose();
    super.dispose();
  }

  Future<void> _fetchQuestionsData() async {
    try {
      WelcomeCallQuestionsModel questions =
          await _apiService.fetchClientData("proximus");
      setState(() {
        _questions = questions;
      });
    } catch (e) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return FailureDialog(
            failureMessage: e.toString(),
          );
        },
      );
    }
  }

  void handleSelectableCardListAnswer(int questionId, String selectedIndices) {
    setState(() {
      userAnswers.add({
        "welcome_call_question_id": questionId,
        "answer": [int.parse(selectedIndices)],
      });
    });
  }

  void handleTextWithNumberInputAnswer(int questionId, String answer) {
    setState(() {
      userAnswers.add({
        "welcome_call_question_id": questionId,
        "answer": [answer],
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_questions.questions == null) {
      return Scaffold(
          body: Center(
        child: LoadingAnimationWidget.inkDrop(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
          size: 35,
        ),
      ));
    }

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          leading: GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginTabbar()),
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
        body: GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xff6024E6)
                          : Color(0xff6024E6),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            margin: EdgeInsets.only(left: 15.w),
                            child: Obx(() => Text(
                                  _translationController.translations["pages"]
                                          ["wcd"]["informations_validation"] ??
                                      "Validation et information utiles !!",
                                  style: TextStyle(
                                    fontSize: 25.h,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                  ),
                                )),
                          ),
                        ),
                        Image.asset(
                          "assets/images/questions_wc.png",
                          width: 150,
                          height: 200,
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      padding: EdgeInsets.only(bottom: 20.h),
                      itemCount: _questions.questions!.length,
                      itemBuilder: (BuildContext context, int index) {
                        String? questionText =
                            _questions.questions![index].question;
                        print("${_questions.questions![index].question}");

                        if (_questions.questions![index].responseType ==
                            "unique_choice") {
                          // List<String> predefinedAnswers = _questions
                          //         .questions![index].predefinedAnswers
                          //         ?.map<String>((answer) {
                          //       if (answer.name == "Par téléphone") {
                          //         return _translationController
                          //             .translations["pages"]["wcd"]["by_phone"];
                          //       } else if (answer.name == "Chez moi") {
                          //         return _translationController
                          //             .translations["pages"]["wcd"]["chez_moi"];
                          //       } else {
                          //         return answer.name ?? "";
                          //       }
                          //     }).toList() ??
                          //     [];
                          List<String> predefinedAnswers = _questions
                                  .questions![index].predefinedAnswers
                                  ?.map<String>((answer) {
                                // Check if the answer name exists in translations
                                String? translatedAnswer =
                                    _translationController.translations["pages"]
                                        ["wcd"][answer.name];
                                // If translatedAnswer is not null, return it; otherwise, fallback to original answer.name
                                return translatedAnswer ?? answer.name ?? "";
                              }).toList() ??
                              [];

                          List<String> selectedAnswerIds = _questions
                                  .questions![index].predefinedAnswers
                                  ?.map<String>(
                                      (answer) => answer.id.toString())
                                  .toList() ??
                              [];
                          return SelectableCardList(
                            predefinedAnswers: predefinedAnswers,
                            questionText:
                                _translationController.translations["pages"]
                                        ["wcd"][questionText.toString()] ??
                                    _questions.questions![index].question,
                            //  questionText.toString(),
                            // _questions.questions![index].question ?? "",
                            questionId: _questions.questions![index].id!,
                            selectedAnswerIds: selectedAnswerIds,
                            onAnswerSubmitted: handleSelectableCardListAnswer,
                          );
                        } else if (_questions.questions![index].responseType ==
                            "numeric") {
                          return TextWithNumberInput(
                            numberController: _numberController,
                            typetext: "number",
                            questionText:
                                _translationController.translations["pages"]
                                        ["wcd"][questionText.toString()] ??
                                    // questionText.toString(),
                                    _questions.questions![index].question,
                            //  questionText.toString(),
                            // _questions.questions![index].question ?? "",
                            questionId: _questions.questions![index].id!,
                            onAnswerSubmitted: handleTextWithNumberInputAnswer,
                          );
                        } else if (_questions.questions![index].responseType ==
                            "string") {
                          return TextWithStringInput(
                            stringController: _stringController,
                            typetext: "String",
                            questionText:
                                _translationController.translations["pages"]
                                        ["wcd"][questionText.toString()] ??
                                    _questions.questions![index].question,
                            // questionText.toString(),
                            // _questions.questions![index].question ?? "",
                            questionId: _questions.questions![index].id!,
                            onAnswerSubmitted: handleTextWithNumberInputAnswer,
                          );
                        } else {
                          return SizedBox.shrink();
                        }
                      },
                    ),
                  ),
                  Center(
                    child: Button_swipe(
                        title: _translationController.translations["pages"]
                            ["profile"]["update"],
                        action: () async {
                          print("${_numberController.text}");
                          print("${_stringController.text}");
                          if (_formKey.currentState!.validate()) {
                            Map<int, dynamic> lastResults = {};

                            userAnswers.forEach((answer) {
                              int questionId =
                                  answer['welcome_call_question_id'];
                              var answerValue = answer['answer'];

                              if (answerValue is List) {
                                if (answerValue.length == 1) {
                                  lastResults[questionId] = answerValue[0];
                                } else {
                                  lastResults[questionId] = answerValue;
                                }
                              } else {
                                lastResults[questionId] = answerValue;
                              }
                            });

                            List<Map<String, dynamic>> filteredResults =
                                lastResults.entries
                                    .map((entry) => {
                                          "welcome_call_question_id": entry.key,
                                          "answer": entry.value != null
                                              ? [entry.value]
                                              : null
                                        })
                                    .toList();

                            print(filteredResults);

                            String result =
                                await _apiService.updateUserDataQuestion(
                                    code: widget.codeverif,
                                    contractType: widget.typecontract,
                                    questionsAnswers: filteredResults);
                            print(result);
                            Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => ListeServices(
                                  widget.typecontract,
                                  widget.result,
                                  widget.codeverif),
                            ));
                          }
                        }),
                  ),
                  SizedBox(
                    height: 20.h,
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
