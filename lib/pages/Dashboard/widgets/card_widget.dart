import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/transation/mytransaction.dart';

class CardWidget extends StatelessWidget {
  final Widget child;
  const CardWidget({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30.r),
          image: DecorationImage(
            image: AssetImage(Theme.of(context).brightness == Brightness.dark
                ? "assets/images/transaction_bg_dark.png"
                : "assets/images/transaction_bg_white.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Obx(() => Text(
                            _translationController.translations["pages"]
                                ["dashboard"]['last_exchange_title'],
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                    fontSize: 14.sp, fontFamily: "Montserrat"),
                          )),
                      Obx(() => Text(
                            _translationController.translations["pages"]
                                ["dashboard"]['last_exchange_body'],
                            style: Theme.of(context)
                                .textTheme
                                .bodyLarge
                                ?.copyWith(
                                    fontSize: 28.sp, fontFamily: "Montserrat"),
                          )),
                    ],
                  ),
                  SvgPicture.asset(
                    height: 110.h,
                    width: 75.w,
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/wallet_dash_dark.svg"
                        : "assets/images/wallet_dash_white.svg",
                  )
                ],
              ),
              child,
              SizedBox(height: 5.h),
              Align(
                  alignment: Alignment.bottomRight,
                  child: TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) => MultiBlocProvider(
                              providers: [
                                BlocProvider(
                                  create: (context) =>
                                      DashbordBloc((DashRepo())),
                                ),
                              ],
                              child: const Mytransation(),
                            ),
                          ),
                        );
                      },
                      child: Obx(() => Text(
                            _translationController.translations["pages"]
                                ["referral"]['see_more'],
                            style: TextStyle(
                                fontWeight: FontWeight.w400,
                                fontFamily: "Montserrat",
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Color(0xff9DF6DE)
                                    : Color(0xff080F6C)),
                          ))))
            ],
          ),
        ),
      ),
    );
  }
}
