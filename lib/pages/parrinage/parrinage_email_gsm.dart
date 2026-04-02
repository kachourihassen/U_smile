import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_parrainage/parrainage_check.dart';
import 'package:usmile/bloc/general_conditions/general_conditions_controller.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/core/widgets/rounded_container.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/parrinage/parinage_cordonne.dart';
import 'package:usmile/pages/parrinage/widgets/dots_row.dart';
import 'package:usmile/widgets/custom_phone_field.dart';
import '../../core/widgets/countries_model.dart';

class Parrinage_email_gsm extends StatefulWidget {
  const Parrinage_email_gsm({super.key});

  @override
  State<Parrinage_email_gsm> createState() => _Parrinage_email_gsmState();
}

final TranslationController translationController =
    Get.put(TranslationController());
final GeneralConditionsController _controller =
    Get.put(GeneralConditionsController());

class _Parrinage_email_gsmState extends State<Parrinage_email_gsm> {
  final formKey = GlobalKey<FormState>();
  final formKeyGsm = GlobalKey<FormState>();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  bool option1Selected = true;
  bool option2Selected = false;
  String telecom = "GSM";
  ValueNotifier<bool> isChecked = ValueNotifier<bool>(false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
        child: Container(
          width: 372.w,
          decoration: BoxDecoration(
              color: Theme.of(context).brightness == Brightness.dark
                  ? Theme.of(context).colorScheme.background
                  : AppConst.slidebtnleft.withOpacity(0.12),
              borderRadius: BorderRadius.circular(22.r)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? "assets/images/backbtn_dark.svg" 
                          : "assets/images/backbtn.svg", 
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 40.h, right: 12.w),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/1.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                    ),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/2.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  const Center(child: RoundedContainer()),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                    ),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/3.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(top: 40.h, left: 12.w),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/4.jpg"),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Padding(
                padding: const EdgeInsets.only(left: 50, right: 50),
                child: Text(
                  translationController.translations["pages"]["referral"]
                      ["invite"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 25.sp,
                      ),
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
              const DotsRow(
                firstContainer: AppConst.slidebtncenter,
                secondContainer: Colors.white,
                thirdContainer: Colors.white,
              ),
              SizedBox(height: 33.h),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 40.w,
                ),
                child: Text(
                  translationController.translations["pages"]["referral"]
                      ["first_step_paragraph"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 13.sp,
                      ),
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Row(
                      children: [
                        Radio(
                          activeColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? AppConst.slidebtnright
                                  : AppConst.slidebtncenter,
                          value: true,
                          groupValue: option1Selected,
                          onChanged: (bool? value) {
                            setState(() {
                              option1Selected = value ?? false;
                              option2Selected = false;
                              telecom = "GSM";
                            });
                          },
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              option1Selected = true;
                              option2Selected = false;
                              telecom = "GSM";
                            });
                          },
                          child: Text(
                            translationController.translations["pages"]
                                ["referral"]["gsm"],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      width: 90.w,
                    ),
                    Row(
                      children: [
                        Radio(
                          activeColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? AppConst.slidebtnright
                                  : AppConst.slidebtncenter,
                          value: true,
                          groupValue: option2Selected,
                          onChanged: (bool? value) {
                            setState(() {
                              option1Selected = false;
                              option2Selected = value ?? false;
                              telecom = "E-MAIL";
                            });
                          },
                        ),
                        GestureDetector(
                          onTap: () {
                            setState(() {
                              option1Selected = false;
                              option2Selected = true;
                              telecom = "E-MAIL";
                            });
                          },
                          child: Text(
                            translationController.translations["pages"]
                                ["referral"]["E-mail"],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 40.h,
              ),
              telecom == "E-MAIL"
                  ? Form(
                      key: formKey,
                      child: Padding(
                        padding: EdgeInsets.only(left: 12.w, right: 12.w),
                        child: CustomTextform(
                          fillColor:
                              Theme.of(context).brightness == Brightness.dark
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
                          placeholder: translationController
                              .translations["pages"]["referral"]["E-mail"],
                          iconPath:
                              Theme.of(context).brightness == Brightness.light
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
                          num: translationController.translations["pages"]
                              ["login"]["gsm_number"],
                          fillColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.2)
                                  : Colors.white,
                          controller: phone,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return translationController
                                      .translations["pages"]["login"]
                                  ["gsm_required"];
                            }

                            if (!value.startsWith('0') && value.length != 9) {
                              return translationController
                                      .translations["pages"]["login"]
                                  ["invalid_phone_number"];
                            }

                            if (value.startsWith('0') && value.length != 10) {
                              return translationController
                                      .translations["pages"]["login"]
                                  ["invalid_phone_number"];
                            }

                            return null;
                          },
                        ),
                      ),
                    ),
              SizedBox(
                height: 50.h,
              ),
              Padding(
                padding: EdgeInsets.only(left: 30.w),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          isChecked.value = !isChecked.value;
                        });
                      },
                      child: Container(
                        width: 21.w,
                        height: 21.h,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5.r),
                          border: Border.all(
                            color: isChecked.value
                                ? Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : AppConst.text
                                : Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            width: 2.0.w,
                          ),
                          color: isChecked.value
                              ? Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : AppConst.text
                              : Colors.transparent,
                        ),
                        child: isChecked.value
                            ? Icon(
                                Icons.check,
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.black
                                    : Colors.white,
                                size: 16.sp,
                              )
                            : null,
                      ),
                    ),
                    SizedBox(width: 10.w),
                    SizedBox(
                      width: 250.w,
                      child: Obx(() => RichText(
                            text: TextSpan(
                              children: [
                                TextSpan(
                                    text:
                                        "${translationController.translations["pages"]["referral"]['gen_condition_paragraph']} : \n",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodyLarge
                                        ?.copyWith(
                                          fontSize: 12.sp,
                                        )),
                                TextSpan(
                                  text:
                                      " ${translationController.translations["pages"]["referral"]['gen_conditions']}",
                                  style: TextStyle(
                                      fontFamily: 'Montserrat',
                                      color: AppConst.logintext,
                                      fontSize: 12.sp),
                                  recognizer: TapGestureRecognizer()
                                    ..onTap = () {
                                      conditionGeneralBottomSheet(context);
                                    },
                                ),
                              ],
                            ),
                          )),
                    )
                  ],
                ),
              ),
              SizedBox(
                height: 45.h,
              ),
              ButtonSwipeParrainage(
                action: () async {
                  print(email.text);
                  if (telecom == "E-MAIL") {
                    if (formKey.currentState!.validate()) {
                      if (!isChecked.value) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                              failureMessage:
                                  translationController.translations["pages"]
                                      ["signup"]['general_condition_accept'],
                            );
                          },
                        );
                      } else {
                        bool isEmailValid =
                            await CheckLead.checkLeadsEmail(email.text);
                        if (isEmailValid) {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => Parrinage_cordonne(
                              email: email.text,
                            ),
                          ));
                        } else {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                failureMessage:
                                    translationController.translations["pages"]
                                        ["referral"]['lead_exist'],
                              );
                            },
                          );
                        }
                      }
                    }
                  } else {
                    if (formKeyGsm.currentState!.validate()) {
                      if (!isChecked.value) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                              failureMessage:
                                  translationController.translations["pages"]
                                      ["signup"]['general_condition_accept'],
                            );
                          },
                        );
                      } else {
                        String prefix =
                            Get.find<CustomPhoneController>().getPrefix();
                        String phoneNumber = phone.text;
                        var gsm = prefix +
                            (phoneNumber.startsWith('0')
                                ? phoneNumber.substring(1)
                                : phoneNumber);

                        print("gsmC :${gsm}");
                        bool isPhoneValid =
                            await CheckLead.checkLeadsPhone(gsm);
                        if (isPhoneValid) {
                          Navigator.of(context).push(MaterialPageRoute(
                            builder: (context) => Parrinage_cordonne(
                              phone: gsm,
                            ),
                          ));

                        } else {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                failureMessage:
                                    translationController.translations["pages"]
                                        ["referral"]['lead_exist'],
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
              SizedBox(
                height: 30.h,
              )
            ],
          ),
        ),
      )),
    );
  }

  void conditionGeneralBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return DraggableScrollableSheet(
          expand: false, 
          maxChildSize: 1.0,
          minChildSize: 0.2,
          initialChildSize: 0.5,
          builder: (BuildContext context, ScrollController scrollController) {
            return Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20.r),
                color: Theme.of(context).colorScheme.background,
              ),
              child: ListView.builder(
                controller: scrollController,
                itemCount: _controller.conditionsList.length,
                itemBuilder: (BuildContext context, int index) {
                  var condition = _controller.conditionsList[index];
                  return ListTile(
                    title: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Text(
                        condition.title ?? '',
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 16.sp,
                            ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    subtitle: Text(
                      condition.body ?? '',
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                  );
                },
              ),
            );
          },
        );
      },
    );
  }
}
