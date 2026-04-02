// ignore_for_file: unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/pages/filleul_app_user/tab_filleul_app_user.dart';
import 'package:usmile/pages/transation/mytransaction.dart';
import 'package:usmile/widgets/showBottomSheet/showBottomSheet.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class Part1_mini extends StatefulWidget {
  const Part1_mini({super.key});

  @override
  State<Part1_mini> createState() => _Part1_miniState();
}

DashRepo dashRepoService = DashRepo();
String active = "";
String pending = " ";
String image = "";
String firstname = " ";
bool balancestat = true;

class _Part1_miniState extends State<Part1_mini> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w),
      child: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 30.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Bottom_Sheet(context);
                      },
                      child: contrectangel(
                        context,
                        "assets/images/echange_icon.svg",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (BuildContext context) =>
                                    tab_filleul_app_user()));
                        // Navigator.of(context).push(
                        //   MaterialPageRoute(
                        //     builder: (context) => MultiBlocProvider(
                        //       providers: [
                        //         BlocProvider(
                        //           create: (context) =>
                        //               LeadfieulleBloc((DashRepo())),
                        //         ),
                        //       ],
                        //       child: const MesFilleuls(),
                        //     ),
                        //   ),
                        // );
                      },
                      child: contrectangel(
                        context,
                        "assets/images/fieulle_icon.svg",
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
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
                      child: contrectangel(
                        context,
                        "assets/images/transaction_icon.svg",
                      ),
                    ),
                  ],
                ),
                //////////////////////

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(bottom: 5.h, left: 8),
                      child: SvgPicture.asset("assets/images/u_white.svg",
                          height: 10.h, width: 10.w),
                    ),
                    SizedBox(width: 2.w),
                    BlocConsumer<BalenceDashbordBloc, DashbordState>(
                      builder: (context, state) {
                        if (state is BalenceSuccess) {
                          active = state.balance![0].activeBalance!.toString();

                          ActiveBalanceManager().setActiveBalance(active);
                          pending =
                              state.balance![0].pendingBalance!.toString();
                        }
                        return Text(
                          balancestat == true ? active : pending,
                          style:
                              TextStyle(color: Colors.white, fontSize: 30.sp),
                        );
                      },
                      listener: (context, state) {
                        Text(
                          balancestat == true ? active : pending,
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: height * .025),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 20.h,
            ),
          ],
        ),
      ),
    );
  }
}

Widget contrectangel(BuildContext context, String image) {
  return Padding(
    padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 15.h),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          height: 47.h,
          width: 47.w,
          decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.28), shape: BoxShape.circle),
          child: Padding(
            padding: const EdgeInsets.all(13.0),
            child: SvgPicture.asset(image),
          ),
        ),
      ],
    ),
  );
}
