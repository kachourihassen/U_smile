import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class BalanceWidget extends StatefulWidget {
  const BalanceWidget({super.key});

  @override
  State<BalanceWidget> createState() => _BalanceWidgetState();
}

class _BalanceWidgetState extends State<BalanceWidget> {
  final TranslationController _translationController = Get.find();

  double _animatedValue = 0.0;
  final double _endValue = 5621.44;
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24.r),
          gradient: const LinearGradient(
            colors: [
              Color(0xff511DE3),
              Color(0xff6124E6),
              Color(0xffA845F4),
              Color(0xffDEADF9),
            ],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
        ),
        child: Padding(
          padding:
              EdgeInsets.only(right: 20.w, left: 20.w, top: 32.h, bottom: 20.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(31.r)),
                    color: const Color(0xff162034).withOpacity(0.39),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 11.w, vertical: 5.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.transparent,
                          child: Image.asset('assets/images/christophe.png'),
                        ),
                        SizedBox(width: width * .02),
                        Text(
                          "Christophe",
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: Colors.white,
                            fontFamily: "Montserrat",
                            decoration: TextDecoration.none,
                          ),
                        ),
                        const Icon(Icons.navigate_next_outlined,
                            color: Colors.white),
                      ],
                    ),
                  ),
                ),
                Container(
                  width: 60.w,
                  height: 45.h,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(Radius.circular(28.r)),
                    color: Colors.white.withOpacity(0.53),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: SvgPicture.asset("assets/images/notif_icon.svg"),
                  ),
                ),
              ]),
              SizedBox(height: 20.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 14.h),
                        child: SvgPicture.asset("assets/images/u_white.svg"),
                      ),
                      SizedBox(width: 6.w),
                      TweenAnimationBuilder(
                        duration: Duration(
                            seconds: 3), 
                        tween: Tween<double>(begin: 0.0, end: 5621.44),
                        builder: (context, value, child) {
                          _animatedValue = value; 
                          return Text(
                            _animatedValue.toStringAsFixed(
                                2), 
                            style: TextStyle(
                              decoration: TextDecoration.none,
                              color: Colors.white,
                              fontSize: 42.sp,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                  Container(
                    height: 34.h,
                    width: 91.w,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16.r),
                        color: Colors.white.withOpacity(0.28)),
                    child: Padding(
                      padding: const EdgeInsets.all(4.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            height: 23.h,
                            width: 23.w,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                            ),
                          ),
                          Obx(() => Padding(
                                padding: EdgeInsets.only(right: 5.w),
                                child: Text(
                                  _translationController.translations["pages"]
                                      ["dashboard"]["active"],
                                  style: TextStyle(
                                      color: Color(0xff6024E6),
                                      fontSize: 12.sp,
                                      decoration: TextDecoration.none),
                                ),
                              ))
                        ],
                      ),
                    ),
                  )
                ],
              ),
              SizedBox(
                height: 10.h,
              ),
              TweenAnimationBuilder(
                duration: Duration(seconds: 3),
                tween: Tween<double>(begin: 0.0, end: _endValue),
                builder: (context, _endValue, child) {
                  return Text(
                    '≈ ${_endValue.toStringAsFixed(2)} €',
                    style: TextStyle(
                      decoration: TextDecoration.none,
                      color: Color(0xff9EF6DE),
                      fontSize: 17.sp,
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
