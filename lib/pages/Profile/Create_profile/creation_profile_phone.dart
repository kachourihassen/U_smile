// ignore_for_file: must_be_immutable, camel_case_types

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_auth/Logout/logout_user_repo.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_state.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_gsm.dart';
import 'package:usmile/widgets/Pick-photo_profil.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/custom_phone_field.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class creation_profile_gsm extends StatefulWidget {
  String? page;
  String? email;
  creation_profile_gsm({super.key, this.page, this.email});

  @override
  State<creation_profile_gsm> createState() => _creation_profile_gsmState();
}

String? base64data;
String? sex = "male";
bool option1Selected = true;
bool option2Selected = false;

class _creation_profile_gsmState extends State<creation_profile_gsm> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController datenes = TextEditingController();
  TextEditingController phone = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  BlocRegGsmBloc? _blocRegGsmBloc;
  @override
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
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) {
        if (didPop) {
          SystemNavigator.pop();
        }
      },
      child: GestureDetector(
        onTap: () {
          // This will dismiss the keyboard when tapped outside the TextField
          FocusScope.of(context).unfocus();
        },
        child: Scaffold(
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          body: SingleChildScrollView(
            child: Center(
                child: Padding(
              padding: EdgeInsets.only(left: 20.w, right: 20.w),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 20.h,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        IconButton(
                          onPressed: () async {
                            LogoutApiService()
                                .logoutUser()
                                .then((result) async {
                              if (result == "true") {
                                TokenManager().setToken('');
                                IdManager().setId('');
                                RegionManager().setRegion('');
                                await Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => WillPopScope(
                                      onWillPop: () async {
                                        return false;
                                      },
                                      child: LoginTabbar(),
                                    ),
                                  ),
                                );
                              }
                            });
                          },
                          icon: Image.asset(
                            "assets/images/logout.png",
                            height: 20.h,
                            width: 25.w,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 80.h,
                    ),
                    Pick_photo_cin(
                      name: "assets/images/pngegg.png",
                      onImagePicked: (base64Image) {
                        base64data = 'data:image/png;base64,$base64Image';
                      },
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: <Widget>[
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    option1Selected = true;
                                    option2Selected = false;
                                    sex = "male";
                                  });
                                },
                                child: Row(
                                  children: [
                                    Radio(
                                      activeColor:
                                          Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? AppConst.slidebtnright
                                              : AppConst.text,
                                      value: true,
                                      groupValue: option1Selected,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          option1Selected = value ?? false;
                                          option2Selected = false;
                                          sex = "male";
                                        });
                                      },
                                    ),
                                    Text(
                                      _translationController
                                              .translations["pages"]
                                          ["create_profile"]["sex_male"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            width: width * .3,
                          ),
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    option1Selected = false;
                                    option2Selected = true;
                                    sex = "female";
                                  });
                                },
                                child: Row(
                                  children: [
                                    Radio(
                                      activeColor:
                                          Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? AppConst.slidebtnright
                                              : AppConst.text,
                                      value: true,
                                      groupValue: option2Selected,
                                      onChanged: (bool? value) {
                                        setState(() {
                                          option1Selected = false;
                                          option2Selected = value ?? false;
                                          sex = "female";
                                        });
                                      },
                                    ),
                                    Text(
                                      _translationController
                                              .translations["pages"]
                                          ["create_profile"]["sex_female"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["create_profile"]["first_name_required"];
                        }
                        if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                          return _translationController.translations["pages"]
                              ["create_profile"]["first_name_alphabetic"];
                        }
                        return null;
                      },
                      controller: prenom,
                      placeholder: _translationController.translations["pages"]
                          ["create_profile"]["first_name"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["create_profile"]["first_name_required"];
                        }
                        if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                          return _translationController.translations["pages"]
                              ["create_profile"]["first_name_alphabetic"];
                        }
                        return null;
                      },
                      controller: nom,
                      placeholder: _translationController.translations["pages"]
                          ["create_profile"]["last_name"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                    ),
                    SizedBox(
                      height: 15.h,
                    ),
                    CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      readOnly: true,
                      suffix: SvgPicture.asset(
                        Theme.of(context).brightness == Brightness.dark
                            ? "assets/images/calendar_dark.svg" // SVG path for dark mode
                            : "assets/images/calendar.svg", // SVG path for non-dark mode
                      ),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["create_profile"]["birth_date_required"];
                        }

                        return null;
                      },
                      onTap: () {
                        final currentDate = DateTime.now();
                        final minDate = DateTime(currentDate.year - 18,
                            currentDate.month, currentDate.day);

                        showDatePicker(
                          helpText: _translationController.translations["pages"]
                              ["signup"]["chose_date"],

                          fieldLabelText: _translationController
                              .translations["pages"]["signup"]["chose_date"],
                          context: context,
                          initialDate: minDate,
                          firstDate:
                              DateTime(1900), // Set a date far in the past
                          lastDate: minDate, // Set lastDate to minDate
                          builder: (BuildContext context, Widget? child) {
                            return Theme(
                              data: ThemeData.light().copyWith(
                                colorScheme: const ColorScheme.light().copyWith(
                                  primary: AppConst.text,
                                  onPrimary: Colors.white,
                                ),
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20.r),
                                child: child!,
                              ),
                            );
                          },
                        ).then((selectedDate) {
                          if (selectedDate != null) {
                            final formattedDate =
                                DateFormat('yy-MM-dd').format(selectedDate);
                            datenes.text = formattedDate;
                          }
                        });
                      },
                      controller: datenes,
                      placeholder: _translationController.translations["pages"]
                          ["create_profile"]["birth_date"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                    ),
                    SizedBox(height: 15.h),
                    CustomPhoneField(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      num: _translationController.translations["pages"]["login"]
                          ["gsm_number"],
                      controller: phone,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["login"]["gsm_required"];
                        }

                        // Check if the length is 9 when it doesn't start with 0
                        if (!value.startsWith('0') && value.length != 9) {
                          return _translationController.translations["pages"]
                              ["login"]["invalid_phone_number"];
                        }

                        // Check if the length is 10 when it starts with 0
                        if (value.startsWith('0') && value.length != 10) {
                          return _translationController.translations["pages"]
                              ["login"]["invalid_phone_number"];
                        }

                        return null;
                      },
                    ),
                    SizedBox(
                      height: height * .06,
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
                          } else if (state is RegGsmSuccCreateProf) {
                            //String token = TokenManager().token;
                            //regGsmRepo.sendVerificationCodeGsm(token, "phone");
                            // _blocRegGsmBloc!.add(
                            //   RegGsmVerifCodeEvent(token: token, type: "phone"),
                            // );

                            // String prefix =
                            //     Get.find<CustomPhoneController>().getPrefix();
                            // String phoneNumber = phone.text;
                            // String phoneC = '$prefix$phoneNumber';
                            // Form is valid, proceed with data processing
                            String prefix =
                                Get.find<CustomPhoneController>().getPrefix();
                            String phoneNumber = phone.text;
                            var phoneC = prefix +
                                (phoneNumber.startsWith('0')
                                    ? phoneNumber.substring(1)
                                    : phoneNumber);
                            Navigator.of(context).push(
                              MaterialPageRoute(
                                builder: (context) => MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          BlocRegGsmBloc(RegGsmRepo()),
                                    ),
                                  ],
                                  child: Verif_account_gsm(
                                      phone: phoneC, status: "yes"),
                                ),
                              ),
                            );
                          } else if (state is RegGsmCreateProfError) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                          .translations["pages"]["dashboard"]
                                      ['error_title'],
                                  // "Veuillez vérifier vos cordonnées",
                                );
                              },
                            );
                          }
                        },
                        child: Button_swipe(
                          title: _translationController.translations["pages"]
                              ["dashboard"]["confirm_date"],
                          action: () {
                            // Form is valid, proceed with data processing
                            String prefix =
                                Get.find<CustomPhoneController>().getPrefix();
                            String phoneNumber = phone.text;
                            var phoneC = prefix +
                                (phoneNumber.startsWith('0')
                                    ? phoneNumber.substring(1)
                                    : phoneNumber);

                            // String phoneNumber = phone.text;
                            // String phoneC = '$prefix$phoneNumber';
                            String token = TokenManager().token;
                            print("phone number new : ${phoneC}");

                            if (formKey.currentState!.validate()) {
                              _blocRegGsmBloc!.add(
                                RegGsmSuccCreateProfEvent(
                                  token: token,
                                  lastName: nom.text,
                                  firstName: prenom.text,
                                  birthDate: datenes.text,
                                  sex: sex.toString(),
                                  phone: phoneC,
                                  base64Image: base64data,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ),
                    SizedBox(
                      height: height * .035,
                    ),
                  ],
                ),
              ),
            )),
          ),
        ),
      ),
    );
  }
}
