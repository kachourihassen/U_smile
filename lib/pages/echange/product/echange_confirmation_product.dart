import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_event.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class EchangeDetailsProducts extends StatefulWidget {
  final String? partnername;
  final int? amount;
  final String? amounteuro;
  final int? productid;
  const EchangeDetailsProducts(
      {super.key,
      this.amount,
      this.amounteuro,
      this.productid,
      this.partnername});

  @override
  State<EchangeDetailsProducts> createState() => _EchangeDetailsProductsState();
}

class _EchangeDetailsProductsState extends State<EchangeDetailsProducts> {
  BlocProductValidBloc? _blocProductValidBloc;
  String? activebalance = "";
  @override
  void initState() {
    super.initState();
    _blocProductValidBloc = BlocProvider.of<BlocProductValidBloc>(context);
    go();
  }

  @override
  void dispose() {
    super.dispose();
    _blocProductValidBloc!.close();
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
            "Echange détails",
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
                      child:
                          SvgPicture.asset("assets/images/echange_icon.svg"),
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
                SvgPicture.asset(
                    Theme.of(context).brightness == Brightness.dark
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
                        "Echanger",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.amount.toString(),
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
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
                        "En",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Text(
                        "${widget.amounteuro} €",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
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
                        "Date",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Text(
                        "${DateFormat('yyyy-MM-dd HH:mm').format(DateTime.now())} ",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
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
                        "Type",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Text(
                        "Achat produit",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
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
                        "Partenaire",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Text(
                        widget.partnername.toString(),
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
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
                        "Frais",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  fontSize: 13.sp,
                                ),
                      ),
                      Text(
                        "0 U-COIN",
                        style:
                            Theme.of(context).textTheme.bodyLarge?.copyWith(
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
              child: BlocListener<BlocProductValidBloc, BlocProductsState>(
                listener: (context, state) {
                  if (state is LoadingBlocProductValidState) {
                    Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : AppConst.text,
                        size: 35,
                      ),
                    );
                  } else if (state is SuccessBlocProductValidState) {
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
                                  LeadDashbordBloc((DashRepo())),
                            ),
                            BlocProvider(
                              create: (context) => UserBloc((UserService())),
                            ),
                          ],
                          child: Dashbord(),
                        ),
                      ),
                    );
                  } else if (state is ErrorBlocProductValidState) {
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
                  title: "Confirmer",
                  action: () {
                    _blocProductValidBloc!.add(
                        DoProductValidEvent(productId: widget.productid));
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
