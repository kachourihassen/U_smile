import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'dart:ui' as ui;
import 'package:usmile/bloc/bloc_faq/repo_faq.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/bloc/general_conditions/general_conditions_controller.dart';
import 'package:usmile/bloc/notifications/notification_service.dart';
import 'package:usmile/bloc/privacy_policy/privacy_policy_controller.dart';
import 'package:usmile/bloc/welcome_call/client_data_controller.dart';
import 'package:usmile/core/app_connectivity/dependency_injection.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Dashboard/widgets/app_tour_value.dart';
import 'package:usmile/pages/splashscreen/splash_screen.dart';
import 'package:usmile/theme/dark_mode.dart';
import 'package:usmile/theme/light_mode.dart';
import 'package:adaptive_theme/adaptive_theme.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import 'bloc/systemVariables/system_variable_controller.dart';

Future<void> main() async {
  // SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersive);

  try {
    WidgetsFlutterBinding.ensureInitialized();
    await NotificationService.initializeFirebase();
    await NotificationService.requestPermissions();
  } catch (e) {
    print('Error during Firebase initialization: $e');
  }
  DependencyInjection.init();
  Get.put(TranslationController());
  Get.put(FaqController());
  Get.put(LevelsController());
  Get.put(SystemVariableController());
  final translationController = Get.find<TranslationController>();
  final GeneralConditionsController _controller =
      Get.put(GeneralConditionsController());
  final PrivacyPolicyController _privacyPolicy =
      Get.put(PrivacyPolicyController());
  final SystemVariableController systemVariableController =
      Get.put(SystemVariableController());
  systemVariableController.fetchSystemVariable();
  final ClientDataController clientDataController =
      Get.put(ClientDataController());
  clientDataController.fetchClientData();

  String deviceLocale = ui.window.locale.toString();
  print(deviceLocale);

  String? loadedLanguage = await loadLanguagePreference();
  print('Loaded language preference: $loadedLanguage');
  if (loadedLanguage != null && loadedLanguage.isNotEmpty) {
    if (loadedLanguage == 'fr') {
      await translationController.fetchTranslations('fr');
      await _controller.fetchGeneralConditions('fr');
      await _privacyPolicy.fetchPrivacyPolicy('fr');
      setCurrentLocal(0);
    } else if (loadedLanguage == 'nl') {
      await translationController.fetchTranslations('nl');
      await _controller.fetchGeneralConditions('nl');
      await _privacyPolicy.fetchPrivacyPolicy('nl');
      setCurrentLocal(1);
    } else if (loadedLanguage == 'en') {
      await translationController.fetchTranslations('en');
      await _controller.fetchGeneralConditions('en');
      await _privacyPolicy.fetchPrivacyPolicy('en');
      setCurrentLocal(2);
    } else {
      await translationController.fetchTranslations('fr');
      await _controller.fetchGeneralConditions('fr');
      await _privacyPolicy.fetchPrivacyPolicy('fr');
      setCurrentLocal(0);
    }
  } else {
    await translationController.fetchTranslations('fr');
    await _controller.fetchGeneralConditions('fr');
    await _privacyPolicy.fetchPrivacyPolicy('fr');
    setCurrentLocal(0);
  }
  int appTourTerminated = await getAppTourTermination();
  print('appTourTerminated value: $appTourTerminated');
  bool? launchAppTourValue = await getLaunchAppTour();
  print('launched app tour: $launchAppTourValue');

  await AppTourManager().loadAppTour();

  // if (deviceLocale.startsWith("en_")) {
  //   await translationController.fetchTranslations('en');
  //   await _controller.fetchGeneralConditions('en');
  //   await _privacyPolicy.fetchPrivacyPolicy('en');
  //   setCurrentLocal(2);
  // } else if (deviceLocale == 'nl_NL') {
  //   await translationController.fetchTranslations('nl');
  //   await _controller.fetchGeneralConditions('nl');
  //   await _privacyPolicy.fetchPrivacyPolicy('nl');
  //   setCurrentLocal(1);
  // } else {
  //   await translationController.fetchTranslations('fr');
  //   await _controller.fetchGeneralConditions('fr');
  //   await _privacyPolicy.fetchPrivacyPolicy('fr');
  //   setCurrentLocal(0);
  // }

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(393, 852),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return AdaptiveTheme(
          light: lightMode,
          dark: darkMode,
          initial: AdaptiveThemeMode.dark,
          builder: (darkMode, theme) => GetMaterialApp(
            navigatorKey: NotificationService.navigatorKey,
            debugShowCheckedModeBanner: false,
            home: const SplashScreen(),
            theme: theme,
            darkTheme: darkMode,
          ),
        );
      },
    );
  }
}
