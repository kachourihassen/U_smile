import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:pinput/pinput.dart';
import 'package:usmile/bloc/welcome_call/welcome_call_digit.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/user_info_prox.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/language_bottom_sheet.dart';

class Verif_code_welcome extends StatefulWidget {
  final String typecontract;
  Verif_code_welcome({super.key, required this.typecontract});

  @override
  State<Verif_code_welcome> createState() => _Verif_code_welcomeState();
}

final TranslationController _translationController =
    Get.put(TranslationController());
final contractService = Get.put(ContractService());

class _Verif_code_welcomeState extends State<Verif_code_welcome> {
  bool isChecked = false;
  final pinController = TextEditingController();
  final focusNode = FocusNode();
  String? valuecode = "";
  final formKey = GlobalKey<FormState>();
  dynamic result;
  @override
  Widget build(BuildContext context) {
    const fillColor = Color.fromRGBO(243, 246, 249, 0);
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    final defaultPinTheme = PinTheme(
        width: width * .126,
        height: height * .076,
        textStyle: TextStyle(
          fontSize: 22,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(19),
          border: Border.all(
            color: Theme.of(context).brightness == Brightness.dark
                ? AppConst.green
                : AppConst.slidebtnright,
          ),
        ));
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          leading: Padding(
            padding: EdgeInsets.all(17),
            child: GestureDetector(
              onTap: () {
                showModalBottomSheet(
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(25.0),
                    ),
                  ),
                  context: context,
                  builder: (BuildContext context) {
                    return LanguageBottomSheet(
                      onTapEn: () {
                        _translationController.changeLanguage('en');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                      onTapFr: () {
                        _translationController.changeLanguage('fr');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                      onTapNl: () {
                        _translationController.changeLanguage('nl');
                        final frenchTranslation =
                            _translationController.translations;
                        print(frenchTranslation);
                      },
                    );
                  },
                );
              },
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.light
                    ? "assets/images/globe_white.svg"
                    : "assets/images/globe_dark.svg",
                height: 10.h,
                width: 10.w,
              ),
            ),
          ),
          automaticallyImplyLeading: false,
          title: CheckboxButton(),
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          actions: [
            Icon(
              AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark
                  ? CupertinoIcons.moon
                  : CupertinoIcons.sun_min,
              color: Colors.orange,
            ),
            Transform.scale(
              scale: 0.7,
              child: CupertinoSwitch(
                activeColor: Colors.orange,
                value: AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark,
                onChanged: (value) {
                  if (value) {
                    AdaptiveTheme.of(context).setDark();
                  } else {
                    AdaptiveTheme.of(context).setLight();
                  }
                },
              ),
            ),
          ],
        ),
        body: SingleChildScrollView(
            child: Form(
          key: formKey,
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              mainAxisSize: MainAxisSize.max,
              children: [
                SizedBox(height: 90.h),
                Obx(() => Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.w),
                      child: Text(
                        _translationController.translations["pages"]
                            ["create_profile"]["enter_code"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 31.sp,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    )),
                SizedBox(
                  height: 10.h,
                ),
                Obx(
                  () => Text(
                    _translationController.translations["pages"]
                        ["reset_password"]["entrer_code"],
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12.sp,
                        ),
                    textAlign: TextAlign.center,
                  ),
                ),
                SizedBox(
                  height: 120.h,
                ),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Pinput(
                    length: 6,
                    controller: pinController,
                    focusNode: focusNode,
                    androidSmsAutofillMethod:
                        AndroidSmsAutofillMethod.smsUserConsentApi,
                    listenForMultipleSmsOnAndroid: true,
                    defaultPinTheme: defaultPinTheme,
                    separatorBuilder: (index) => const SizedBox(width: 3),
                    hapticFeedbackType: HapticFeedbackType.lightImpact,
                    onChanged: (value) {
                      valuecode = value;
                    },
                    cursor: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(
                          margin: const EdgeInsets.only(bottom: 9),
                          width: 22,
                          height: 1,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppConst.green
                              : AppConst.slidebtnright,
                        ),
                      ],
                    ),
                    focusedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppConst.green
                              : AppConst.inactiveInd,
                        ),
                      ),
                    ),
                    submittedPinTheme: defaultPinTheme.copyWith(
                      decoration: defaultPinTheme.decoration!.copyWith(
                        color: fillColor,
                        borderRadius: BorderRadius.circular(19),
                        border: Border.all(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? AppConst.green
                              : AppConst.inactiveInd,
                        ),
                      ),
                    ),
                    errorPinTheme: defaultPinTheme.copyBorderWith(
                      border: Border.all(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.orange
                            : Colors.red,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 170.h,
                ),
                Obx(
                  () => Button_swipe(
                    title: _translationController.translations["pages"]
                        ["exchange"]["next_step"],
                    action: () async {
                      if (formKey.currentState!.validate()) {
                        try {
                          result = await contractService.getContractServices(
                              valuecode.toString(),
                              widget.typecontract.toString());

                          if (result is Map<String, dynamic>) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => User_info_prox(
                                      widget.typecontract,
                                      result,
                                      valuecode.toString())),
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                          .translations["pages"]
                                      ["reset_password"]["check_code"],
                                );
                              },
                            );
                          }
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
                    },
                  ),
                ),
              ],
            ),
          ),
        )),
      ),
    );
  }
}

class CheckboxButton extends StatefulWidget {
  @override
  _CheckboxButtonState createState() => _CheckboxButtonState();
}

class _CheckboxButtonState extends State<CheckboxButton> {
  bool isChecked = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        right: 10.w,
      ),
      child: TextButton.icon(
        label: Obx(() => Text(
              _translationController.translations["pages"]["login"]
                  ["verif_contract"],
              style: TextStyle(
                  fontFamily: "Montserrat",
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : Color(0xff0E0867)),
            )),
        icon: isChecked
            ? Icon(
                Icons.check_box,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Color(0xff0E0867),
              )
            : Icon(
                Icons.check_box_outline_blank,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : Color(0xff0E0867),
              ),
        onPressed: () {
          setState(() {
            isChecked = !isChecked;
          });
        },
        style: ButtonStyle(
          splashFactory: NoSplash.splashFactory,
          backgroundColor: MaterialStateProperty.all<Color>(
            Colors.transparent,
          ),
        ),
      ),
    );
  }
}
