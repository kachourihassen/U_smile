// ignore_for_file: non_constant_identifier_names, unnecessary_import

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_rates/bloc_rates_bloc.dart';
import 'package:usmile/bloc/bloc_rates/bloc_rates_event.dart';
import 'package:usmile/bloc/bloc_rates/currency_exchange_history_controller.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
// import 'package:usmile/widgets/dropdown/simple_account_menu.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class echange_rates extends StatefulWidget {
  const echange_rates({super.key});

  @override
  State<echange_rates> createState() => _echange_ratesState();
}

class _echange_ratesState extends State<echange_rates> {
  final CurrencyExchangeHistoryController controller =
      Get.put(CurrencyExchangeHistoryController());
  final TranslationController _translationController = Get.find();
  BlocRatesBloc? _blocRatesBloc;
  String? activebalance = "";
  double? Ucoins;
  double? Devise;

  @override
  void initState() {
    super.initState();
    doing();
    Devise = double.tryParse(DeviseManager().devise.replaceAll(' ', ''));
    Ucoins = double.tryParse(UcoinsManager().ucoins.replaceAll(' ', ''));
    _blocRatesBloc = BlocProvider.of<BlocRatesBloc>(context);
    _blocRatesBloc!.add(DoRatesEvent());
  }

  void doing() async {
    await UcoinsManager().loadUcoins();
    await DeviseManager().loadDevise();
    await ActiveBalanceManager().loadActiveBalance();
  }

  @override
  void dispose() {
    super.dispose();
    _blocRatesBloc!.close();
  }

  @override
  Widget build(BuildContext context) {
    activebalance = ActiveBalanceManager().activeBalance;
    double result = (1 * ((Ucoins!))) / ((Devise!));
    String resultString = result.toStringAsFixed(3);
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(
          _translationController.translations["pages"]["dashboard"]
              ['ucoins_exchange_rate'],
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
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            children: [
              SizedBox(height: 50.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 75.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: 2,
                            color:
                                Theme.of(context).brightness == Brightness.light
                                    ? Colors.transparent
                                    : const Color(0xFF4B5262)),
                        borderRadius: BorderRadius.circular(16.r),
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF121B31)
                            : AppConst.echangeContainer),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                      child: Row(
                        children: [
                          Container(
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13.r),
                                color: Colors.white),
                            height: 50.h,
                            width: 50.w,
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: SvgPicture.asset(
                                  "assets/images/ucoin_blue.svg"),
                            ),
                          ),
                          SizedBox(width: 10.w),
                          Text(
                            "U-COIN",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 15.sp,
                                    ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SvgPicture.asset("assets/images/compare_arrows.svg"),
                  Container(
                    height: 75.h,
                    width: 150.w,
                    decoration: BoxDecoration(
                        border: Border.all(
                            width: 2,
                            color:
                                Theme.of(context).brightness == Brightness.light
                                    ? Colors.transparent
                                    : const Color(0xFF4B5262)),
                        borderRadius: BorderRadius.circular(16.r),
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF121B31)
                            : AppConst.echangeContainer),
                    child: Padding(
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
                      child: Padding(
                        padding: EdgeInsets.only(left: 10.h),
                        child: Obx(
                          () {
                            if (controller.currencyExchangeHistory.isEmpty) {
                              return Center(
                                child: LoadingAnimationWidget.inkDrop(
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Colors.white
                                      : AppConst.text,
                                  size: 35,
                                ),
                              );
                            }

                            final sortedDates =
                                controller.currencyExchangeHistory.keys.toList()
                                  ..sort((a, b) => a.compareTo(b));

                            return Align(
                              alignment: Alignment.topRight,
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius:
                                      BorderRadius.all(Radius.circular(15.r)),
                                ),
                                child: DropdownButton<String>(
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                  underline: const SizedBox(),
                                  value: controller.selectedDate.value,
                                  items: sortedDates
                                      .map(
                                        (date) => DropdownMenuItem<String>(
                                          value: date,
                                          child: Text(date),
                                        ),
                                      )
                                      .toList(),
                                  onChanged: (String? newValue) {
                                    if (newValue != null) {
                                      controller.selectedDate.value = newValue;
                                    }
                                  },
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 35.h,
              ),
              Container(
                height: 58.h,
                width: 350.w,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF121B31)
                      : AppConst.echangeContainer,
                  border: Border.all(
                    color: Theme.of(context).brightness == Brightness.light
                        ? const Color(0xffDEADF9)
                        : const Color(0xFF4B5262),
                    width: 2.0,
                  ),
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Center(
                  child: Text(
                    "1U-COIN = $resultString EUR",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 20.sp,
                        ),
                  ),
                ),
              ),
              SizedBox(
                height: 35.h,
              ),
              Obx(
                () {
                  final selectedRates = controller
                      .currencyExchangeHistory[controller.selectedDate.value];
                  if (selectedRates == null || selectedRates.isEmpty) {
                    return const Text(
                        'No data available for the selected date.');
                  }
                  return SizedBox(
                    height: 450.h,
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return const Divider();
                      },
                      physics: const BouncingScrollPhysics(),
                      itemCount: selectedRates.length,
                      itemBuilder: (context, index) {
                        final rate = selectedRates[index];
                        return ListTile(
                          leading: _getCurrencyFlagImage(
                              rate.currency?.currencyName),
                          title: Text(
                            '${rate.currency?.currencyName}',
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 16.sp,
                                    ),
                          ),
                          subtitle: Text(
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 16.sp,
                                  ),
                              '${rate.uCoins} U-Coin = ${rate.devise} ${rate.currency?.currencyName}'),
                        );
                      },
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

SvgPicture _getCurrencyFlagImage(String? currencyName) {
  String svgAsset = "";
  if (currencyName == "USD") {
    svgAsset = "assets/images/usdollar.svg";
  } else if (currencyName == "EUR") {
    svgAsset = "assets/images/european.svg";
  } else if (currencyName == "CHF") {
    svgAsset = "assets/images/chf.svg";
  } else if (currencyName != "EUR" &&
      currencyName != "USD" &&
      currencyName != "CHF") {
    svgAsset = "assets/images/exppp.svg";
  }
  return SvgPicture.asset(svgAsset, height: 40.h, width: 40.w);
}
