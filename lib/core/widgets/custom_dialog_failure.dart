import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class FailureDialog extends StatefulWidget {
  final String failureMessage;
  FailureDialog({super.key, required this.failureMessage});

  @override
  State<FailureDialog> createState() => _FailureDialogState();
}

final TranslationController _translationController = Get.find();

class _FailureDialogState extends State<FailureDialog> {
  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        width: 294.0.w,
        height: 395.0.h,
        child: Column(
          children: [
            Container(
              width: 294.0.w,
              height: 250.0.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xff511DE3),
                    Color(0xff7600FF),
                    Color(0xffBE3257)
                  ],
                ),
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(20.r),
                  topRight: Radius.circular(20.r),
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 40.w, vertical: 50.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Lottie.asset("assets/images/surprised.json",
                        height: 100.h, width: 100.w),
                    SizedBox(
                      height: 10.h,
                    ),
                    Text(
                      _translationController.translations["pages"]["login"]
                          ['oh_snap'],
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 24.sp,
                          fontFamily: "Montserrat"),
                    )
                  ],
                ),
              ),
            ),
            Expanded(
              child: Container(
                width: 294.0,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(20.r),
                    bottomRight: Radius.circular(20.r),
                  ),
                ),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  child: Column(
                    children: [
                      Text(
                        widget.failureMessage,
                        style: TextStyle(fontSize: 13.sp, color: AppConst.text),
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      Align(
                          alignment: Alignment.topRight,
                          child: TextButton(
                            onPressed: () {
                              Navigator.pop(context);
                            },
                            child: FittedBox(
                              fit: BoxFit.contain,
                              child: Text(
                                _translationController.translations["pages"]
                                    ["login"]['retry'],
                                style: TextStyle(
                                    fontSize: 14.sp, color: AppConst.text),
                              ),
                            ),
                          ))
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

 // GestureDetector(
    //   onTap: () {
    //     // Dismiss the dialog when tapping outside of it
    //     Navigator.pop(context);
    //   },
    //   child: Stack(
    //     children: [
    //       // Blurry background
    //       Positioned.fill(
    //         child: BackdropFilter(
    //           filter: ImageFilter.blur(sigmaX: 5.0, sigmaY: 5.0),
    //           child: Container(
    //             color: Colors.transparent,
    //           ),
    //         ),
    //       ),
    //       // Your dialog
    //       Dialog(
    //         insetPadding: EdgeInsets.symmetric(horizontal: 30.w),
    //         shape: RoundedRectangleBorder(
    //           borderRadius: BorderRadius.circular(16.0),
    //         ),
    //         child: Stack(
    //           children: [
    //             Container(
    //               height: 130.h,
    //               width: 410.w,
    //               decoration: BoxDecoration(
    //                 color: Color(0xFFFFE595),
    //                 borderRadius: BorderRadius.circular(16.r),
    //               ),
    //               child: Padding(
    //                 padding: EdgeInsets.only(left: 60.w, right: 5.w),
    //                 child: Column(
    //                   children: [
    //                     Align(
    //                       alignment: Alignment.topRight,
    //                       child: Row(
    //                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //                         children: [
    //                           Padding(
    //                             padding: EdgeInsets.only(left: 50.w, top: 20.h),
    //                             child: Text(
    //                               "Oh Snap !",
    //                               style: TextStyle(
    //                                   color: Colors.black, fontSize: 24.sp),
    //                             ),
    //                           ),
    //                           IconButton(
    //                             icon: Icon(
    //                               Icons.close,
    //                               color: Colors.black,
    //                             ),
    //                             onPressed: () {
    //                               // Dismiss the dialog when the close button is pressed
    //                               Navigator.pop(context);
    //                             },
    //                           ),
    //                         ],
    //                       ),
    //                     ),
    //                     SizedBox(height: 5.h),
    //                     Padding(
    //                       padding: EdgeInsets.only(left: 50.w),
    //                       child: Text(
    //                        widget.failureMessage,
    //                         style:
    //                             TextStyle(color: Colors.black, fontSize: 14.sp),
    //                       ),
    //                     ),
    //                   ],
    //                 ),
    //               ),
    //             ),
    //             // Additional content on top of the green container
    //             Positioned(
    //                 top: 38.0.h,
    //                 left: -1.0.w,
    //                 child:
    //                     SvgPicture.asset("assets/images/Intersection_3.svg")),
    //           ],
    //         ),
    //       ),
    //       // Something outside of the container
    //       Positioned(
    //           top: 280.0.h,
    //           left: 40.0.w,
    //           child: SvgPicture.asset("assets/images/bubbles_yellow.svg")),
    //       Positioned(
    //           top: 275.0.h,
    //           left: 32.0.w,
    //           child: Lottie.asset("assets/images/surprised.json",
    //               height: 75.h, width: 75.w)),
    //     ],
    //   ),
    // );