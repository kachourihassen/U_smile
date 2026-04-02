import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_bloc.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_event.dart';
import 'package:usmile/bloc/bloc_money/bloc_money_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class EchangeDetails extends StatefulWidget {
  final double? amount;
  final double? amounteuro;
  const EchangeDetails({super.key, this.amount, this.amounteuro});

  @override
  State<EchangeDetails> createState() => _EchangeDetailsState();
}

class _EchangeDetailsState extends State<EchangeDetails> {
  final TranslationController _translationController = Get.find();
  BlocMoneyBloc? _blocMoneyBloc;
  String? activebalance = "";
  @override
  void initState() {
    super.initState();
    _blocMoneyBloc = BlocProvider.of<BlocMoneyBloc>(context);
    go();
  }

  @override
  void dispose() {
    super.dispose();
    _blocMoneyBloc!.close();
  }

  void go() async {
    await ActiveBalanceManager().loadActiveBalance();
  }

  @override
  Widget build(BuildContext context) {
    activebalance = ActiveBalanceManager().activeBalance;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
          title: Text(
            _translationController.translations["pages"]["exchange"]
                ["exchange"],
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
                      ? "assets/images/backbtn_dark.svg" // SVG path for dark mode
                      : "assets/images/backbtn.svg", // SVG path for non-dark mode
                ),
              ))),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 25.h),
        child: Column(
          children: [
            Align(
              alignment: Alignment.center,
              child: Container(
                height: 70.h,
                width: 75.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(18.r),
                    color: const Color(0xFF8055FE)),
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Container(
                    decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.42)),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: SvgPicture.asset("assets/images/echange_icon.svg"),
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "$activebalance",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 32.sp,
                      ),
                ),
                SizedBox(width: 5.w),
                SvgPicture.asset(Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/ucoinn_white.svg"
                    : "assets/images/ucoin_purple.svg"),
              ],
            ),
            SizedBox(height: 68.h),
            Container(
              decoration: BoxDecoration(
                  border: Border.all(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppConst.slidebtnright
                          : AppConst.text,
                      width: 1),
                  borderRadius: BorderRadius.circular(16.r),
                  color: AppConst.slidebtnleft.withOpacity(0.12)),
              child: Column(children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["exchange"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Row(
                        children: [
                          Text(
                            "${widget.amount}",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 13.sp,
                                    ),
                          ),
                          SizedBox(width: 5.w),
                          SvgPicture.asset(
                            Theme.of(context).brightness == Brightness.dark
                                ? "assets/images/ucoinn_white.svg"
                                : "assets/images/ucoin_purple.svg",
                            height: 16.h,
                            width: 13.w,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppConst.slidebtnright
                      : AppConst.text,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["in"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Text(
                        "${widget.amounteuro} €",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppConst.slidebtnright
                      : AppConst.text,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["date"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Text(
                        "${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())} ",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppConst.slidebtnright
                      : AppConst.text,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["type"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["money_exchange"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppConst.slidebtnright
                      : AppConst.text,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["partner"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Text(
                        "U-smile",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                    ],
                  ),
                ),
                Divider(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppConst.slidebtnright
                      : AppConst.text,
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _translationController.translations["pages"]["exchange"]
                            ["fees"],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                      Text(
                        "0 U-COIN",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 13.sp,
                            ),
                      ),
                    ],
                  ),
                ),
              ]),
            ),
            SizedBox(height: 20.h),
            Center(
              child: BlocListener<BlocMoneyBloc, BlocMoneyState>(
                listener: (context, state) {
                  if (state is LoadingBlocMoneyState) {
                    Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: Colors.white,
                        size: 50,
                      ),
                    );
                  } else if (state is SuccessBlocMoneyState) {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) => DashbordBloc((DashRepo())),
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
                              create: (context) => UserBloc((UserService())),
                            ),
                          ],
                          child: Dashbord(),
                        ),
                      ),
                    );
                  } else if (state is ErrorBlocMoneyState) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return FailureDialog(
                          failureMessage: state.errorMessage,
                        );
                      },
                    );
                  }
                },
                child: Button_swipe(
                  title: _translationController.translations["pages"]
                      ["dashboard"]["confirm_date"],
                  action: () {
                    _blocMoneyBloc!.add(
                        DoBlocMoneyEvent(transactionAmount: widget.amount));
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
