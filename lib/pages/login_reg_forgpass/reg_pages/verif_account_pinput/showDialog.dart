import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/repo_register_email.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/bloc/bloc_parrainage/parrainage_check.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/send_verif.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/widgets/custom_phone_field.dart';
import 'package:usmile/widgets/tokenmanager.dart';

final formKey = GlobalKey<FormState>();
final formKeyGsm = GlobalKey<FormState>();
TextEditingController phone = TextEditingController();
TextEditingController email = TextEditingController();
RegEmailRepo repoEmail = RegEmailRepo();
RegGsmRepo regGsmRepo = RegGsmRepo();
final TranslationController translationController =
    Get.put(TranslationController());
Widget dialogContent(
  BuildContext context,
  String type,
  String? values,
  String? last_name,
  String? first_name,
  DateTime? birth_date,
  String? sex,
  String? image,
) {
  email.text = values!;
  phone.text = values;
  return Container(
    decoration: BoxDecoration(
      color: Theme.of(context).colorScheme.background,
      borderRadius: BorderRadius.circular(30.0),
    ),
    padding: EdgeInsets.all(16.0),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Padding(
          padding: const EdgeInsets.only(left: 50, right: 50, top: 10),
          child: Text(
            type == "E-MAIL"
                ? translationController.translations["pages"]["login"]
                    ["update_your_email"]
                : translationController.translations["pages"]["login"]
                    ["update_your_gsm"],
            textAlign: TextAlign.center,
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(fontSize: 15.sp, fontWeight: FontWeight.w900),
          ),
        ),
        SizedBox(
          height: 19.h,
        ),
        type == "E-MAIL"
            ? Form(
                key: formKey,
                child: Padding(
                  padding: EdgeInsets.only(left: 12.w, right: 12.w),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.2)
                        : Colors.white,
                    controller: email,
                    validator: ((value) {
                      if (value == null || value.isEmpty) {
                        return translationController.translations["pages"]
                            ["login"]["email_required"];
                      }
                      final regex = RegExp(
                          r'^[\w-]+(\.[\w-]+)*@([a-z0-9]+([^\s@]*)*\.)+[a-z]{2,}$');
                      if (!regex.hasMatch(value)) {
                        return translationController.translations["pages"]
                            ["login"]["invalid_email"];
                      }
                      return null;
                    }),
                    keyboardType: TextInputType.emailAddress,
                    placeholder: translationController.translations["pages"]
                        ["referral"]["E-mail"],
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
              )
            : Form(
                key: formKeyGsm,
                child: Padding(
                  padding: EdgeInsets.only(left: 12.w, right: 12.w),
                  child: CustomPhoneField(
                    num: translationController.translations["pages"]["login"]
                        ["gsm_number"],
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.2)
                        : Colors.white,
                    controller: phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return translationController.translations["pages"]
                            ["login"]["gsm_required"];
                      }

                      if (!value.startsWith('0') && value.length != 9) {
                        return translationController.translations["pages"]
                            ["login"]["invalid_phone_number"];
                      }

                      if (value.startsWith('0') && value.length != 10) {
                        return translationController.translations["pages"]
                            ["login"]["invalid_phone_number"];
                      }

                      return null;
                    },
                  ),
                ),
              ),
        SizedBox(
          height: 15.h,
        ),
        SizedBox(height: 16.0),
        ButtonSwipeParrainage(
          action: () async {
            if (type == "E-MAIL") {
              if (formKey.currentState!.validate()) {
                bool isEmailValid = await CheckLead.checkLeadsEmail(email.text);
                if (isEmailValid) {
                  String token = TokenManager().token;
                  repoEmail
                      .createUserProfileEmail(
                          token,
                          last_name,
                          first_name,
                          birth_date.toString(),
                          sex,
                          email.text,
                          "data:image/jpeg;")
                      .then((value) {
                    final res = Verif.fromJson(value);
                    if (res.message ==
                        "authentication.navigate_to_verif_email") {
                      repoEmail.sendVerificationCode(token, 'email');
                      Navigator.of(context).pop();
                    }
                  });
                } else {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return FailureDialog(
                        failureMessage:
                            translationController.translations["pages"]
                                    ["signup"]['email_exist'] ??
                                "L'adresse email est déja utilisée ",
                      );
                    },
                  );
                }
              }
            } else {
              if (formKeyGsm.currentState!.validate()) {
                {
                  String prefix = Get.find<CustomPhoneController>().getPrefix();
                  String phoneNumber = phone.text;
                  var gsm = prefix +
                      (phoneNumber.startsWith('0')
                          ? phoneNumber.substring(1)
                          : phoneNumber);

                  bool isPhoneValid = await CheckLead.checkLeadsPhone(gsm);
                  if (isPhoneValid) {
                    String token = TokenManager().token;
                    regGsmRepo
                        .createUserProfileGsm(token, last_name, first_name,
                            birth_date.toString(), sex, gsm, "data:image/jpeg;")
                        .then((value) {
                      final res = Verif.fromJson(value);
                      if (res.message ==
                          "authentication.navigate_to_verif_phone") {
                        regGsmRepo.sendVerificationCodeGsm(token, "phone");
                        Navigator.of(context).pop();
                      }
                    });
                  } else {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return FailureDialog(
                          failureMessage:
                              translationController.translations["pages"]
                                      ["signup"]['phone_exist'] ??
                                  "L'adresse email est déja utilisée ",
                        );
                      },
                    );
                  }
                }
              }
            }
          },
          title: translationController.translations["pages"]["exchange"]
              ['next_step'],
        ),
      ],
    ),
  );
}
