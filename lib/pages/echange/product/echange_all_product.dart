// ignore_for_file: camel_case_types, unnecessary_brace_in_string_interps

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_event.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/pages/echange/product/echange_produit_details.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class exchange_all_product extends StatefulWidget {
  final int position1;
  final int position2;
  const exchange_all_product(
      {super.key, required this.position1, required this.position2});

  @override
  State<exchange_all_product> createState() => _exchange_all_productState();
}

class _exchange_all_productState extends State<exchange_all_product> {
  String? activebalance = "";
  BlocProductBloc? _blocProductBloc;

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
                              children: [
                                Text("Balance Active",
                                    style: TextStyle(
                                        color: Colors.white, fontSize: 13.sp)),
                                SizedBox(width: width * .27),
                                Text(
                                  "≃ ${resultString} €",
                                  style: TextStyle(
                                      color: const Color(0xff9EF6DE),
                                      fontWeight: FontWeight.w600,
                                      fontSize: height * .023),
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
                Expanded(
                  child: GridView.builder(
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                    ),
                    itemCount: state.activityfields![widget.position1]
                        .partners![widget.position2].products!.length,
                    itemBuilder: (BuildContext context, int index) {
                      return GestureDetector(
                        onTap: () {
                          var resultproduct = ((state
                                      .activityfields![widget.position1]
                                      .partners![widget.position2]
                                      .products![index]
                                      .value!) *
                                  (Ucoins!)) /
                              (Devise!);
                          String resultproductstring =
                              resultproduct.toStringAsFixed(3);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => EchangeProduitConfirmation(
                                    partnerName:
                                        state.activityfields![widget.position1].partners![widget.position2].partnerName ??
                                            "",
                                    image: state
                                            .activityfields![widget.position1]
                                            .partners![widget.position2]
                                            .products![index]
                                            .image ??
                                        "",
                                    title: state
                                            .activityfields![widget.position1]
                                            .partners![widget.position2]
                                            .products![index]
                                            .name ??
                                        "",
                                    description: state
                                            .activityfields![widget.position1]
                                            .partners![widget.position2]
                                            .products![index]
                                            .description ??
                                        "",
                                    price: state
                                        .activityfields![widget.position1]
                                        .partners![widget.position2]
                                        .products![index]
                                        .value,
                                    id: state
                                        .activityfields![widget.position1]
                                        .partners![widget.position2]
                                        .products![index]
                                        .id,
                                    euro: resultproductstring)),
                          );
                        },
                        child: Padding(
                          padding: EdgeInsets.only(
                            left: 20.w,
                            right: 20.w,
                            top: 30.h,
                          ),
                          child: Container(
                            decoration: BoxDecoration(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(10.r)),
                              gradient: LinearGradient(
                                colors: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? [
                                        const Color(0xff1B2948),
                                        const Color(0xff1B2948),
                                        const Color(0xff1B2948),
                                        const Color(0xff292067)
                                            .withOpacity(0.46),
                                      ]
                                    : [Colors.white, Colors.white],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                              ),
                              // boxShadow: [
                              //   BoxShadow(
                              //     color: Theme.of(context).brightness ==
                              //             Brightness.dark
                              //         ? Colors.black.withOpacity(
                              //             0.5) // Dark mode shadow color
                              //         : const Color(0xffDDD7E5).withOpacity(
                              //             0.9), // Light mode shadow color
                              //     spreadRadius: 5,
                              //     blurRadius: 7,
                              //     offset: const Offset(0, 3),
                              //   ),
                              // ],
                            ),
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.max,
                                children: [
                                  Row(
                                    mainAxisSize: MainAxisSize.max,
                                    children: [
                                      Expanded(
                                        child: ClipRRect(
                                          borderRadius: const BorderRadius.only(
                                            bottomLeft: Radius.circular(0),
                                            bottomRight: Radius.circular(0),
                                            topLeft: Radius.circular(8),
                                            topRight: Radius.circular(8),
                                          ),
                                          child: Container(
                                            color:
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xff1B2948)
                                                    : const Color(0xFFF3EFFF),
                                            height: 120.h,
                                            child: Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 30.w,
                                                  vertical: 30.h),
                                              child: CachedNetworkImage(
                                                imageUrl: state
                                                        .activityfields![
                                                            widget.position1]
                                                        .partners![
                                                            widget.position2]
                                                        .products![index]
                                                        .image ??
                                                    "",
                                                placeholder: (context, url) =>
                                                    const CircularProgressIndicator(),
                                                errorWidget: (context, url,
                                                        error) =>
                                                    Image.asset(
                                                        'assets/images/Fly.png'),
                                                width: 42,
                                                height: 32,
                                              ),
                                            ),
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Flexible(
                                          // Wrap the first Text widget with Flexible
                                          child: FittedBox(
                                            fit: BoxFit.scaleDown,
                                            child: Text(
                                              state
                                                      .activityfields![
                                                          widget.position1]
                                                      .partners![
                                                          widget.position2]
                                                      .products![index]
                                                      .name ??
                                                  "",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 12.sp,
                                                  ),
                                            ),
                                          ),
                                        ),
                                        SizedBox(
                                          width: 5.w,
                                        ),
                                        Row(
                                          children: [
                                            Text(
                                              state
                                                  .activityfields![
                                                      widget.position1]
                                                  .partners![widget.position2]
                                                  .products![index]
                                                  .value
                                                  .toString(),
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 12.sp,
                                                  ),
                                            ),
                                            Padding(
                                              padding:
                                                  EdgeInsets.only(bottom: 14.h),
                                              child: SvgPicture.asset(
                                                height: 8.h,
                                                width: 8.w,
                                                "assets/images/u_white.svg",
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  SizedBox(
                                    height: 3.h,
                                  ),
                                  Padding(
                                    padding:
                                        EdgeInsets.symmetric(horizontal: 10.w),
                                    child: Divider(
                                      height: 10.h,
                                      thickness: 1,
                                      color: Colors.grey.withOpacity(0.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        }
        return Container();
      }),
    );
  }
}
