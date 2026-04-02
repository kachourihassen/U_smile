import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_bloc.dart';
import 'package:usmile/bloc/bloc_money/repo_money.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/echange/echange_details.dart';
// import 'package:usmile/pages/echange/model.dart';
import 'package:usmile/pages/echange/widgets/custom_container.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import '../../core/colors/app_const.dart';

class EchangeWidget extends StatefulWidget {
  const EchangeWidget({Key? key}) : super(key: key);

  @override
  _EchangeWidgetState createState() => _EchangeWidgetState();
}

class _EchangeWidgetState extends State<EchangeWidget> {
  String? activebalance = "";
  bool showError = false;
  late List<List<dynamic>> keys;
  late double amount;
  late double totaleuro;
  double? Ucoins;
  double? Devise;
  String? prenom = "";
  String? nom = "";
  String? iban = "";
  String? bic = "";
  late List<List<dynamic>> keyboardKeys;
  final TranslationController _translationController =
      Get.put(TranslationController());
  void doing() async {
    await UcoinsManager().loadUcoins();
    await DeviseManager().loadDevise();
    UserService userService = UserService();
    var value = await userService.getUserDetailsall();
    var data = User.fromJson(value);
    setState(() {
      prenom = data.profile!.firstName.toString();

      (prenom == "null") ? prenom = " " : prenom;
      nom = data.profile!.lastName.toString();
      (nom == "null") ? nom = " " : nom;
      iban = data.profile!.iban.toString();
      (iban == "null") ? iban = "iban" : iban;
      print(iban == "null");
      bic = data.profile!.bic.toString();
      (bic == "null") ? bic = "bic" : bic;
    });
  }

  @override
  void initState() {
    super.initState();
    Devise = double.tryParse(DeviseManager().devise.replaceAll(' ', ''));
    Ucoins = double.tryParse(UcoinsManager().ucoins.replaceAll(' ', ''));
    doing();

    Devise = double.tryParse(DeviseManager().devise.replaceAll(' ', ''));
    Ucoins = double.tryParse(UcoinsManager().ucoins.replaceAll(' ', ''));
    doing();

    keys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ["", '0', Icon(Icons.backspace, color: Color(0xffDEADF9))],
    ];

    keyboardKeys = [
      ['1', '2', '3'],
      ['4', '5', '6'],
      ['7', '8', '9'],
      ["", '0', Icon(Icons.backspace, color: Color(0xffDEADF9))],
    ];

    amount = 0.0;
  }

  onKeyTap(val) {
    if (val == '0' && amount == 0) {
      return;
    }
    setState(() {
      if (val.isNotEmpty) {
        amount = amount * 10 + double.parse(val);
      } else {
        amount = (amount ~/ 10).toDouble();
      }
    });
  }

  onBackspacePress() {
    if (amount == 0.0) {
      return;
    }

    setState(() {
      amount = (amount ~/ 10).toDouble();
    });
  }

  List<Widget> renderKeyboard() {
    final double buttonSize = 60.0;

    return keyboardKeys
        .map(
          (x) => Container(
            height: buttonSize,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: x.map(
                (y) {
                  return Container(
                    margin:
                        EdgeInsets.symmetric(horizontal: 25.w, vertical: 5.h),
                    width: buttonSize,
                    height: buttonSize,
                    child: y is Widget
                        ? GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            onTap: () {
                              onBackspacePress();
                            },
                            child: y,
                          )
                        : KeyboardButton(
                            label: y,
                            onTap: () {
                              if (y is String) {
                                onKeyTap(y);
                              }
                            },
                          ),
                  );
                },
              ).toList(),
            ),
          ),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    activebalance = ActiveBalanceManager().activeBalance;
    totaleuro = ((amount * (Ucoins!)) / (Devise!));
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(
          _translationController.translations["pages"]["exchange"]["exchange"],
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
            SizedBox(height: 38.h),
            Padding(
              padding: EdgeInsets.only(left: 20.w, right: 10.w),
              child: SizedBox(
                height: 90.h,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    CustomContainer(
                      borderColor:
                          Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF4B5262)
                              : AppConst.text,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF121B31)
                          : AppConst.text,
                      svgPath: "assets/images/ucoin_blue.svg",
                      iconPath: "assets/images/u_coin_white.svg",
                      firstText: "$activebalance",
                      secondText: "${prenom} ${nom}",
                      firstTextColor: Colors.white,
                      secondTextColor: AppConst.gray,
                    ),
                    SizedBox(width: 10.w),
                    CustomContainer(
                      iconPath: "",
                      svgPath: "assets/images/euro_blue.svg",
                      firstText: "$bic",
                      secondText: "$iban",
                      color: AppConst.echangeContainer,
                      firstTextColor: AppConst.text,
                      secondTextColor: AppConst.gray,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 33.w),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "${_translationController.translations["pages"]["exchange"]["convetir"]} :",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 12.sp,
                      ),
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Column(
                children: [
                  Container(
                    height: 51.h,
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: const Color(0xffDEADF9),
                        width: 2.0,
                      ),
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            "$amount",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          ),
                          SizedBox(width: 8.0.w),
                          Theme.of(context).brightness == Brightness.dark
                              ? Container(
                                  height: 30.h,
                                  width: 69.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(28.r),
                                    color: const Color(0xFFF4F4F4)
                                        .withOpacity(0.23),
                                  ),
                                  child: Center(
                                    child: Text(
                                      "U-Coin",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ),
                                )
                              : Text(
                                  "U-Coin",
                                  style: TextStyle(
                                    color: AppConst.text,
                                    fontSize: 10.sp,
                                  ),
                                ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Visibility(
                    visible: showError,
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        _translationController.translations["pages"]["exchange"]
                            ["amount_validation"],
                        style: TextStyle(
                          fontSize: 12.sp,
                          color: Colors.red,
                        ),
                      ),
                    ),
                  )
                ],
              ),
            ),
            SizedBox(
              height: 40.h,
            ),
            Padding(
              padding: EdgeInsets.only(left: 33.w),
              child: Align(
                alignment: Alignment.topLeft,
                child: Text(
                  "${_translationController.translations["pages"]["exchange"]["in"]} :",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 12.sp,
                      ),
                ),
              ),
            ),
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                height: 51.h,
                decoration: BoxDecoration(
                  border: Border.all(
                    color: const Color(0xffDEADF9),
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 10.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "$totaleuro",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 12.sp,
                            ),
                      ),
                      SizedBox(width: 8.0.w),
                      Theme.of(context).brightness == Brightness.dark
                          ? Container(
                              height: 30.h,
                              width: 69.w,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(28.r),
                                color:
                                    const Color(0xFFF4F4F4).withOpacity(0.23),
                              ),
                              child: Center(
                                child: Text(
                                  "EUR",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10.sp,
                                  ),
                                ),
                              ),
                            )
                          : Text(
                              "EUR",
                              style: TextStyle(
                                color: AppConst.text,
                                fontSize: 10.sp,
                              ),
                            ),
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 30.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Container(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4B5262)
                        : const Color(0xFF9F7FFF).withOpacity(0.25),
                    width: 2.0,
                  ),
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF3E3F4A).withOpacity(0.25)
                      : const Color(0xFF9F7FFF).withOpacity(0.25),
                  borderRadius: BorderRadius.circular(40.0),
                ),
                child: Column(
                  children: [
                    ...renderKeyboard(),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 20.h,
            ),
            Center(
              child: Button_swipe(
                action: () {
                  // Check if the amount is between 11 and 300
                  if (amount < 11 || amount > 300) {
                    setState(() {
                      showError = true; // Show the error message
                    });
                  } else {
                    setState(() {
                      showError = false; // Hide the error message
                    });

                    // Proceed with navigation
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) =>
                                  BlocMoneyBloc((UcoinsExchangeApiService())),
                            ),
                          ],
                          child: EchangeDetails(
                              amount: amount, amounteuro: totaleuro),
                        ),
                      ),
                    );
                  }
                },
                title: _translationController.translations["pages"]["exchange"]
                    ["exchange"],
              ),
            ),
            SizedBox(height: 10.h)
          ],
        ),
      ),
    );
  }
}

class KeyboardButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const KeyboardButton({Key? key, required this.label, required this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 60.0, 
      height: 60.0,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.transparent
              : Colors.transparent),
      child: IconButton(
        icon: Text(
          label,
          style: TextStyle(
            fontSize: 16.sp,
            color: Theme.of(context).brightness == Brightness.dark
                ? Colors.white
                : AppConst.text,
          ),
        ),
        onPressed: onTap,
      ),
    );
  }
}
