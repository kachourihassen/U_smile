import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/welcome_call_questions/question_custom_textfield.dart';
import '../../../../internationalization/translation_controller.dart';

class TextWithNumberInput extends StatefulWidget {
  final TextEditingController? numberController;
  final TextEditingController? stringController;
  final String typetext;
  final String questionText;
  final int questionId;
  final Function(int, String) onAnswerSubmitted;

  TextWithNumberInput({
    this.numberController,
    this.stringController,
    required this.typetext,
    required this.questionText,
    required this.questionId,
    required this.onAnswerSubmitted,
  });

  @override
  _TextWithNumberInputState createState() => _TextWithNumberInputState();
}

class _TextWithNumberInputState extends State<TextWithNumberInput> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        Text(
          "${widget.questionText}",
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Color(0xFF0E0867),
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 15),
        QuestionCustomTextform(
          validator: (value) {
            if (widget.typetext == "number") {
              if (value == null || value.isEmpty) {
                return _translationController.translations["pages"]["wcd"]
                        ["value_number"] ??
                    'Please enter a number';
              }
              if (double.tryParse(value) == null) {
                return _translationController.translations["pages"]["wcd"]
                        ["number_req"] ??
                    'Please enter a valid number';
              }
            } else {
              if (widget.typetext != "number") {
                return _translationController.translations["pages"]["wcd"]
                        ["number_req"] ??
                    'Please enter some text';
              }
            }
            return null;
          },
          placeholder: widget.typetext == "number" ? "" : "",
          controller: widget.typetext == "number"
              ? widget.numberController
              : widget.stringController,
          fillColor: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF4E4E4E).withOpacity(0.20)
              : AppConst.inactiveInd.withOpacity(0.62),
          keyboardType: widget.typetext == "number"
              ? TextInputType.number
              : TextInputType.text,
          onChanged: (String answer) {
            widget.onAnswerSubmitted(widget.questionId, answer);
          },
        ),
      ],
    );
  }
}

class TextWithStringInput extends StatefulWidget {
  final TextEditingController? stringController;
  final String typetext;
  final String questionText;
  final int questionId;
  final Function(int, String) onAnswerSubmitted;

  TextWithStringInput({
    this.stringController,
    required this.typetext,
    required this.questionText,
    required this.questionId,
    required this.onAnswerSubmitted,
  });

  @override
  _TextWithStringInputState createState() => _TextWithStringInputState();
}

class _TextWithStringInputState extends State<TextWithStringInput> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(height: 30),
        Text(
          "${widget.questionText}",
          style: TextStyle(
            fontSize: 14,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : Color(0xFF0E0867),
          ),
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 15),
        QuestionCustomTextform(
          validator: (value) {
            if (widget.typetext == "String") {
              if (value == null || value.isEmpty) {
                return _translationController.translations["pages"]["wcd"]
                        ["number_req"] ??
                    'Please enter some text';
              }
            }  
            return null;
          },
          placeholder: widget.typetext == "number" ? "" : "",
          controller: widget.stringController,
          fillColor: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF4E4E4E).withOpacity(0.20)
              : AppConst.inactiveInd.withOpacity(0.62),
          keyboardType: TextInputType.text,
          onChanged: (String answer) {
            widget.onAnswerSubmitted(widget.questionId, answer);
          },
        ),
      ],
    );
  }
}
