import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class TransactionWidget extends StatefulWidget {
  const TransactionWidget({
    super.key,
  });

  @override
  State<TransactionWidget> createState() => _TransactionWidgetState();
}

class _TransactionWidgetState extends State<TransactionWidget> {
  final TranslationController _translationController = Get.find();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.r),
            color: Color(0xff0D006F).withOpacity(0.28)
            // image: DecorationImage(
            //   image: AssetImage(Theme.of(context).brightness == Brightness.dark
            //       ? "assets/images/transaction_bg_dark.png"
            //       : "assets/images/transaction_bg_white.png"),
            //   fit: BoxFit.cover,
            // ),
            ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 10.h),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => Padding(
                            padding: EdgeInsets.only(top: 10.h),
                            child: Text(
                              _translationController.translations["pages"]
                                      ["dashboard"]['start_adventure'] ??
                                  "Envoie une offre et gagne des",
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  color: Colors.white,
                                  fontSize: 13.sp,
                                  fontFamily: "Montserrat"),
                            ),
                          )),

                      // Text(
                      //   "U-Coins",
                      //   // style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      //   //     fontSize: 28.sp, fontFamily: "Montserrat"),
                      //   style: TextStyle(
                      //       decoration: TextDecoration.none,
                      //       color: Color(0xff9DF6DE),
                      //       fontSize: 28.sp),
                      // ),
                      // SizedBox(height: 3.h),
                      // Obx(() => Text(
                      //       _translationController.translations["pages"]
                      //               ["dashboard"]['adventure_body'] ??
                      //           "facilement !",
                      //       style: Theme.of(context)
                      //           .textTheme
                      //           .bodyLarge
                      //           ?.copyWith(
                      //               fontSize: 13.sp, fontFamily: "Montserrat"),
                      //     )),
                      Obx(() => RichText(
                            text: TextSpan(
                              text: 'U-Coins ',
                              style: TextStyle(
                                  decoration: TextDecoration.none,
                                  color: Color(0xff9DF6DE),
                                  fontSize: 28.sp,
                                  fontFamily: "Montserrat"),
                              children: <TextSpan>[
                                TextSpan(
                                  text: _translationController
                                              .translations["pages"]
                                          ["dashboard"]['adventure_body'] ??
                                      " facilement",
                                  style: TextStyle(
                                      decoration: TextDecoration.none,
                                      color: Colors.white,
                                      fontSize: 13.sp,
                                      fontFamily: "Montserrat"),
                                ),
                                TextSpan(
                                  text: " !",
                                  style: TextStyle(
                                      decoration: TextDecoration.none,
                                      color: Color(0xff9DF6DE),
                                      fontSize: 28.sp,
                                      fontFamily: "Montserrat"),
                                )
                              ],
                            ),
                          )),
                    ],
                  ),
                  Image.asset("assets/images/send_offer.png",
                      height: 76.h, width: 67.w)
                  // Lottie.asset("assets/images/dashboard_invite.json",
                  //     height: 150.h, width: 130.w),
                ],
              ),
              // Align(
              //     alignment: Alignment.bottomRight,
              //     child: DefaultTextStyle(
              //       style: TextStyle(
              //           fontSize: 11.sp,
              //           fontWeight: FontWeight.w400,
              //           fontFamily: "Montserrat",
              //           color: Theme.of(context).brightness == Brightness.dark
              //               ? Color(0xff9DF6DE)
              //               : Color(0xff080F6C)),
              //       textAlign: TextAlign.right,
              //       child: Obx(() => Text(
              //             _translationController.translations["pages"]
              //                     ["dashboard"]['share_offer'] ??
              //                 "Je partage une offre maintenant",
              //           )),
              //     )),
            ],
          ),
        ),
      ),
    );
  }
}
