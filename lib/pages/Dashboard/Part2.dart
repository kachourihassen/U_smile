import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_state.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/widgets/filleuls_shimmer_loading.dart';

class Part2 extends StatefulWidget {
  const Part2({super.key});

  @override
  State<Part2> createState() => _Part2State();
}

DashRepo dashRepoService = DashRepo();

class _Part2State extends State<Part2> {
  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    return BlocBuilder<LeadfieulleBloc, DashbordState>(
      builder: (context, state) {
        if (state is LeadfieulleLoading) {
          return SizedBox(
            child: Row(
              children: List.generate(
                3,
                (index) => Padding(
                  padding: EdgeInsets.all(6.0),
                  child: FilleulsLoadingShimmer(),
                ),
              ),
            ),
          );
        } else if (state is LeadfieulleSuccess) {
          if (state.datum!.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(
                  _translationController.translations["pages"]["referral"]
                          ['referal_empty_msg'] ??
                      "pas de filleuls",
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 15.sp,
                      ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          } else {
            return Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.start,
              children: List.generate(
                min(3, state.datum!.length),
                (index) {
                  final lead = state.datum![index];
                  final leadname = lead.account!.profile!.firstName;
                  final leadimage = lead.account!.profile!.image;
                  // lead.account!.profiles!.image;
                  final invitationStatus = lead.invitationStatus;
                  final leadStatus = lead.leadStatus;
                  final isAppUser = lead.isAppUser;

                  return Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.0.w),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(20.r)),
                        color: Theme.of(context).brightness == Brightness.dark
                            ? const Color(0xFF0E1138)
                            : Color(0xffF0F0F0),
                        border: Border.all(
                          width: 1,
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF0E1138)
                              : Color(0xff7F52FF).withOpacity(0.52),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 15.h),
                        child: Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: const Color(0xff758ED5),
                                  width: 2,
                                ),
                              ),
                              child: leadimage != null
                                  ? Stack(
                                      children: [
                                        CircleAvatar(
                                          radius: 20.r,
                                          backgroundColor: Colors.transparent,
                                          backgroundImage:
                                              NetworkImage(leadimage),
                                        ),
                                        Positioned(
                                            left: 0.w,
                                            top: 0.h,
                                            child: Container(
                                              height: 10.h,
                                              width: 10.w,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: invitationStatus ==
                                                          "pending"
                                                      ? Colors.orange
                                                      : invitationStatus ==
                                                              "rejected"
                                                          ? Colors.red
                                                          : invitationStatus ==
                                                                      "accepted" &&
                                                                  leadStatus ==
                                                                      "new"
                                                              ? Colors.purple
                                                              : invitationStatus ==
                                                                          "accepted" &&
                                                                      leadStatus ==
                                                                          "in_progress"
                                                                  ? Colors.blue
                                                                  : invitationStatus ==
                                                                              "accepted" &&
                                                                          leadStatus ==
                                                                              "spam"
                                                                      ? Colors
                                                                          .grey
                                                                      : invitationStatus == "accepted" &&
                                                                              leadStatus ==
                                                                                  "dna"
                                                                          ? Colors
                                                                              .orange
                                                                          : invitationStatus == "accepted" && leadStatus == "completed"
                                                                              ? Colors.green
                                                                              : Colors.blueGrey),
                                            )),
                                      ],
                                    )
                                  : Stack(
                                      children: [
                                        CircleAvatar(
                                          radius: 20,
                                          backgroundColor: Color(0xff758ED5),
                                          child: Text(
                                            leadname![0].toUpperCase(),
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              color: Colors.white,
                                              fontSize: 18.sp,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                            left: 0.w,
                                            top: 0.h,
                                            child: Container(
                                              height: 10.h,
                                              width: 10.w,
                                              decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: invitationStatus ==
                                                          "pending"
                                                      ? Colors.orange
                                                      : invitationStatus ==
                                                              "rejected"
                                                          ? Colors.red
                                                          : invitationStatus ==
                                                                      "accepted" &&
                                                                  leadStatus ==
                                                                      "new"
                                                              ? Colors.purple
                                                              : invitationStatus ==
                                                                          "accepted" &&
                                                                      leadStatus ==
                                                                          "in_progress"
                                                                  ? Colors.blue
                                                                  : invitationStatus ==
                                                                              "accepted" &&
                                                                          leadStatus ==
                                                                              "spam"
                                                                      ? Colors
                                                                          .grey
                                                                      : invitationStatus == "accepted" &&
                                                                              leadStatus ==
                                                                                  "dna"
                                                                          ? Colors
                                                                              .orange
                                                                          : invitationStatus == "accepted" && leadStatus == "completed"
                                                                              ? Colors.green
                                                                              : Colors.blueGrey),
                                            )),
                                      ],
                                    ),
                            ),
                            SizedBox(height: 8.h),
                            Row(
                              children: [
                                if (isAppUser == true)
                                  SvgPicture.asset(
                                    Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? "assets/images/phone_dark.svg"
                                        : "assets/images/phone_light.svg",
                                    height: 10.h,
                                    width: 2.w,
                                  ),
                                // Icon(Icons.phone_android, color: Colors.white, size: 20),
                                if (isAppUser == true) SizedBox(width: 7.w),
                                Text(
                                  leadname != null
                                      ? leadname[0].toUpperCase() +
                                          leadname.substring(1)
                                      : "",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 10.sp,
                                      ),
                                ),
                              ],
                            ),
                            SizedBox(height: 8.h),
                            SizedBox(
                              width: 50.w,
                              height: 60.h,
                              child: Center(
                                child: Text(
                                  invitationStatus == "pending"
                                      ? _translationController.translations["pages"]
                                              ["referral"]['lead_new'] ??
                                          "Doit donner son accord"
                                      : invitationStatus == "rejected"
                                          ? _translationController.translations["pages"]
                                                      ["referral"]
                                                  ['lead_refused'] ??
                                              "a refusé"
                                          : invitationStatus == "accepted" &&
                                                  leadStatus == "new"
                                              ? _translationController.translations["pages"]
                                                          ["referral"]
                                                      ['lead_pending'] ??
                                                  "En cours de traitement"
                                              : invitationStatus == "accepted" &&
                                                      leadStatus ==
                                                          "in_progress"
                                                  ? _translationController
                                                                  .translations["pages"]
                                                              ["referral"]
                                                          ['lead_encours'] ??
                                                      "Contact en cours"
                                                  : invitationStatus == "accepted" &&
                                                          leadStatus == "spam"
                                                      ? _translationController.translations["pages"]["referral"]['spam'] ?? "SPAM"
                                                      : invitationStatus == "accepted" && leadStatus == "dna"
                                                          ? _translationController.translations["pages"]["referral"]['lead_dna'] ?? "Ne répond pas"
                                                          : invitationStatus == "accepted" && leadStatus == "completed"
                                                              ? _translationController.translations["pages"]["referral"]['lead_completed'] ?? "Validé"
                                                              : "Unknown lead status",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 8.sp,
                                      ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            );
          }
        } else if (state is LeadfieulleError) {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return FailureDialog(
                failureMessage: state.msgError.toString(),
              );
            },
          );
        }

        return Container();
      },
    );
  }
}
