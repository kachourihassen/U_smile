// ignore_for_file: must_be_immutable

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_products/bloc_products_bloc.dart';
import 'package:usmile/bloc/bloc_products/repo_product.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/echange/product/echange_confirmation_product.dart';
import 'package:usmile/widgets/button_widget.dart';

class EchangeProduitConfirmation extends StatefulWidget {
  int? id;
  int? price;
  String? description;
  String? title;
  String? image;
  String? euro;
  EchangeProduitConfirmation(
      {super.key,
      this.id,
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
  final TranslationController _translationController =
      Get.put(TranslationController());
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
            gradient: LinearGradient(colors: [
          Color(0xFFEFEFEF),
          Color(0xFFD6D4DF),
          Color(0xFFBFB2DB),
          Color(0xFFAE8FEA),
        ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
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
                style: TextStyle(color: AppConst.text, fontSize: 25.sp),
              ),
              SizedBox(
                height: 30.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Description",
                    style: TextStyle(color: AppConst.text, fontSize: 15.sp),
                  ),
                  Row(
                    children: [
                      Text(
                        widget.price.toString(),
                        style:
                            TextStyle(color: AppConst.text, fontSize: 15.sp),
                      ),
                      SizedBox(width: 5.w),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: CachedNetworkImage(
                          imageUrl: widget.image ?? "",
                          placeholder: (context, url) =>
                              const CircularProgressIndicator(),
                          errorWidget: (context, url, error) =>
                              Image.asset('assets/images/Fly.png'),
                          height: 16.h,
                          width: 13.w,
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
                style: TextStyle(color: AppConst.text, fontSize: 10.sp),
              ),
              SizedBox(height: 60.h),
              Button_swipe(
                  title: _translationController.translations["pages"]
                      ["exchange"]["confirm_date"],
                  action: () {
                    Navigator.of(context).push(
                      PageRouteBuilder(
                        pageBuilder:
                            (context, animation, secondaryAnimation) =>
                                MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) => BlocProductValidBloc(
                                  (ActivityFieldApiService())),
                            ),
                          ],
                          child: EchangeDetailsProducts(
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
