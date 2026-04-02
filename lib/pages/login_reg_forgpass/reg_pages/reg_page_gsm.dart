// ignore_for_file: camel_case_types

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_state.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/bloc/bloc_auth/register/register_verif/checkuser.dart';
import 'package:usmile/bloc/general_conditions/general_conditions_controller.dart';
import 'package:usmile/bloc/privacy_policy/privacy_policy_controller.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_gsm.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/custom_phone_field.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class RegistrationGsmPage extends StatefulWidget {
  const RegistrationGsmPage({Key? key}) : super(key: key);

  @override
  State<RegistrationGsmPage> createState() => _RegistrationGsmPageState();
}

TextEditingController userNumber = TextEditingController();

class _RegistrationGsmPageState extends State<RegistrationGsmPage> {
  final TranslationController _translationController = Get.find();
  final GeneralConditionsController _controller =
      Get.put(GeneralConditionsController());
  final PrivacyPolicyController _privacyPolicy =
      Get.put(PrivacyPolicyController());
  ValueNotifier<bool> isChecked = ValueNotifier<bool>(false);
  bool darkMode = false;
  bool obscureText = true;
  final formKey = GlobalKey<FormState>();
  bool darkmode = false;
  BlocRegGsmBloc? _blocRegGsmBloc;
  TextEditingController gsm = TextEditingController();
  TextEditingController passwordgsm = TextEditingController();
  TextEditingController passwordgsmconf = TextEditingController();
  @override
  void initState() {
    super.initState();
    _blocRegGsmBloc = BlocProvider.of<BlocRegGsmBloc>(context);
  }

  @override
  void dispose() {
    super.dispose();
    _blocRegGsmBloc!.close();
  }

  RegGsmRepo regGsmRepo = RegGsmRepo();
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(left: 10.w, right: 10.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 29.h,
                    ),
                    Obx(() => CustomPhoneField(
                          fillColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                          num: _translationController.translations["pages"]
                              ["login"]["gsm_number"],
                          controller: gsm,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return _translationController
                                      .translations["pages"]["login"]
                                  ["gsm_required"];
                            }

                            if (!value.startsWith('0') && value.length != 9) {
                              return _translationController
                                      .translations["pages"]["login"]
                                  ["invalid_phone_number"];
                            }

                            if (value.startsWith('0') && value.length != 10) {
                              return _translationController
                                      .translations["pages"]["login"]
                                  ["invalid_phone_number"];
                            }

                            return null;
                          },
                        )),
                    SizedBox(height: 27.h),
                    Obx(() => CustomTextform(
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        controller: passwordgsm,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return _translationController.translations["pages"]
                                ["login"]["password_required"];
                          }
                          if (value.length < 8 || value.length > 30) {
                            return _translationController.translations["pages"]
                                ["login"]["password_length"];
                          }
                          return null;
                        },
                        placeholder: _translationController
                            .translations["pages"]["login"]["password"],
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                        obscureText: obscureText,
                        suffix: Padding(
                          padding: EdgeInsets.only(right: 25.w),
                          child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  obscureText = !obscureText;
                                });
                              },
                              child: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? SvgPicture.asset(
                                      obscureText
                                          ? 'assets/images/password_off.svg'
                                          : 'assets/images/password_on.svg',
                                    )
                                  : SvgPicture.asset(
                                      obscureText
                                          ? 'assets/images/password_off_dark.svg'
                                          : 'assets/images/password_on_dark.svg',
                                    )),
                        ))),
                    SizedBox(
                      height: 27.h,
                    ),
                    Obx(() => CustomTextform(
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        controller: passwordgsmconf,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return _translationController.translations["pages"]
                                ["login"]['password_required'];
                          }
                          if (value.length < 8 || value.length > 30) {
                            return _translationController.translations["pages"]
                                ["login"]['password_length'];
                          }
                          if (value != passwordgsm.text) {
                            return _translationController.translations["pages"]
                                ["login"]['password_match'];
                          }
                          return null;
                        },
                        placeholder:
                            _translationController.translations["pages"]
                                ["signup"]['confirm_password'],
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                        obscureText: obscureText,
                        suffix: Padding(
                          padding: EdgeInsets.only(right: 25.w),
                          child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  obscureText = !obscureText;
                                });
                              },
                              child: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? SvgPicture.asset(
                                      obscureText
                                          ? 'assets/images/password_off.svg'
                                          : 'assets/images/password_on.svg',
                                    )
                                  : SvgPicture.asset(
                                      obscureText
                                          ? 'assets/images/password_off_dark.svg'
                                          : 'assets/images/password_on_dark.svg',
                                    )),
                        ))),
                    SizedBox(
                      height: 25.5.h,
                    ),
                    Row(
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
                                  ? Theme.of(context).brightness ==
                                          Brightness.dark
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
                          width: 200.w,
                          child: Obx(() => RichText(
                                text: TextSpan(
                                  children: [
                                    TextSpan(
                                        text: _translationController
                                                .translations["pages"]["signup"]
                                            ['i_accept'],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 11.sp,
                                            )),
                                    TextSpan(
                                      text:
                                          " ${_translationController.translations["pages"]["signup"]['general_conditions']}",
                                      style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: AppConst.logintext,
                                          fontSize: 11.sp),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          conditionGeneralBottomSheet(context);
                                        },
                                    ),
                                    TextSpan(
                                        text:
                                            " ${_translationController.translations["pages"]["signup"]['and_the']} ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 11.sp,
                                            )),
                                    TextSpan(
                                      text: _translationController
                                              .translations["pages"]["signup"]
                                          ['privacy_policy'],
                                      style: TextStyle(
                                          fontFamily: 'Montserrat',
                                          color: AppConst.logintext,
                                          fontSize: 11.sp),
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          privacyPolicyBottomSheet(context);
                                        },
                                    ),
                                  ],
                                ),
                              )),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 60.h,
                    ),
                   
                    Center(
                      child: BlocListener<BlocRegGsmBloc, BlocRegGsmState>(
                        listener: (context, state) {
                          if (state is RegGsmLoading) {
                            Center(
                              child: LoadingAnimationWidget.inkDrop(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                                size: 35,
                              ),
                            );
                          } else if (state is RegGsmSuccessful) {
                            String prefix =
                                Get.find<CustomPhoneController>().getPrefix();
                            String phoneNumber = gsm.text;
                            var gsmC = prefix +
                                (phoneNumber.startsWith('0')
                                    ? phoneNumber.substring(1)
                                    : phoneNumber);
                            // String prefix =
                            //     Get.find<CustomPhoneController>().getPrefix();
                            // String phoneNumber = gsm.text;
                            // var gsmC = prefix + phoneNumber;

                            String token = TokenManager().token;
                            regGsmRepo.sendVerificationCodeGsm(token, "phone");
                            // _blocRegGsmBloc!.add(
                            //   RegGsmVerifCodeEvent(token: token, type: "phone"),
                            // );
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          BlocRegGsmBloc(RegGsmRepo()),
                                    ),
                                  ],
                                  child: Verif_account_gsm(
                                      phone: gsmC, status: "not"),
                                ),
                              ),
                            );
                          } else if (state is RegGsmError) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                          .translations["pages"]["dashboard"]
                                      ['error_title'],
                                );
                              },
                            );
                          }
                        },
                        child: Obx(() => Button_swipe(
                              title: _translationController
                                  .translations["pages"]["signup"]['register'],
                              action: () async {
                                String prefix =
                                    Get.find<CustomPhoneController>()
                                        .getPrefix();
                                String phoneNumber = gsm.text;
                                var gsmC = prefix +
                                    (phoneNumber.startsWith('0')
                                        ? phoneNumber.substring(1)
                                        : phoneNumber);

                                print("");
                                if (formKey.currentState!.validate()) {
                                  if (!isChecked.value) {
                                    showDialog(
                                      context: context,
                                      builder: (BuildContext context) {
                                        return FailureDialog(
                                          failureMessage: _translationController
                                                      .translations["pages"]
                                                  ["signup"]
                                              ['general_condition_accept'],
                                        );
                                      },
                                    );
                                  } else {
                                    bool isPhoneValid =
                                        await CheckUser.checkUserPhone(gsmC);
                                    isPhoneValid == false
                                        ? _blocRegGsmBloc!.add(
                                            RegGsmEvent(
                                                gsm: gsmC,
                                                password: passwordgsm.text,
                                                confirmpassword:
                                                    passwordgsmconf.text),
                                          )
                                        : showDialog(
                                            context: context,
                                            builder: (BuildContext context) {
                                              return FailureDialog(
                                                failureMessage: _translationController
                                                                .translations[
                                                            "pages"]["signup"]
                                                        ['phone_exist'] ??
                                                    "L'adresse email est déja utilisée ",
                                              );
                                            },
                                          );
                                  }
                                }
                              },
                            )),
                      ),
                    ),
                    SizedBox(height: 15.h),
                    Center(
                        child: Obx(() => RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                      text: _translationController
                                              .translations["pages"]["signup"]
                                          ['have_account'],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 11.sp,
                                          )),
                                  TextSpan(
                                    text:
                                        " ${_translationController.translations["pages"]['login']?['login']}",
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: AppConst.logintext,
                                        fontSize: 11.sp),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.pushReplacement(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  LoginTabbar()),
                                        );
                                      },
                                  ),
                                ],
                              ),
                            ))),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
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
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.5,
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: _controller.conditionsList.length,
                  itemBuilder: (BuildContext context, int index) {
                    var condition = _controller.conditionsList[index];
                    return ListTile(
                      title: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          condition.title ?? '',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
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
              ),
            );
          },
        );
      },
    );
  }

  void privacyPolicyBottomSheet(BuildContext context) {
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
              child: ConstrainedBox(
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.5,
                  maxHeight: MediaQuery.of(context).size.height * 0.5,
                ),
                child: ListView.builder(
                  controller: scrollController,
                  itemCount: _privacyPolicy.conditionsList.length,
                  itemBuilder: (BuildContext context, int index) {
                    var condition = _privacyPolicy.conditionsList[index];
                    return ListTile(
                      title: Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Text(
                          condition.title ?? '',
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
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
              ),
            );
          },
        );
      },
    );
  }
}
