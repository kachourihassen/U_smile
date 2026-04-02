// ignore_for_file: camel_case_types, must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/repo_forget_password.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_bloc.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_event.dart';
import 'package:usmile/bloc/bloc_auth/resetpassword/resetpassword_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/forget_password/verif_account_pinput_forget/pinput_account_forget.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/theme/dark_mode.dart';
import 'package:usmile/theme/light_mode.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/custom_phone_field.dart';

class forget_password_Page extends StatefulWidget {
  @override
  _forget_password_PageState createState() => _forget_password_PageState();
}

class _forget_password_PageState extends State<forget_password_Page>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TranslationController _translationController = Get.find();

  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final List<String> textContentPage1 = [
      _translationController.translations["pages"]["reset_password"]
          ["step_1_title"],
      _translationController.translations["pages"]["reset_password"]
          ["step_1_email_body"],
    ];

    final List<String> textContentPage2 = [
      _translationController.translations["pages"]["reset_password"]
          ["step_1_title"],
      _translationController.translations["pages"]["reset_password"]
          ["step_1_gsm_body"],
    ];

    return GestureDetector(
      onTap: () {
       
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(""),
          // Text(
          //   _translationController.translations["pages"]["reset_password"]
          //       ["step_1_title"],
          //   style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          //         fontSize: 16.sp,
          //       ),
          // ),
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
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 50.h),
            Center(
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/lock_dark.svg" 
                    : "assets/images/lock.svg", 
              ),
            ),
            SizedBox(height: 19.h),
            Text(
              _selectedTabIndex == 0
                  ? textContentPage1[0]
                  : textContentPage2[0],
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    fontSize: 21.sp,
                  ),
              textAlign: TextAlign.center,
            ),
            SizedBox(
              height: 12.h,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 50, right: 50),
              child: Text(
                _selectedTabIndex == 0
                    ? textContentPage1[1]
                    : textContentPage2[1],
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 12.sp,
                    ),
              ),
            ),
            SizedBox(
              height: 40.h,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 46, left: 46, right: 46),
              child: Container(
                decoration: Theme.of(context).brightness == Brightness.light
                    ? tabbarContainerLight
                    : tabbarContainerDark,
                child: TabBar(
                  dividerHeight: 0,
                  controller: _tabController,
                  indicator: Theme.of(context).tabBarTheme.indicator,
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Theme.of(context).tabBarTheme.labelColor,
                  unselectedLabelColor:
                      Theme.of(context).tabBarTheme.unselectedLabelColor,
                  tabs: [
                    Obx(() => Tab(
                          text: _translationController.translations["pages"]
                              ["login"]["with_email"],
                        )),
                    Obx(() => Tab(
                          text: _translationController.translations["pages"]
                              ["login"]["with_gsm"],
                        )),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  forget_mail_phone(
                    bal: 'email',
                  ),
                  forget_mail_phone(
                    bal: 'phone',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class forget_mail_phone extends StatefulWidget {
  forget_mail_phone({super.key, required this.bal});
  String bal;

  @override
  State<forget_mail_phone> createState() => _forget_mail_phoneState();
}

final formKey = GlobalKey<FormState>(); 
final formKeyGsm = GlobalKey<FormState>(); 
final TranslationController _translationController = Get.find();
TextEditingController phone = TextEditingController();
TextEditingController email = TextEditingController();

class _forget_mail_phoneState extends State<forget_mail_phone> {
  BlocResetPassword? _blocResetPassword;
  void initState() {
    super.initState();
    _blocResetPassword = BlocProvider.of<BlocResetPassword>(context);
  }

  @override
  Widget build(BuildContext context) {
    // var height = MediaQuery.of(context).size.height;
    // var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        child: Column(
          children: [
            widget.bal == "email"
                ? Form(
                    key: formKey,
                    child: CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      controller: email,
                      validator: ((value) {
                        if (value == null || value.isEmpty) {
                          return _translationController.translations["pages"]
                              ["login"]["email_required"];
                        }
                        // final regex = RegExp(
                        //     r'^[\w-]+(\.[\w-]+)*@([a-z0-9]+(\.[a-z0-9]+)*\.)+[a-z]{2,}$');
                        final regex = RegExp(
                            r'^[\w-]+(\.[\w-]+)*@([a-z0-9]+([^\s@]*)*\.)+[a-z]{2,}$');
                        if (!regex.hasMatch(value)) {
                          return _translationController.translations["pages"]
                              ["login"]["invalid_email"];
                        }
                        return null;
                      }),
                      keyboardType: TextInputType.emailAddress,
                      placeholder: _translationController.translations["pages"]
                          ["login"]["email_address"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                    ),
                  )
                : Form(
                    key: formKeyGsm,
                    child: CustomPhoneField(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF4E4E4E).withOpacity(0.20)
                          : AppConst.inactiveInd.withOpacity(0.62),
                      num: _translationController.translations["pages"]["login"]
                          ["gsm_number"],
                      controller: phone,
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
                    ),
                  ),
            SizedBox(
              height: 50.h,
            ),
            widget.bal == "email"
                ? BlocListener<BlocResetPassword, ResetpasswordState>(
                    listener: (context, state) {
                      if (state is ForgetPasswordEmailLoading) {
                        Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        );
                      } else if (state is ForgetPasswordEmailSuccessful) {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => MultiBlocProvider(
                              providers: [
                                BlocProvider(
                                  create: (context) =>
                                      BlocResetPassword(ForgetPassRepo()),
                                ),
                              ],
                              child: Verif_account_ForgetPassword(
                                  from: email.text, type: "email"),
                            ),
                          ),
                        );
                      } else if (state is ForgetPasswordEmailError) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                              failureMessage:
                                  _translationController.translations["pages"]
                                      ["reset_password"]["email_inexistantt"],
                            );
                          },
                        );
                      }
                    },
                    child: Button_swipe(
                      title: _translationController.translations["pages"]
                          ["reset_password"]["step_1_send_code"],
                      action: () {
                        if (formKey.currentState!.validate()) {
                          _blocResetPassword!.add(
                            ForgetPasswordEmailEvent(
                              email: email.text,
                            ),
                          );
                        }
                      },
                    ),
                  )
                : BlocListener<BlocResetPassword, ResetpasswordState>(
                    listener: (context, state) {
                      if (state is ForgetPasswordGsmLoading) {
                        Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Colors.white
                                    : AppConst.text,
                            size: 35,
                          ),
                        );
                      } else if (state is ForgetPasswordGsmSuccessful) {
                        String prefix =
                            Get.find<CustomPhoneController>().getPrefix();
                        String phoneNumber = phone.text;
                        var gsmC = prefix + phoneNumber;

                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                            builder: (context) => MultiBlocProvider(
                              providers: [
                                BlocProvider(
                                  create: (context) =>
                                      BlocResetPassword(ForgetPassRepo()),
                                ),
                              ],
                              child: Verif_account_ForgetPassword(
                                  from: gsmC, type: "phone"),
                            ),
                          ),
                        );
                      } else if (state is ForgetPasswordGsmError) {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FailureDialog(
                              failureMessage:
                                  _translationController.translations["pages"]
                                      ["reset_password"]["phone_inexistantt"],
                            );
                          },
                        );
                      }
                    },
                    child: Button_swipe(
                      title: _translationController.translations["pages"]
                          ["reset_password"]["step_1_send_code"],
                      action: () {
                        String prefix =
                            Get.find<CustomPhoneController>().getPrefix();
                        String phoneNumber = phone.text;
                        var gsmC = prefix +
                            (phoneNumber.startsWith('0')
                                ? phoneNumber.substring(1)
                                : phoneNumber);

                        print("$prefix$phoneNumber");
                        if (formKeyGsm.currentState!.validate()) {
                          _blocResetPassword!.add(
                            ForgetPasswordGsmEvent(
                              gsm: gsmC,
                            ),
                          );
                        }
                      },
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
