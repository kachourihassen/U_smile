// ignore_for_file: use_key_in_widget_constructors, prefer_const_declarations

import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_auth/Logout/logout_user_repo.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
// import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
// import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_rates/bloc_rates_bloc.dart';
import 'package:usmile/bloc/bloc_rates/repo_rates.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/notifications/add_device_token_repo.dart';
import 'package:usmile/bloc/privacy_policy/privacy_policy_controller.dart';
import 'package:usmile/bloc/userLanguage/update_user_lang.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Profile/profile_menu.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/echange/echange_rates.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/menu_widget/side_menu/button_widget.dart';
import 'package:usmile/pages/parrinage/invite_user_app.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import 'package:fancy_flutter_dialog/fancy_flutter_dialog.dart';

import '../../../bloc/bloc_dash/dashbord_bloc.dart';
import '../../../bloc/general_conditions/general_conditions_controller.dart';

class NavigationDrawerWidget extends StatefulWidget {
  @override
  State<NavigationDrawerWidget> createState() => _NavigationDrawerWidgetState();
}

class _NavigationDrawerWidgetState extends State<NavigationDrawerWidget> {
  final padding = const EdgeInsets.symmetric(horizontal: 20);
  bool darkmode = false;
  String namedata = "";
  String imagedata = "";
  @override
  void initState() {
    super.initState();
    data();
  }

  void data() async {
    await NameuserManager().loadNameuser();
    namedata = NameuserManager().nameuser;
    await ImageManager().loadImage();
    imagedata = ImageManager().image;
  }

  final GeneralConditionsController _controller =
      Get.put(GeneralConditionsController());
  final PrivacyPolicyController _privacyPolicy =
      Get.put(PrivacyPolicyController());
  UpdateUserLanguage updateUserLanguage = UpdateUserLanguage();
  DeleteDeviceFCMToken deleteDeviceFCMToken = DeleteDeviceFCMToken();

  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    void handleTileTap(String languageCode) {
      print(languageCode);
    }

    namedata = NameuserManager().nameuser;
    imagedata = ImageManager().image;
    return ClipRRect(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(32.r), 
        bottomRight: Radius.circular(32.r), 
      ),
      child: Drawer(
        child: Material(
          color: Theme.of(context).colorScheme.background,
          child: ListView(
            children: <Widget>[
              buildHeader(urlImage: imagedata, name: namedata, onClicked: () {}
                  
                  ),
              Center(
                child: SizedBox(
                  width: 220.w,
                  child: Divider(
                    thickness: 1,
                    color: Theme.of(context).brightness == Brightness.light
                        ? AppConst.text.withOpacity(0.28)
                        : Colors.white,
                  ),
                ),
              ),
              Container(
                padding: padding,
                child: Column(
                  children: [
                    const SizedBox(height: 24),
                    buildMenuItem(
                      text: _translationController.translations["pages"]
                          ["profile"]["my_profile"],
                      icon: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/profil_icon.svg"
                          : "assets/images/profil_icon_dark.svg",
                      onClicked: () => Navigator.of(context).push(
                        PageRouteBuilder(
                          pageBuilder:
                              (context, animation, secondaryAnimation) =>
                                  MultiBlocProvider(providers: [
                            BlocProvider(
                              create: (context) => UserBloc((UserService())),
                            ),
                          ], child: const ProfileMenu()),
                        ),
                      ),
                    ),
                    ExpansionTile(
                      trailing: Icon(
                        Icons.expand_more,
                        color: Theme.of(context).brightness == Brightness.light
                            ? AppConst.text.withOpacity(0.28)
                            : Colors.white,
                      ),
                      title: Row(
                        children: [
                          SvgPicture.asset(
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/change_lang.svg"
                                : "assets/images/change_lang_dark.svg",
                          ),
                          SizedBox(width: 20.w),
                          Text(
                            _translationController.translations["pages"]
                                ["dashboard"]["change_language"],
                          
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          ),
                        ],
                      ),
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: 14.w),
                          child: Obx(() => ListTile(
                                leading: SvgPicture.asset(
                                  "assets/images/france_flag.svg",
                                  height: 20.h,
                                  width: 20.w,
                                ),
                                title: Text(
                                  _translationController.translations["pages"]
                                      ["translations"]["french"],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                                onTap: () {
                                  handleTileTap(
                                      'fr'); 
                                  _translationController.changeLanguage('fr');
                                  _controller.fetchGeneralConditions('fr');
                                  _privacyPolicy.fetchPrivacyPolicy('fr');
                                  updateUserLanguage.updateUserLanguage(1);
                                  setCurrentLocal(0);
                                  updateLanguagePreference("fr");

                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                DashbordBloc((DashRepo())),
                                          ),
                                          BlocProvider(
                                            create: (context) =>
                                                BalenceDashbordBloc(
                                                    (DashRepo())),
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
                                },
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 14.w),
                          child: Obx(() => ListTile(
                                leading: SvgPicture.asset(
                                  "assets/images/belgium_flag.svg",
                                  height: 20.h,
                                  width: 20.w,
                                ),
                                title: Text(
                                  _translationController.translations["pages"]
                                      ["translations"]["dutch"],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                                onTap: () {
                                  handleTileTap('nl');
                                  _translationController.changeLanguage('nl');
                                  _controller.fetchGeneralConditions('nl');
                                  _privacyPolicy.fetchPrivacyPolicy('nl');
                                  updateUserLanguage.updateUserLanguage(2);
                                  setCurrentLocal(1);
                                  updateLanguagePreference("nl");
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                DashbordBloc((DashRepo())),
                                          ),
                                          BlocProvider(
                                            create: (context) =>
                                                BalenceDashbordBloc(
                                                    (DashRepo())),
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
                                },
                              )),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 14.w),
                          child: Obx(() => ListTile(
                                leading: SvgPicture.asset(
                                  "assets/images/united_states_flag.svg",
                                  height: 20.h,
                                  width: 20.w,
                                ),
                                title: Text(
                                  _translationController.translations["pages"]
                                      ["translations"]["english"],
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                                onTap: () {
                                  handleTileTap('en');
                                  _translationController.changeLanguage('en');
                                  _controller.fetchGeneralConditions('en');
                                  _privacyPolicy.fetchPrivacyPolicy('en');
                                  updateUserLanguage.updateUserLanguage(3);
                                  setCurrentLocal(2);
                                  updateLanguagePreference("en");
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => MultiBlocProvider(
                                        providers: [
                                          BlocProvider(
                                            create: (context) =>
                                                DashbordBloc((DashRepo())),
                                          ),
                                          BlocProvider(
                                            create: (context) =>
                                                BalenceDashbordBloc(
                                                    (DashRepo())),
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
                                },
                              )),
                        ),
                      ],
                    ),
                    buildMenuItem(
                      text: _translationController.translations["pages"]
                          ["referral"]["refer_friend"],
                      icon: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/parrainage_icon.svg"
                          : "assets/images/parrainage_icon_dark.svg",
                      onClicked: () => Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (context) => const Parrinage_ios()),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    buildMenuItem(
                      text: _translationController.translations["pages"]
                          ["dashboard"]["ucoins_exchange_rate"],
                      icon: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/taux_icon.svg"
                          : "assets/images/taux_icon_dark.svg",
                      onClicked: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => MultiBlocProvider(
                            providers: [
                              BlocProvider(
                                create: (context) => BlocRatesBloc(
                                    (CurrencyExchangeHistoryApiService())),
                              ),
                            ],
                            child: const echange_rates(),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 14.h),
                    buildMenuItem(
                      text: _translationController.translations["pages"]
                              ["dashboard"]["app_user"] ??
                          "App user",
                      icon: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/qr_code.svg"
                          : "assets/images/qr_code_dark.svg",
                      onClicked: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const Invite_user_app(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Center(
                      child: SizedBox(
                        width: 220.w,
                        child: Divider(
                          thickness: 1,
                          color:
                              Theme.of(context).brightness == Brightness.light
                                  ? AppConst.text.withOpacity(0.28)
                                  : Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 24.h),
                    ListTile(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 16.0),
                      title: Text(
                        Theme.of(context).brightness == Brightness.light
                            ? _translationController.translations["pages"]
                                ["dashboard"]["light_mode"]
                            : _translationController.translations["pages"]
                                ["dashboard"]["dark_mode"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 14.sp,
                            ),
                      ),
                      leading: Icon(
                        AdaptiveTheme.of(context).mode == AdaptiveThemeMode.dark
                            ? CupertinoIcons.moon_fill
                            : CupertinoIcons.sun_max_fill,
                        color: AdaptiveTheme.of(context).mode ==
                                AdaptiveThemeMode.dark
                            ? Colors.white
                            : AppConst.text,
                      ),
                      trailing: Transform.scale(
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
                    ),
                    SizedBox(height: 16.h),
                    buildMenuItem(
                      text: _translationController.translations["pages"]
                          ["dashboard"]["logout"],
                      icon: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/logout_icon.svg"
                          : "assets/images/logout_icon_dark.svg",
                      onClicked: () {
                        showDialog(
                          context: context,
                          builder: (BuildContext context) {
                            return FancyAlertDialog(
                              title:
                                  "${_translationController.translations["pages"]["dashboard"]["logout"]}?",
                              backgroundColor: Color(0xFF303F9F),
                              message: "",
                              negativeBtnText:
                                  _translationController.translations["pages"]
                                      ["create_profile"]["cancel"],
                              positiveBtnBackground: Color(0xFFFF4081),
                              positiveBtnText: _translationController
                                  .translations["pages"]["login"]["yes"],
                              negativeBtnBackground: Color(0xFFA9A7A8),
                              onPositiveClicked: () async {
                                await DeleteDeviceFCMToken.deleteFCMToken();
                                LogoutApiService()
                                    .logoutUser()
                                    .then((result) async {
                                  if (result == "true") {
                                    TokenManager().setToken('');
                                    IdManager().setId('');
                                    RegionManager().setRegion('');
                                    CinManager().setCin('');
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
                              onNegativeClicked: () {
                                Navigator.pop(context);
                              },
                            );
                          },
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildHeader({
    required String urlImage,
    required String name,
    required VoidCallback onClicked,
  }) =>
      GestureDetector(
        onTap: onClicked,
        child: Container(
          padding: padding.add(const EdgeInsets.symmetric(vertical: 20)),
          child: Row(
            children: [
              Container(
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppConst.text,
                      width: 2,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 22,
                    child: CachedNetworkImage(
                      imageUrl: urlImage,
                      imageBuilder: (context, imageProvider) => Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: imageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      placeholder: (context, url) => Center(
                        child: LoadingAnimationWidget.inkDrop(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppConst.text,
                          size: 35,
                        ),
                      ),
                      errorWidget: (context, url, error) =>
                          const Icon(Icons.person_2_outlined),
                    ),
                  )),
              SizedBox(width: 11.w),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14.sp,
                        ),
                  ),
                ],
              ),
            ],
          ),
        ),
      );

  Widget buildMenuItem({
    required String text,
    required String icon,
    VoidCallback? onClicked,
  }) {
    final hoverColor = Colors.white70;

    return ListTile(
      leading: SvgPicture.asset(icon),
      title: Text(
        text,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 14.sp,
            ),
      ),
      hoverColor: hoverColor,
      onTap: onClicked,
    );
  }

  void selectedItem(BuildContext context, int index) {
    Navigator.of(context).pop();

    switch (index) {
      case 0:
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => Container(),
        ));
        break;
      case 1:
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) => Container(),
        ));
        break;
    }
  }
}

class Side_Menu_Page extends StatefulWidget {
  @override
  _Side_Menu_PageState createState() => _Side_Menu_PageState();
}

class _Side_Menu_PageState extends State<Side_Menu_Page> {
  @override
  Widget build(BuildContext context) => Scaffold(
        drawer: NavigationDrawerWidget(),
        body: Builder(
          builder: (context) => Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: ButtonWidget(
              icon: Icons.open_in_new,
              text: 'Open Drawer',
              onClicked: () {
                Scaffold.of(context).openDrawer();
              },
            ),
          ),
        ),
      );
}
