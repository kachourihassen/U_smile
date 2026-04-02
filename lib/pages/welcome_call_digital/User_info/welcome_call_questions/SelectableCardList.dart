// import 'package:flutter/material.dart';

// class SelectableCardList extends StatefulWidget {
//   final List<String> predefinedAnswers;
//   final String questionText;
//   final int questionId;
//   final List<String>? selectedAnswerIds;
//   final Function(int, String) onAnswerSubmitted;

//   SelectableCardList({
//     required this.predefinedAnswers,
//     required this.questionText,
//     required this.questionId,
//     this.selectedAnswerIds,
//     required this.onAnswerSubmitted,
//   });

//   @override
//   _SelectableCardListState createState() => _SelectableCardListState();
// }

// class _SelectableCardListState extends State<SelectableCardList> {
//   late String selectedAnswer;

//   @override
//   void initState() {
//     super.initState();
//     selectedAnswer = widget.predefinedAnswers.first;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         SizedBox(height: 30),
//         Text(
//           "${widget.questionText}",
//           style: TextStyle(
//             fontSize: 14,
//             color: Theme.of(context).brightness == Brightness.dark
//                 ? Colors.white
//                 : Color(0xFF0E0867),
//           ),
//           textAlign: TextAlign.center,
//         ),
//         SizedBox(height: 15),
//         DropdownButton<String>(
//           underline: SizedBox(),
//           value: selectedAnswer,
//           items: widget.predefinedAnswers
//               .map((answer) => DropdownMenuItem<String>(
//                     value: answer,
//                     child: Text(
//                       answer,
//                       style: TextStyle(
//                         fontSize: 15,
//                         color: Theme.of(context).brightness == Brightness.dark
//                             ? Colors.white
//                             : const Color(0xFF0E0867),
//                       ),
//                     ),
//                   ))
//               .toList(),
//           onChanged: (String? value) {
//             setState(() {
//               selectedAnswer = value!;
//             });
//             int index = widget.predefinedAnswers.indexOf(value!);
//             print(
//                 "ID of the selected item: ${widget.selectedAnswerIds![index]}");
//             // Convert the selected value to an integer
//             // int intValue = int.parse(value!);
//             print("int value ${value}");
//             // print("int value 2 ${widget.selectedAnswerIds![intValue]}");
//             // Call the onAnswerSubmitted function with the integer value
//             widget.onAnswerSubmitted(
//                 widget.questionId, widget.selectedAnswerIds![index]);
//           },
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class SelectableCardList extends StatefulWidget {
  final List<String> predefinedAnswers;
  final String questionText;
  final int questionId;
  final List<String>? selectedAnswerIds;
  final Function(int, String) onAnswerSubmitted;

  SelectableCardList({
    required this.predefinedAnswers,
    required this.questionText,
    required this.questionId,
    this.selectedAnswerIds,
    required this.onAnswerSubmitted,
  });

  @override
  _SelectableCardListState createState() => _SelectableCardListState();
}

class _SelectableCardListState extends State<SelectableCardList>
    with AutomaticKeepAliveClientMixin {
  String? selectedAnswer;
  final TranslationController _translationController =
      Get.put(TranslationController());

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    selectedAnswer = null;
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // Ensure that the mixin is properly applied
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
        DropdownButtonFormField<String>(
          value: selectedAnswer,
          hint: Obx(() => Text(
                _translationController.translations["pages"]["wcd"]
                        ["select_item"] ??
                    "Select an item",
                style: TextStyle(
                  fontSize: 15,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF0E0867),
                ),
              )),
          items: widget.predefinedAnswers
              .map((answer) => DropdownMenuItem<String>(
                    value: answer,
                    child: Padding(
                      padding: EdgeInsets.only(left: 20.w),
                      child: Text(
                        answer,
                        style: TextStyle(
                          fontSize: 15,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : const Color(0xFF0E0867),
                        ),
                      ),
                    ),
                  ))
              .toList(),
          onChanged: (String? value) {
            setState(() {
              selectedAnswer = value!;
            });
            int index = widget.predefinedAnswers.indexOf(value!);
            print(
                "ID of the selected item: ${widget.selectedAnswerIds![index]}");
            widget.onAnswerSubmitted(
                widget.questionId, widget.selectedAnswerIds![index]);
          },
          validator: (value) {
            if (value == null) {
              return _translationController.translations["pages"]["wcd"]
                      ["item_required"] ??
                  'Please select an item';
            }
            return null;
          },
          decoration: InputDecoration(
            border: Theme.of(context).brightness == Brightness.dark
                ? OutlineInputBorder(
                    borderRadius: BorderRadius.circular(31.0),
                    borderSide: BorderSide(
                      width: 2,
                      color: Color(0xff6024E6),
                    ),
                  )
                : OutlineInputBorder(
                    borderRadius: BorderRadius.circular(31.0),
                    borderSide: BorderSide(
                      width: 2,
                      color: Color(0xff6024E6),
                    ),
                  ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(31.0),
              borderSide: BorderSide(
                width: 2,
                color: Color(0xff6024E6),
              ),
            ),
            errorStyle: TextStyle(
              color: Theme.of(context).brightness == Brightness.light
                  ? Colors.red
                  : Colors.orange,
            ),
            errorBorder: OutlineInputBorder(
              borderSide: BorderSide(
                color: Theme.of(context).brightness == Brightness.light
                    ? Colors.red
                    : Colors.orange,
              ),
              borderRadius: BorderRadius.circular(31.0),
            ),
            filled: true,
            fillColor: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF4E4E4E).withOpacity(0.20)
                : AppConst.inactiveInd.withOpacity(0.62),
          ),
        ),
      ],
    );
  }
}
