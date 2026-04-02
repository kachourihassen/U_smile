// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/repo_auth_gsm.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/register_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_email/repo_register_email.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/register_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/register/register_gsm/repo_register_gsm.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/repo_forget_password.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/Create_profile/creation_profile_email.dart';
import 'package:usmile/pages/Profile/Create_profile/creation_profile_phone.dart';
import 'package:usmile/pages/login_reg_forgpass/forget_password/forget_password.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/registration_tabbar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_event.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_state.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_email.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput/pinput_account_gsm.dart';
import 'package:usmile/pages/login_reg_forgpass/reg_pages/verif_account_pinput_lead/pinput_account_gsm_lead.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/custom_phone_field.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class LoginGsmPage extends StatefulWidget {
  const LoginGsmPage({super.key});

  @override
  State<LoginGsmPage> createState() => _LoginGsmPageState();
}

class _LoginGsmPageState extends State<LoginGsmPage> {
  final TranslationController _translationController = Get.find();

  final TextEditingController gsm = TextEditingController();
  final TextEditingController passwordgsm = TextEditingController();
  DateTime? emailVerifiedAtmail;
  DateTime? phoneVerifiedAtmail;
  bool obscureText = true;
  final formKey = GlobalKey<FormState>(); 
  late bool switchValue = false;
  String? storedGsm = "";
  String? storedPassword = "";
  bool darkmode = false;
  BlocAuthgsmBloc? _blocAuthGsmBloc;
  void initState() {
    super.initState();
    _blocAuthGsmBloc = BlocProvider.of<BlocAuthgsmBloc>(context);
    _loadSwitchValue();
    loadCredentials();
  }

  @override
  void dispose() {
    super.dispose();
    _blocAuthGsmBloc!.close();
  }

  RegEmailRepo regEmailRepo = RegEmailRepo();
  RegGsmRepo regGsmRepo = RegGsmRepo();
  AuthRepoGsm authRepoGsm = AuthRepoGsm();
  UserService userService = UserService();
  Future<void> loadCredentials() async {
    FlutterSecureStorage storage = FlutterSecureStorage();
    Map<String, String?> credentials = await readCredentials(storage);

    storedGsm = credentials['phone'];
    storedPassword = credentials['password'];

  }

  Future<Map<String, String?>> readCredentials(
      FlutterSecureStorage storage) async {
    storedGsm = await storage.read(key: 'phone');
    storedPassword = await storage.read(key: 'password');

    return {'phone': storedGsm, 'password': storedPassword};
  }

  // function to load the switch value which will allow to show the biometrics Button
  Future<void> _loadSwitchValue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      switchValue = prefs.getBool('switchValue') ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Center(
            child: Padding(
              padding: EdgeInsets.only(left: width * .03, right: width * .03),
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
                                  ? Color(0xFF4E4E4E).withOpacity(0.20)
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
                                ? Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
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
                        controller: passwordgsm,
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
                      height: 13.h,
                    ),
                    Align(
                      alignment: Alignment.topRight,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                            create: (context) =>
                                                BlocResetPassword(
                                                    ForgetPassRepo()))
                                      ],
                                      child: forget_password_Page(),
                                    )),
                          );
                        },
                        child: Obx(() => Text(
                              _translationController.translations["pages"]
                                  ["login"]["forgot_password"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    fontSize: 11.sp,
                                  ),
                            )),
                      ),
                    ),
                    SizedBox(height: 85.h),
                    Center(
                      child: BlocListener<BlocAuthgsmBloc, BlocAuthGsmState>(
                        listener: (context, state) {
                          if (state is AuthGsmLoading) {
                            Center(
                              child: LoadingAnimationWidget.inkDrop(
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                                size: 35,
                              ),
                            );
                          } else if (state is AuthGsmSuccessful) {
                            String prefix =
                                Get.find<CustomPhoneController>().getPrefix();
                            String phoneNumber = gsm.text;
                            var gsmC = prefix + phoneNumber;
                            if (gsmC == "") {
                              gsmC = storedGsm?.toString() ?? '';
                            }

                            if (passwordgsm.text == "") {
                              passwordgsm.text =
                                  storedPassword?.toString() ?? '';
                            }
                            ////////
                            userService.getUserDetailsall().then((value) {
                              String token = TokenManager().token;
                              var data = User.fromJson(value);
                              if (data.email != null &&
                                  data.emailVerifiedAt == null &&
                                  data.phone == null &&
                                  data.phoneVerifiedAt == null) {
                                regEmailRepo.sendVerificationCode(
                                    token, 'email');
                                return Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                BlocRegEmailBloc(
                                                    RegEmailRepo()),
                                          ),
                                        ],
                                        child: Verif_account_email(
                                            emailfrom: data.email,
                                            status: "not")),
                                  ),
                                );
                              } else if (data.phone != null &&
                                  data.phoneVerifiedAt == null &&
                                  data.email == null &&
                                  data.emailVerifiedAt == null) {
                                regGsmRepo.sendVerificationCodeGsm(
                                    token, "phone");
                                return Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                BlocRegGsmBloc(RegGsmRepo()),
                                          ),
                                        ],
                                        child: Verif_account_gsm(
                                            phone: data.phone, status: "not")),
                                  ),
                                );
                              } else if (data.email != null &&
                                  data.emailVerifiedAt != null &&
                                  data.phone == null &&
                                  data.phoneVerifiedAt == null) {
                                return Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                          create: (context) =>
                                              BlocRegGsmBloc(RegGsmRepo()),
                                        ),
                                      ],
                                      child: creation_profile_gsm(
                                        email: data.email,
                                      ),
                                    ),
                                  ),
                                );
                              } else if (data.phone != null &&
                                  data.phoneVerifiedAt != null &&
                                  data.email == null &&
                                  data.emailVerifiedAt == null) {
                                return Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                          create: (context) =>
                                              BlocRegEmailBloc(RegEmailRepo()),
                                        ),
                                      ],
                                      child: creation_profile_email(
                                        phone: data.phone,
                                      ),
                                    ),
                                  ),
                                );
                              } else if (data.email != null &&
                                  data.emailVerifiedAt != null &&
                                  data.phone != null &&
                                  data.phoneVerifiedAt == null) {
                                regGsmRepo.sendVerificationCodeGsm(
                                    token, "phone");
                                return Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                BlocRegGsmBloc(RegGsmRepo()),
                                          ),
                                        ],
                                        child: Verif_account_gsm(
                                            phone: data.phone, status: "yes")),
                                  ),
                                );
                              } else if (data.phone != null &&
                                  data.phoneVerifiedAt != null &&
                                  data.email != null &&
                                  data.emailVerifiedAt == null) {
                                regEmailRepo.sendVerificationCode(
                                    token, 'email');
                                return Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                BlocRegEmailBloc(
                                                    RegEmailRepo()),
                                          ),
                                        ],
                                        child: Verif_account_email(
                                            emailfrom: data.email,
                                            status: "yes")),
                                  ),
                                );
                              } else if (data.phone != null &&
                                  data.phoneVerifiedAt == null &&
                                  data.email != null &&
                                  data.emailVerifiedAt == null) {
                                regGsmRepo.sendVerificationCodeGsm(
                                    token, "phone");
                                return Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                BlocRegGsmBloc(RegGsmRepo()),
                                          ),
                                        ],
                                        child: Verif_account_gsm_lead(
                                            email: data.email,
                                            phone: data.phone,
                                            status: "yes")),
                                  ),
                                );
                              } else if (data.email != null &&
                                  data.emailVerifiedAt != null &&
                                  data.phone != null &&
                                  data.phoneVerifiedAt != null) {
                                return Navigator.of(context).pushReplacement(
                                  MaterialPageRoute(
                                    builder: (context) => MultiBlocProvider(
                                      providers: [
                                        BlocProvider(
                                          create: (context) =>
                                              DashbordBloc((DashRepo())),
                                        ),
                                        BlocProvider(
                                          create: (context) =>
                                              BalenceDashbordBloc((DashRepo())),
                                        ),
                                        BlocProvider(
                                          create: (context) =>
                                              LeadfieulleBloc((DashRepo())),
                                        ),
                                        BlocProvider(
                                          create: (context) =>
                                              UserBloc((UserService())),
                                        ),
                                      ],
                                      child: const Dashbord(),
                                    ),
                                  ),
                                );
                              }
                            });
                          }
                          /////////
                          else if (state is AuthGsmError) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                          .translations["pages"]["login"]
                                      ['error_login'],                                );
                              },
                            );
                          }
                        },
                        child: Obx(() => Button_swipe(
                              title: _translationController
                                  .translations["pages"]["login"]["login"],
                              action: () {
                                String prefix =
                                    Get.find<CustomPhoneController>()
                                        .getPrefix();

                                String phoneNumber = gsm.text;
                                var gsmC = prefix +
                                    (phoneNumber.startsWith('0')
                                        ? phoneNumber.substring(1)
                                        : phoneNumber);

                                print(gsmC);
                                if (formKey.currentState!.validate()) {
                                  _blocAuthGsmBloc!.add(
                                    LoginGsmEvent(
                                        gsm: gsmC, password: passwordgsm.text),
                                  );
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
                                              .translations["pages"]["login"]
                                          ["create_new_account"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 11.sp,
                                          )),
                                  TextSpan(
                                    text:
                                        " ${_translationController.translations["pages"]["signup"]["register"]}",
                                    style: TextStyle(
                                        fontFamily: 'Montserrat',
                                        color: AppConst.logintext,
                                        fontSize: 11.sp),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                              builder: (context) =>
                                                  RegistrationTabbar()),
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
}
