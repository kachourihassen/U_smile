import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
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
import 'package:usmile/widgets/tokenmanager.dart';

class CreationNomPrenom extends StatefulWidget {
  const CreationNomPrenom({super.key});

  @override
  State<CreationNomPrenom> createState() => _CreationNomPrenomState();
}

class _CreationNomPrenomState extends State<CreationNomPrenom> {
  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController date = TextEditingController();
  TextEditingController phone = TextEditingController();
  TextEditingController email = TextEditingController();
  final TranslationController _translationController =
      Get.put(TranslationController());
  String? sex;
  bool option1Selected = false;
  bool option2Selected = false;
  UserBloc? _userBloc;
  ProfileBloc? _profileBloc;
  String? emaildata = "";
  String? phonedata = "";
  String? nomdata = "";
  String? prenomdata = "";
  String? dndata = "";
  String? sexhumain = "";
  String? datasex = "";
  late Future<UserState> _userDataFuture;
  UserService userService = UserService();
  @override
  void initState() {
    super.initState();
    _userBloc = BlocProvider.of<UserBloc>(context);
    _profileBloc = BlocProvider.of<ProfileBloc>(context);
    _userDataFuture = _fetchUserData();
    data();
  }

  void data() async {
    await EmailManager().loadEmail();
    emaildata = EmailManager().email;
    await PhoneManager().loadPhone();
    phonedata = PhoneManager().phone;
    userService.getUserDetailsall().then((value) {
      var data = User.fromJson(value);
      prenom.text = data.profile!.firstName.toString();
      prenom.text = (prenom.text == "null") ? "" : prenom.text;
      nom.text = data.profile!.lastName.toString();
      nom.text = (nom.text == "null") ? "" : nom.text;
      dndata = data.profile!.birthDate.toString();
      date.text = DateFormat('yyyy-MM-dd').format(DateTime.parse(dndata!));
    });
  }

  @override
  Widget build(BuildContext context) {
    userService.getUserDetailsall().then((value) {
      var data = User.fromJson(value);
      sex = data.profile!.sex;
    });
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Obx(() => Text(
              _translationController.translations["pages"]["profile"]
                  ['personnel_info'],
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 16.sp,
                  ),
            )),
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
                  ? "assets/images/backbtn_dark.svg" // SVG path for dark mode
                  : "assets/images/backbtn.svg", // SVG path for non-dark mode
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
            //sexhumain = state.user.profile!.sex.toString();

            return SingleChildScrollView(
              child: Column(
                children: [
                  Center(
                    child: BlocConsumer<UserBloc, UserState>(
                      builder: (context, state) {
                        return Form(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: <Widget>[
                              SizedBox(height: 27.h),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 30.w),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: <Widget>[
                                    Row(
                                      children: [
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              sex =
                                                  'male'; // Set the value to the selected value
                                              sexhumain = 'male';
                                            });
                                          },
                                          child: Row(
                                            children: [
                                              Radio(
                                                activeColor: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? AppConst.slidebtnright
                                                    : AppConst.text,
                                                value:
                                                    'male', // Use a dynamic value
                                                groupValue: sex,
                                                onChanged: (value) {
                                                  setState(() {
                                                    sex =
                                                        'male'; // Set the value to the selected value
                                                    sexhumain = 'male';
                                                  });
                                                },
                                              ),
                                              Text(
                                                  _translationController
                                                                  .translations[
                                                              "pages"]
                                                          ["create_profile"]
                                                      ["sex_male"],
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.copyWith(
                                                        fontSize: 14.sp,
                                                      ))
                                            ],
                                          ),
                                        ),
                                        SizedBox(
                                          width: 80.w,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            setState(() {
                                              sex =
                                                  'female'; // Set the value to the selected value
                                              sexhumain = 'female';
                                            });
                                          },
                                          child: Row(
                                            children: [
                                              Radio(
                                                activeColor: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? AppConst.slidebtnright
                                                    : AppConst.text,
                                                value:
                                                    'female', // Use a dynamic value
                                                groupValue: sex,
                                                onChanged: (value) {
                                                  setState(() {
                                                    sex =
                                                        'female'; // Set the value to the selected value
                                                    sexhumain = 'female';
                                                  });
                                                },
                                              ),
                                              Text(
                                                  _translationController
                                                                  .translations[
                                                              "pages"]
                                                          ["create_profile"]
                                                      ["sex_female"],
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.copyWith(
                                                        fontSize: 14.sp,
                                                      ))
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                height: 30.h,
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 15.w),
                                child: Column(
                                  children: [
                                    CustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color(0xFF4E4E4E)
                                              .withOpacity(0.20)
                                          : AppConst.inactiveInd
                                              .withOpacity(0.62),
                                      keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["first_name_required"];
                                        }
                                        if (!RegExp(r'^[a-zA-Z]+$')
                                            .hasMatch(value)) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["first_name_alphabetic"];
                                        }
                                        return null;
                                      },
                                      controller: prenom,
                                      placeholder: prenomdata.toString(),
                                      iconPath: Theme.of(context).brightness ==
                                              Brightness.light
                                          ? "assets/images/smile.svg"
                                          : "assets/images/smile_dark.svg",
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    CustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color(0xFF4E4E4E)
                                              .withOpacity(0.20)
                                          : AppConst.inactiveInd
                                              .withOpacity(0.62),
                                      keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["first_name_required"];
                                        }
                                        if (!RegExp(r'^[a-zA-Z]+$')
                                            .hasMatch(value)) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["first_name_alphabetic"];
                                        }
                                        return null;
                                      },
                                      controller: nom,
                                      placeholder: nomdata.toString(),
                                      iconPath: Theme.of(context).brightness ==
                                              Brightness.light
                                          ? "assets/images/smile.svg"
                                          : "assets/images/smile_dark.svg",
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    CustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color(0xFF4E4E4E)
                                              .withOpacity(0.20)
                                          : AppConst.inactiveInd
                                              .withOpacity(0.62),
                                      readOnly: true,
                                      onTap: () {
                                        final currentDate = DateTime.now();
                                        final minDate = DateTime(
                                            currentDate.year - 18,
                                            currentDate.month,
                                            currentDate.day);

                                        showDatePicker(
                                          helpText: _translationController
                                                  .translations["pages"]
                                              ["signup"]["chose_date"],

                                          fieldLabelText: _translationController
                                                  .translations["pages"]
                                              ["signup"]["chose_date"],
                                          context: context,
                                          initialDate: minDate,
                                          firstDate: DateTime(
                                              1900), // Set a date far in the past
                                          lastDate:
                                              minDate, // Set lastDate to minDate
                                          builder: (BuildContext context,
                                              Widget? child) {
                                            return Theme(
                                              data: ThemeData.light().copyWith(
                                                colorScheme:
                                                    const ColorScheme.light()
                                                        .copyWith(
                                                  primary: AppConst.text,
                                                  onPrimary: Colors.white,
                                                ),
                                              ),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(20.r),
                                                child: child!,
                                              ),
                                            );
                                          },
                                        ).then((selectedDate) {
                                          if (selectedDate != null) {
                                            final formattedDate =
                                                DateFormat('yy-MM-dd')
                                                    .format(selectedDate);
                                            date.text = formattedDate;
                                          }
                                        });
                                      },
                                      suffix: SvgPicture.asset(
                                        Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? "assets/images/calendar_dark.svg" // SVG path for dark mode
                                            : "assets/images/calendar.svg", // SVG path for non-dark mode
                                      ),
                                      keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["birth_date_required"];
                                        }

                                        return null;
                                      },
                                      controller: date,
                                      placeholder: dndata.toString(),
                                      iconPath: Theme.of(context).brightness ==
                                              Brightness.light
                                          ? "assets/images/smile.svg"
                                          : "assets/images/smile_dark.svg",
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    ReadOnlyCustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color.fromARGB(
                                                  255, 94, 94, 94)
                                              .withOpacity(0.4)
                                          : const Color.fromARGB(
                                              255, 201, 198, 198),
                                      placeholder: phonedata
                                              .toString()
                                              .startsWith('0032')
                                          ? phonedata.toString().substring(4)
                                          : phonedata
                                                  .toString()
                                                  .startsWith('001')
                                              ? phonedata
                                                  .toString()
                                                  .substring(3)
                                              : phonedata.toString(),
                                      iconPath: phonedata
                                              .toString()
                                              .startsWith('0032')
                                          ? 'assets/images/belgium_flag.svg'
                                          : 'assets/images/belgium_flag.svg', // Replace with the path to the other SVG image
                                    ),
                                    SizedBox(
                                      height: 20.h,
                                    ),
                                    ReadOnlyCustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color.fromARGB(
                                                  255, 94, 94, 94)
                                              .withOpacity(0.4)
                                          : const Color.fromARGB(
                                              255, 201, 198, 198),
                                      placeholder: emaildata.toString(),
                                      iconPath: Theme.of(context).brightness ==
                                              Brightness.light
                                          ? "assets/images/smile.svg"
                                          : "assets/images/smile_dark.svg",
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(height: 20.h),
                            ],
                          ),
                        );
                      },
                      listener: (context, state) {
                        Container();
                      },
                    ),
                  ),
                  Center(
                    child: BlocListener<ProfileBloc, BlocProfileState>(
                      listener: (context, state) {
                        if (state is ProfileLoading) {
                          Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                              size: 35,
                            ),
                          );
                        } else if (state is ProfileSuccessful) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return SuccesDialog(
                                successMessage:
                                    _translationController.translations["pages"]
                                        ["profile"]["profile_updated"],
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
                        } else if (state is ProfileError) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                failureMessage:
                                    _translationController.translations["pages"]
                                        ["dashboard"]['error_title'],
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
                          sexhumain != "" && sexhumain != sex
                              ? datasex = sexhumain
                              : datasex = sex;

                          _profileBloc!.add(
                            DoProfileEvent(
                              lastName: nom.text,
                              firstName: prenom.text,
                              birthDate: date.text,
                              sex: datasex,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            );
          } else {
            return const Center(
              child: Text('No data available'),
            );
          }
        },
      ),
    );
  }

  Future<UserState> _fetchUserData() async {
    try {
      _userBloc!.add(DogetUserEvent());
      await Future.delayed(const Duration(seconds: 2));
      return _userBloc!.state;
    } catch (error) {
      throw error;
    }
  }
}
