import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_bloc.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_event.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/bloc/bloc_user/user_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/core/widgets/custom_dialog_succes.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/profile_menu.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/widgets/button_widget.dart';

class creation_iban_bic extends StatefulWidget {
  const creation_iban_bic({Key? key}) : super(key: key);

  @override
  State<creation_iban_bic> createState() => _creation_iban_bicState();
}

class _creation_iban_bicState extends State<creation_iban_bic> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  TextEditingController iban = TextEditingController();
  TextEditingController bic = TextEditingController();
  UserBloc? _userBloc;
  ProfileibanbicBloc? _profileibanbicBloc;
  late Future<UserState> _userDataFuture;
  UserService userService = UserService();

  bool isButtonDisabled = false;

  @override
  void initState() {
    super.initState();
    _userBloc = BlocProvider.of<UserBloc>(context);
    _profileibanbicBloc = BlocProvider.of<ProfileibanbicBloc>(context);
    _userDataFuture = _fetchUserData();
    userService.getUserDetailsall().then((value) {
      var data = User.fromJson(value);
      iban.text = data.profile!.iban.toString();
      iban.text = (iban.text == "null") ? "" : iban.text;
      bic.text = data.profile!.bic.toString();
      bic.text = (bic.text == "null") ? "" : bic.text;
    });
  }

  @override
  void dispose() {
    super.dispose();
    _userBloc!.close();
    _profileibanbicBloc!.close();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        // This will dismiss the keyboard when tapped outside the TextField
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(
            _translationController.translations["pages"]["profile"]
                ["bank_details"],
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 16.sp,
                ),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          leading: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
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
        body: FutureBuilder<UserState>(
          future: _userDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                  size: 35,
                ),
              );
            } else if (snapshot.hasError) {
              return Center(
                child: Text('Error: ${snapshot.error}'),
              );
            } else if (snapshot.hasData && snapshot.data is UserSuccState) {
              //UserSuccState state = snapshot.data as UserSuccState;

              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      SizedBox(height: 35.h),
                      CustomTextform(
                        keyboardType: TextInputType.text,
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return _translationController.translations["pages"]
                                ["profile"]["iban_required"];
                          }
                          if (value.length < 16 || value.length > 34) {
                            return _translationController.translations["pages"]
                                ["profile"]["iban_lenght"];
                          }
                          if (!RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)) {
                            return _translationController.translations["pages"]
                                ["profile"]["iban_alphanumeric"];
                          }

                          String countryCode =
                              value.substring(0, 2).toUpperCase();

                          List<String> validCountryCodes = [
                            'FR',
                            'NL',
                            'BE',
                            'LT',
                            'DE',
                            'IT',
                            'ES'
                          ];

                          if (!validCountryCodes.contains(countryCode)) {
                            return "${_translationController.translations["pages"]["profile"]["iban_start_with_be"]}";
                            // : ${validCountryCodes.join(', ')
                          }

                          return null;
                        },
                        controller: iban,
                        placeholder: "IBAN",
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                      ),
                      SizedBox(height: 20.h),
                      CustomTextform(
                        keyboardType: TextInputType.text,
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        validator: (value) {
                          if (value != null &&
                              (value.length < 9 || value.length > 13)) {
                            return _translationController.translations["pages"]
                                ["profile"]["bic_length"];
                          }
                          if (value != null &&
                              !RegExp(r'^[a-zA-Z0-9]+$').hasMatch(value)) {
                            return _translationController.translations["pages"]
                                ["profile"]["bic_alphanumeric"];
                          }
                          return null;
                        },
                        controller: bic,
                        placeholder: "BIC",
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                      ),
                      SizedBox(height: 20.h),
                      BlocListener<ProfileibanbicBloc, BlocProfileState>(
                        listener: (context, state) {
                          if (state is ProfileibanbicLoading) {
                            Center(
                              child: LoadingAnimationWidget.inkDrop(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                                size: 35,
                              ),
                            );
                          } else if (state is ProfileibanbicSuccessful) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return SuccesDialog(
                                  successMessage: _translationController
                                          .translations["pages"]["profile"]
                                      ["profile_updated"],
                                  // "Profil up to date with Successful",
                                );
                              },
                            );
                            Navigator.of(context).pushReplacement(
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          UserBloc((UserService())),
                                    ),
                                  ],
                                  child: const ProfileMenu(),
                                ),
                              ),
                            );
                          } else if (state is ProfileibanbicError) {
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
                              ["profile"]["update"],
                          action: () {
                            _profileibanbicBloc!.add(
                              DoProfileibanbicEvent(
                                iban: iban.text.substring(0, 2).toUpperCase() +
                                    iban.text.substring(2),
                                bic: bic.text,
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return Center(
                child: Text('No data available'),
              );
            }
          },
        ),
      ),
    );
  }

  Future<UserState> _fetchUserData() async {
    try {
      _userBloc!.add(DogetUserEvent());
      await Future.delayed(Duration(seconds: 2));
      return _userBloc!.state;
    } catch (error) {
      throw error;
    }
  }
}
