import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/bloc_auth_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/repo_auth_gsm.dart';
import 'package:usmile/bloc/general_conditions/general_conditions_controller.dart';
import 'package:usmile/bloc/privacy_policy/privacy_policy_controller.dart';
import 'package:usmile/bloc/userLanguage/update_user_lang.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_page_gsm.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_page_mail.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/tabbar_controller.dart';
import 'package:usmile/pages/welcome_call_digital/contract_type.dart';
import 'package:usmile/theme/dark_mode.dart';
import 'package:usmile/theme/light_mode.dart';
import 'package:usmile/widgets/language_bottom_sheet.dart';

class LoginTabbar extends StatefulWidget {
  LoginTabbar({super.key});

  @override
  State<LoginTabbar> createState() => _LoginTabbarState();
}

class _LoginTabbarState extends State<LoginTabbar> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  final GeneralConditionsController _controller =
      Get.put(GeneralConditionsController());
  final PrivacyPolicyController _privacyPolicy =
      Get.put(PrivacyPolicyController());
  UpdateUserLanguage updateUserLanguage = UpdateUserLanguage();

  final LogintabController controller = Get.put(LogintabController());
  bool isChecked = false;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: new WillPopScope(
      onWillPop: () async => false,
        child: Scaffold(
          backgroundColor: Theme.of(context).colorScheme.background,
          appBar: AppBar(
            automaticallyImplyLeading: false,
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
                          _controller.fetchGeneralConditions('en');
                          _privacyPolicy.fetchPrivacyPolicy('en');
                          updateUserLanguage.updateUserLanguage(3);
                          setCurrentLocal(2);
                          updateLanguagePreference("en");
                        },
                        onTapFr: () {
                        
                          _translationController.changeLanguage('fr');
                          _controller.fetchGeneralConditions('fr');
                          _privacyPolicy.fetchPrivacyPolicy('fr');
                          updateUserLanguage.updateUserLanguage(1);
                          setCurrentLocal(0);
                          updateLanguagePreference("fr");
                        },
                        onTapNl: () {
                         
                          _translationController.changeLanguage('nl');
                          _controller.fetchGeneralConditions('nl');
                          _privacyPolicy.fetchPrivacyPolicy('nl');
                          updateUserLanguage.updateUserLanguage(2);
                          setCurrentLocal(1);
                          updateLanguagePreference("nl");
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
            title: TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Contract_Type()),
                );
              },
              child: Obx(() => Text(
                    _translationController.translations["pages"]["login"]
                        ["verif_contract"],
                    style: TextStyle(
                        fontFamily: "Montserrat",
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : Color(0xff0E0867)),
                  )),
            ),
            centerTitle: true,
            elevation: 0,
            backgroundColor:
                Theme.of(context).colorScheme.background.withOpacity(1),
            //  leading: ,
            actions: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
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
                      value: AdaptiveTheme.of(context).mode ==
                          AdaptiveThemeMode.dark,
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
            ],
          ),
          body: Padding(
            padding:
                EdgeInsets.only(left: 21.w, right: 21.w, top: 20.h, bottom: 20.h),
            child: Column(
              children: [
                Center(
                  child: SvgPicture.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/u_log_dark.svg"
                        : "assets/images/u_log_white.svg",
                    height: 60.h,
                    width: 60.w,
                  ),
                ),
                SizedBox(
                  height: 20.h,
                ),
                Center(
                    child: Obx(() => Text(
                          _translationController.translations["pages"]["login"]
                              ["login"],
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                fontSize: 21.sp,
                              ),
                        ))),
                SizedBox(height: 12.h),
                Center(
                  child: Obx(() {
                    return Text(
                      controller.isEmailTabSelected.value
                          ? _translationController.translations["pages"]["login"]
                              ["use_my_email"]
                          : _translationController.translations["pages"]["login"]
                              ["use_my_gsm"],
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 12.sp,
                          ),
                    );
                  }),
                ),
                SizedBox(height: 25.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Container(
                    decoration: Theme.of(context).brightness == Brightness.light
                        ? tabbarContainerLight
                        : tabbarContainerDark,
                    child: TabBar(
                      controller: controller.tabController,
                      dividerHeight: 0,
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
                SizedBox(height: 10.h),
                Expanded(
                  child: TabBarView(
                    physics: const BouncingScrollPhysics(),
                    controller: controller.tabController,
                    children: [
                      MultiBlocProvider(providers: [
                        BlocProvider(
                            create: (context) => BlocAuthBloc(AuthRepo()))
                      ], child: LoginMailPage()),
                      MultiBlocProvider(
                        providers: [
                          BlocProvider(
                              create: (context) => BlocAuthgsmBloc(AuthRepoGsm()))
                        ],
                        child: LoginGsmPage(),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

