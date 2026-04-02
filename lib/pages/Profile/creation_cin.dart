import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_bloc.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_event.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/core/widgets/custom_dialog_succes.dart';
import 'package:usmile/pages/Profile/profile_menu.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/widgets/Pick-photo_profil.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';

import '../../internationalization/translation_controller.dart';

class creation_cin extends StatefulWidget {
  const creation_cin({super.key});

  @override
  State<creation_cin> createState() => _creation_cinState();
}

String? base64data;
String? base64data1;
String? base64data2;
var darkmode = false;
bool cinval = false;

class _creation_cinState extends State<creation_cin> {
  UserBloc? _userBloc;
  ProfilecinBloc? _profilecinBloc;

  @override
  void initState() {
    super.initState();
    _userBloc = BlocProvider.of<UserBloc>(context);
    _userBloc!.add(DogetUserEvent());
    _profilecinBloc = BlocProvider.of<ProfilecinBloc>(context);
  }

  @override
  void dispose() {
    super.dispose();
    _userBloc!.close();
    _profilecinBloc!.close();
  }

  TextEditingController cin = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final TranslationController _translationController =
        Get.put(TranslationController());
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(
            _translationController.translations["pages"]["profile"]
                ["id_information"],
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 53.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Column(
                    children: [
                      Pick_photo_cin(
                        name: "assets/images/vector.png",
                        onImagePicked: (base64Image) {
                          base64data = 'data:image/jpeg;base64,$base64Image';
                        },
                      ),
                      SizedBox(
                        height: height * .0375,
                      ),
                      Text(
                        _translationController.translations["pages"]
                            ["create_profile"]["id_recto"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.sp,
                            ),
                      )
                    ],
                  ),
                  SizedBox(
                    width: width * .04,
                  ),
                  Column(
                    children: [
                      Pick_photo_cin(
                        name: "assets/images/vector.png",
                        onImagePicked: (base64Image1) {
                          base64data1 = 'data:image/jpeg;base64,$base64Image1';
                        },
                      ),
                      SizedBox(
                        height: height * .03,
                      ),
                      Text(
                        _translationController.translations["pages"]
                            ["create_profile"]["id_verso"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.sp,
                            ),
                      )
                    ],
                  ),
                ],
              ),
              SizedBox(
                height: height * .03,
              ),
              Column(
                children: [
                  Pick_photo_cin(
                    name: "assets/images/camera.png",
                    onImagePicked: (base64Image2) {
                      base64data2 = 'data:image/jpeg;base64,$base64Image2';
                    },
                  ),
                  SizedBox(
                    height: height * .03,
                  ),
                  Text(
                    _translationController.translations["pages"]
                        ["create_profile"]["selfie"],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14.sp,
                        ),
                  )
                ],
              ),
              SizedBox(
                height: height * .022,
              ),
              // Text(
              //   "Prenez un selfie en tenant la fin dans la main",
              //   style: TextStyle(fontSize: height * .014),
              // ),
              SizedBox(
                height: height * .03,
              ),
              cinval == true
                  ? Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.w),
                      child: CustomTextform(
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        readOnly: false,
                        keyboardType: TextInputType.number,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return _translationController.translations["pages"]
                                ["wcd"]["id_number_req"];
                          } else {
                            if (value.length < 4 || value.length > 30) {
                              return _translationController
                                      .translations["pages"]["create_profile"]
                                  ["identity_number_length"];
                            } else if (!RegExp(r'^[a-zA-Z0-9]+$')
                                .hasMatch(value)) {
                              return _translationController
                                      .translations["pages"]["create_profile"]
                                  ["identity_number_alphanumeric"];
                            }
                          }

                          return null;
                        },
                        controller: cin,
                        placeholder:
                            _translationController.translations["pages"]
                                ["create_profile"]["id_number"],
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                      ),
                    )
                  : SizedBox(),
              SizedBox(
                height: height * .12,
              ),
              Center(
                child: BlocListener<ProfilecinBloc, BlocProfileState>(
                  listener: (context, state) {
                    if (state is ProfilecinLoading) {
                      Center(
                        child: LoadingAnimationWidget.inkDrop(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppConst.text,
                          size: 35,
                        ),
                      );
                    } else if (state is ProfilecinSuccessful) {
                      CinManager().setCin('your_cin_here');
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return SuccesDialog(
                            successMessage:
                                _translationController.translations["pages"]
                                    ["profile"]["profile_updated"],
                            // "Profil up to date with Successful ",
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
                                create: (context) => UserBloc((UserService())),
                              ),
                            ],
                            child: const ProfileMenu(),
                          ),
                        ),
                      );
                    } else if (state is ProfilecinError) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return FailureDialog(
                            failureMessage: _translationController
                                .translations["pages"]["profile"]['error_mrz'],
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
                      print(base64data);

                      setState(() {
                        (base64data != null &&
                                base64data1 != null &&
                                base64data2 != null)
                            ? cinval = true
                            : cinval = false;
                      });
                      print("cinnnnnnnnnnnnnnn ${cin.text}");
                      cin.text != ""
                          ? _profilecinBloc!.add(
                              DoProfilecinEvent(
                                cinRectoImageBase64: base64data,
                                cinVersoImageBase64: base64data1,
                                selfieImageBase64: base64data2,
                                cin: cin.text.toString(),
                              ),
                            )
                          : showDialog(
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
                    },
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
