// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/repo_product.dart';
import 'package:usmile/pages/echange/product/echange_confirmation_product.dart';
import 'package:usmile/widgets/button_widget.dart';

class EchangeProduitConfirmation extends StatefulWidget {
  int? id;
  int? price;
  String? description;
  String? title;
  String? image;
  String? euro;
  String? partnerName;
  EchangeProduitConfirmation(
      {super.key,
      this.id,
      this.partnerName,
      this.price,
      this.description,
      this.title,
      this.image,
      this.euro});

  @override
  State<EchangeProduitConfirmation> createState() =>
      _EchangeProduitConfirmationState();
}

class _EchangeProduitConfirmationState
    extends State<EchangeProduitConfirmation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: Theme.of(context).brightness == Brightness.dark
                ? [
                    const Color(0xFF131429),
                    const Color(0xFF131429),
                  ]
                : [
                    const Color(0xFFEFEFEF),
                    const Color(0xFFD6D4DF),
                    const Color(0xFFBFB2DB),
                    const Color(0xFFAE8FEA),
                  ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              GestureDetector(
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
              Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 100.w, vertical: 50.h),
                child: CachedNetworkImage(
                  imageUrl: widget.image ?? "",
                  placeholder: (context, url) =>
                      const CircularProgressIndicator(),
                  errorWidget: (context, url, error) =>
                      Image.asset('assets/images/Fly.png'),
                  // width: 42,
                  // height: 32,
                ),
              ),
              SizedBox(height: 80.h),
              Text(
                widget.title ?? "",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 25.sp,
                    ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Description",
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 15.sp,
                        ),
                  ),
                  Row(
                    children: [
                      Text(
                        widget.price.toString(),
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 15.sp,
                            ),
                      ),
                      SizedBox(width: 5.w),
                      Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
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
              SizedBox(
                height: 20.h,
              ),
              Text(
                widget.description ?? "",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 11.sp,
                    ),
              ),
              SizedBox(height: 60.h),
              Button_swipe(
                  title: "Suivant",
                  action: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder: (context, animation, secondaryAnimation) =>
                            MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) => BlocProductValidBloc(
                                  (ActivityFieldApiService())),
                            ),
                          ],
                          child: EchangeDetailsProducts(
                            partnername : widget.partnerName,
                              amount: widget.price,
                              amounteuro: widget.euro,
                              productid: widget.id),
                        ),
                      ),
                    );
                  })
            ],
          ),
        ),
      ),
    );
  }
}
