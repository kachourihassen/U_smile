// ignore_for_file: camel_case_types, unnecessary_brace_in_string_interps

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_event.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_state.dart';
import 'package:usmile/bloc/bloc_products/repo_product.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/pages/echange/product/echange_all_product.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class exchange_product extends StatefulWidget {
  const exchange_product({super.key});

  @override
  State<exchange_product> createState() => _exchange_productState();
}

class _exchange_productState extends State<exchange_product> {
  String? activebalance = "";
  BlocProductBloc? _blocProductBloc;
  late int position1 = 0;
  late int position2 = 0;
  int selectedIndex = 0;
  double? Ucoins;
  double? Devise;

  void doing() async {
    await UcoinsManager().loadUcoins();
    await DeviseManager().loadDevise();
  }

  @override
  void initState() {
    super.initState();
    Devise = double.tryParse(DeviseManager().devise.replaceAll(' ', ''));
    Ucoins = double.tryParse(UcoinsManager().ucoins.replaceAll(' ', ''));
    doing();
    _blocProductBloc = BlocProvider.of<BlocProductBloc>(context);
    _blocProductBloc!.add(DogetProductEvent());
    go();
  }

  void go() async {
    await ActiveBalanceManager().loadActiveBalance();
  }

  @override
  void dispose() {
    super.dispose();
    _blocProductBloc!.close();
  }

  @override
  Widget build(BuildContext context) {
    activebalance = ActiveBalanceManager().activeBalance;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    double result = (int.parse(activebalance!) * ((Ucoins!))) / ((Devise!));
    String resultString = result.toStringAsFixed(3);

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Text(
          "Echanger Produit",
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
          ),
        ),
      ),
      body: BlocBuilder<BlocProductBloc, BlocProductsState>(
          builder: (context, state) {
        if (state is InBlocProductsState || state is LoadingBlocProductsState) {
          return const Center(
            child: CircularProgressIndicator(
              color: Colors.blue,
            ),
          );
        } else if (state is SuccessBlocProductState) {
          return RefreshIndicator(
             backgroundColor: AppConst.text,
                                color: AppConst.slidebtncenter,
            onRefresh: () async {
              context.read<BlocProductBloc>().add(DogetProductEvent());
            },
            child: Column(
              children: [
                SizedBox(height: 10.h),
                Padding(
                  padding: EdgeInsets.only(
                    left: width * .03,
                    right: width * .03,
                  ),
                  child: Container(
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(16.r)),
                        gradient: const LinearGradient(
                            colors: [
                              Color(0xff511DE3),
                              Color(0xff6124E6),
                              Color(0xffA845F4),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight)),
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: width * .042,
                        right: width * .042,
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                              top: height * .016,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Balance Active",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 13.sp)),
                                FittedBox(
                                  fit: BoxFit.scaleDown,
                                  child: Text(
                                    "≃ ${resultString} €",
                                    style: TextStyle(
                                        color: const Color(0xff9EF6DE),
                                        fontWeight: FontWeight.w600,
                                        fontSize: height * .023),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Row(
                            children: [
                              Padding(
                                padding: EdgeInsets.only(bottom: 14.h),
                                child: SvgPicture.asset(
                                    "assets/images/u_white.svg"),
                              ),
                              SizedBox(width: 5.w),
                              Text(
                                "$activebalance",
                                style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: height * .05),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: height * .02,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: height * .04,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Secteurs d'activités : ",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                          ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Padding(
                  padding: EdgeInsets.only(left: width * 0.04),
                  child: SizedBox(
                    height: height * 0.125,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: state.activityfields?.length ?? 0,
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              selectedIndex = index;
                              position1 = index;
                              position2 = 0;
                            });
                          },
                          child: Row(
                            children: [
                              Container(
                                width: 100.w,
                                decoration: BoxDecoration(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(18.r)),
                                    gradient: LinearGradient(
                                      colors: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? [
                                              const Color(0xFF181E3C)
                                                  .withOpacity(0.46),
                                              const Color(0xFF1F1C49)
                                                  .withOpacity(0.46)
                                            ] // Dark mode colors
                                          : [
                                              const Color(0xFFDFDDE2),
                                              const Color(0xFFE1D6EE)
                                            ], // Light mode colors
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                    ),
                                    border: Border.all(
                                      color: (selectedIndex == index)
                                          ? (Theme.of(context).brightness ==
                                                  Brightness.dark)
                                              ? Colors
                                                  .green // Selected index color in dark mode
                                              : AppConst.slidebtnleft
                                                  .withOpacity(0.5)
                                          : (Theme.of(context).brightness ==
                                                  Brightness.dark)
                                              ? const Color(
                                                  0xFF3F3B65) // Unselected color in dark mode
                                              : Colors
                                                  .transparent, // Unselected color in light mode
                                      width: 2.0,
                                    )),
                                child: Padding(
                                  padding: const EdgeInsets.all(10.0),
                                  child: Column(
                                    children: [
                                      CachedNetworkImage(
                                        imageUrl:
                                            state.activityfields?[index].icon ??
                                                "",
                                        placeholder: (context, url) =>
                                            const CircularProgressIndicator(),
                                        errorWidget: (context, url, error) =>
                                            SvgPicture.asset(
                                                "assets/images/part.svg"),
                                        width: 42,
                                        height: 32,
                                      ),
                                      SizedBox(height: 20.h),
                                      FittedBox(
                                        fit: BoxFit.scaleDown,
                                        child: Text(
                                          state.activityfields?[index].name ??
                                              "",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                fontSize: 11.sp,
                                              ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: 5.w),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(height: 35.h),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: Text(
                      "Listes des partenaires : ",
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 16.sp,
                          ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.h,
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.w),
                    child: ListView.separated(
                      separatorBuilder: (context, index) {
                        return SizedBox(height: 15.h);
                      },
                      itemCount:
                          state.activityfields![position1].partners!.length,
                      itemBuilder: (BuildContext context, int index) {
                        return GestureDetector(
                          onTap: () {
                            setState(() {
                              position2 = index;
                              Navigator.of(context).push(
                                PageRouteBuilder(
                                  pageBuilder: (context, animation,
                                          secondaryAnimation) =>
                                      MultiBlocProvider(
                                    providers: [
                                      BlocProvider(
                                        create: (context) => BlocProductBloc(
                                            (ActivityFieldApiService())),
                                      ),
                                    ],
                                    child: exchange_all_product(
                                      position1: position1,
                                      position2: position2,
                                    ),
                                  ),
                                ),
                              );
                            });
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Theme.of(context).brightness ==
                              //             Brightness.dark
                              //         ? Colors.black.withOpacity(0.5)
                              //         : const Color(0xffE3E3E3),
                              //     spreadRadius: 2,
                              //     blurRadius: 7,
                              //     offset: const Offset(
                              //         0, 3), // changes position of shadow
                              //   ),
                              // ],
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF1B2948).withOpacity(0.69)
                                  : const Color(0xff511DE3).withOpacity(0.12),
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: ListTile(
                                leading: Container(
                                  height: 50.h,
                                  width: 50.w,
                                  decoration: const BoxDecoration(
                                      color: Colors.white,
                                      shape: BoxShape.circle),
                                  child: Padding(
                                    padding: const EdgeInsets.all(10.0),
                                    child: CachedNetworkImage(
                                      imageUrl: state.activityfields![position1]
                                              .partners![index].image ??
                                          "https://u-smile.be/my_content/uploads/2022/11/LOGO-POUR-APP_Plan-de-travail-1.png",
                                      placeholder: (context, url) =>
                                          const CircularProgressIndicator(),
                                      errorWidget: (context, url, error) =>
                                          SvgPicture.asset(
                                              "assets/images/part.svg"),
                                    ),
                                  ),
                                ),
                                title: Text(
                                  "Partenaire",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                ),
                                subtitle: Text(
                                    state.activityfields![position1]
                                            .partners![index].partnerName ??
                                        "",
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall
                                        ?.copyWith(
                                          fontSize: 12.sp,
                                        )),
                                trailing: Container(
                                  height: 30.h,
                                  width: 79.w,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(25.r),
                                    border: Border.all(
                                      width: 2,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Colors.white
                                          : AppConst.text,
                                    ),
                                    color: Colors.transparent,
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(4),
                                    child: FittedBox(
                                      fit: BoxFit
                                          .scaleDown, // This will resize the text to fit inside the container
                                      child: Text(
                                        "Consulter",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 12.sp,
                                            ),
                                      ),
                                    ),
                                  ),
                                )),
                          ),
                        );
                      },
                    ),
                  ),
                ),
                // SizedBox(
                //   height: height * .02,
                // ),
              ],
            ),
          );
        }
        return Container();
      }),
    );
  }
}
