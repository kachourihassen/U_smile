import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:timelines/timelines.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:qr_flutter/qr_flutter.dart';

class Invite_user_app extends StatefulWidget {
  const Invite_user_app({Key? key});

  @override
  State<Invite_user_app> createState() => _Invite_user_appState();
}

final TranslationController translationControllers =
    Get.put(TranslationController());

class _Invite_user_appState extends State<Invite_user_app> {
  late Future<String> fetchDataFuture;
  String cleanedUrl = "";

  @override
  void initState() {
    super.initState();
    fetchDataFuture = fetchData();
  }

  Future<String> fetchData() async {
    try {
      String data = await IosController().fetchUrlDatainvite();
      return data.replaceAll('\\', '').replaceAll('"', '');
    } catch (e) {
      print("Error fetching data: $e");
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(
            translationControllers.translations["pages"]["dashboard"]
                    ["app_user"] ??
                "App user",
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
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => DashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => BalenceDashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => LeadfieulleBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => UserBloc((UserService())),
                      ),
                    ],
                    child: Dashbord(),
                  ),
                ),
              );
            },
            child: Padding(
              padding: EdgeInsets.only(left: 7.w),
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/backbtn_dark.svg"
                    : "assets/images/backbtn.svg",
              ),
            ),
          ),
        ),
        drawer: NavigationDrawerWidget(),
        body: SingleChildScrollView(
          child: FutureBuilder<String>(
              future: fetchDataFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Scaffold(
                      backgroundColor: Theme.of(context).colorScheme.background,
                      body: Center(
                        child: LoadingAnimationWidget.inkDrop(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : AppConst.text,
                          size: 35,
                        ),
                      ));
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('Error: ${snapshot.error}'),
                  );
                } else {
                  cleanedUrl = snapshot.data ?? "";
                  return SingleChildScrollView(
                    child: Container(
                      decoration: BoxDecoration(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Theme.of(context).colorScheme.background
                              : AppConst.slidebtnleft.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(22.r)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Image.asset("assets/images/invite_app_user.png"),
                          SizedBox(height: 34.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: Text(
                              translationControllers.translations["pages"]
                                      ["dashboard"]["how_to_invite"] ??
                                  "Comment inviter un proche à te rejoindre ?",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 15.sp,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: Text(
                                translationControllers.translations["pages"]
                                        ["dashboard"]["easy"] ??
                                    "C'est facile !",
                                style: TextStyle(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Color(0xffDEADF9)
                                        : Color(0xffA944F5),
                                    fontSize: 25.sp,
                                    fontWeight: FontWeight.bold)),
                          ),
                          SizedBox(height: 15.h),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 18.w,
                            ),
                            child: Text(
                              translationControllers.translations["pages"]
                                      ["referral"]["your_link"] ??
                                  "Copie le lien ci-dessous ou choisis directement comment tu veux envoyer ton message :",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 15.sp,
                                  ),
                            ),
                          ),
                          SizedBox(
                            height: 50.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Color(0xffD3D3D3).withOpacity(0.16)
                                    : Color(0xff0D006F).withOpacity(0.1),
                              ),
                              child: Column(
                                children: [
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 20.w, vertical: 30.h),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        GestureDetector(
                                            onTap: () async {
                                              var subject =
                                                  translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["share_subject"];
                                              var body = translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["share_body_app_user"] +
                                                  ' ' +
                                                  cleanedUrl;

                                              launchEmail(subject, body);
                                            },
                                            child: SvgPicture.asset(
                                                "assets/images/sendmail.svg")),
                                        GestureDetector(
                                            onTap: () async {
                                              var url = 'sms:?body=' +
                                                  translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["share_body_app_user"] +
                                                  ' ' +
                                                  cleanedUrl;
                                              if (await canLaunch(url)) {
                                                await launch(url);
                                              } else {}
                                            },
                                            child: SvgPicture.asset(
                                                "assets/images/sms.svg")),
                                        GestureDetector(
                                            onTap: () async {
                                              var message = translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["share_body_app_user"] +
                                                  ' ' +
                                                  cleanedUrl;
                                              var url =
                                                  'whatsapp://send?text=${message}';

                                              if (await canLaunch(url)) {
                                                await launch(url);
                                              } else {
                                                // Handle error
                                              }
                                            },
                                            child: SvgPicture.asset(
                                                "assets/images/whatsup.svg")),
                                        GestureDetector(
                                            onTap: () {
                                              Share.share(translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["share_body_app_user"] +
                                                  ' ' +
                                                  cleanedUrl);
                                            },
                                            child: SvgPicture.asset(
                                                "assets/images/share.svg")),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: 20.w, right: 20.w, bottom: 20.h),
                                    child: Obx(
                                      () => TextField(
                                        readOnly: true,
                                        decoration: InputDecoration(
                                          hintText: cleanedUrl,
                                          filled: true,
                                          fillColor:
                                              Theme.of(context).brightness ==
                                                      Brightness.dark
                                                  ? Color(0xffD3D3D3)
                                                      .withOpacity(.16)
                                                  : Color(0xFFFFFFFF)
                                                      .withOpacity(0.65),
                                          suffixIcon: Padding(
                                            padding: EdgeInsets.symmetric(
                                                horizontal: 7.w, vertical: 4.h),
                                            child: GestureDetector(
                                              onTap: () {
                                                Clipboard.setData(ClipboardData(
                                                    text: cleanedUrl));

                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  SnackBar(
                                                    backgroundColor: Theme.of(
                                                                    context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? Colors.black
                                                        : Colors.white,
                                                    content: Text(
                                                      translationControllers
                                                                  .translations[
                                                              "pages"][
                                                          "referral"]["copied"],
                                                      style: TextStyle(
                                                          color: Theme.of(context)
                                                                      .brightness ==
                                                                  Brightness
                                                                      .dark
                                                              ? Colors.white
                                                              : AppConst.text,
                                                          fontFamily:
                                                              "Montserrat"),
                                                    ),
                                                    duration:
                                                        Duration(seconds: 2),
                                                  ),
                                                );
                                              },
                                              child: Container(
                                                height: 36.h,
                                                width: 63.w,
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(
                                                          10.r),
                                                  gradient: LinearGradient(
                                                    colors: [
                                                      Color(0xff511DE3),
                                                      Color(0xffA944F5),
                                                      Color(0xffA944F5),
                                                    ],
                                                    begin: Alignment.centerLeft,
                                                    end: Alignment.centerRight,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["copy"],
                                                    style: TextStyle(
                                                      color: Colors.white,
                                                      fontSize: 10.sp,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 2.0,
                                            ),
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(10.r),
                                            borderSide: BorderSide(
                                              color: Colors.transparent,
                                              width: 2.0,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 20.h),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20.r),
                                color: Theme.of(context).brightness ==
                                        Brightness.dark
                                    ? Color(0xffD3D3D3).withOpacity(0.16)
                                    : Color(0xff0D006F).withOpacity(0.1),
                              ),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 34.w, vertical: 20.h),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 50.w),
                                      child: Container(
                                        width: 250.w,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          border: GradientBoxBorder(
                                            gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              colors: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? [
                                                      Color(0xffA944F5),
                                                      Color(0xffA944F5),
                                                      Color(0xff511DE3),
                                                    ]
                                                  : [
                                                      Color(0xffA944F5),
                                                      Color(0xffA944F5),
                                                      Color(0xff511DE3),
                                                    ],
                                            ),
                                            width: 10,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(30.r),
                                        ),
                                        child: Card(
                                          elevation: 0,
                                          clipBehavior: Clip.antiAlias,
                                          child: QrImageView(
                                            data: cleanedUrl,
                                            version: QrVersions.auto,
                                            backgroundColor: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 10.h,
                                    ),
                                    Text(
                                      translationControllers
                                                  .translations["pages"]
                                              ["dashboard"]["add_demand"] ??
                                          "Tu peux aussi demander à la personne que tu veux parrainer de scanner ce QR code.",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.bold),
                                      textAlign: TextAlign.center,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 18.h),
                          //   child: Container(
                          //     width: double.infinity,
                          //     decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(20.r),
                          //         color: Color(0xffD3D3D3).withOpacity(0.16)),
                          //     child: Padding(
                          //       padding: EdgeInsets.symmetric(
                          //           horizontal: 30.w, vertical: 20.h),
                          //       child: Container(
                          //         decoration: BoxDecoration(
                          //           gradient: LinearGradient(
                          //             begin: Alignment.topCenter,
                          //             end: Alignment.bottomCenter,
                          //             colors: Theme.of(context).brightness ==
                          //                     Brightness.dark
                          //                 ? [
                          //                     Color(0xffA944F5),
                          //                     Color(0xffA944F5),
                          //                     Color(0xff511DE3),
                          //                   ]
                          //                 : [
                          //                     Color(0xffA944F5),
                          //                     Color(0xffA944F5),
                          //                     Color(0xff511DE3),
                          //                   ],
                          //           ),
                          //           borderRadius: BorderRadius.circular(30.r),
                          //           border: Border.all(
                          //             color: Color(0xFFE3E3E3).withOpacity(0.2),
                          //             width: .1,
                          //           ),
                          //         ),
                          //         child: Padding(
                          //           padding: const EdgeInsets.only(top: 10),
                          //           child: Column(
                          //             children: [
                          //               Center(
                          //                 child: Card(
                          //                   clipBehavior: Clip.antiAlias,
                          //                   child: QrImageView(
                          //                     data: cleanedUrl,
                          //                     version: QrVersions.auto,
                          //                     size: 170.0,
                          //                     backgroundColor: Colors.white,
                          //                   ),
                          //                 ),
                          //               ),
                          //             ],
                          //           ),
                          //         ),
                          //       ),
                          //     ),
                          //   ),
                          // ),
                          SizedBox(
                            height: 25.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: Text(
                              translationControllers.translations["pages"]
                                      ["dashboard"]["proche_click"] ??
                                  "Quand ton proche clique sur le lien :",
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      fontSize: 18.sp,
                                      fontWeight: FontWeight.bold),
                            ),
                          ),
                          SizedBox(
                            height: 25.h,
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 18.w),
                            child: FixedTimeline(
                              children: [
                                TimelineTile(
                                  nodeAlign: TimelineNodeAlign.start,
                                  contents: Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: Text(
                                      translationControllers
                                                      .translations["pages"]
                                                  ["dashboard"]
                                              ["app_explication"] ??
                                          "Il reçoit une explication de la U-APP",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 15.sp,
                                          ),
                                    ),
                                  ),
                                  node: TimelineNode(
                                    indicator: OutlinedDotIndicator(
                                      child: Center(
                                        child: Text(
                                          "1",
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff52EBFF)
                                                  : Color(0xffA944F5),
                                              fontSize: 18.sp),
                                        ),
                                      ),
                                      size: 47,
                                      backgroundColor: Colors.transparent,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Color(0xff52EBFF)
                                          : Color(0xffA944F5),
                                      borderWidth: 2,
                                    ),
                                  ),
                                ),
                                TimelineTile(
                                  nodeAlign: TimelineNodeAlign.start,
                                  contents: Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: Text(
                                      translationControllers
                                                  .translations["pages"]
                                              ["dashboard"]["two_click_insc"] ??
                                          "Il s’inscrit en deux clics.",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 15.sp,
                                          ),
                                    ),
                                  ),
                                  node: TimelineNode(
                                    indicator: OutlinedDotIndicator(
                                      child: Center(
                                        child: Text(
                                          "2",
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff52EBFF)
                                                  : Color(0xffA944F5),
                                              fontSize: 18.sp),
                                        ),
                                      ),
                                      size: 47,
                                      backgroundColor: Colors.transparent,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Color(0xff52EBFF)
                                          : Color(0xffA944F5),
                                      borderWidth: 2,
                                    ),
                                    startConnector: Padding(
                                      padding: EdgeInsets.only(top: 0.h),
                                      child: SizedBox(
                                        height: 40.0,
                                        child: DashedLineConnector(
                                          dash: 3,
                                          gap: 10,
                                          thickness: 1,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Color(0xff52EBFF)
                                              : Color(0xffA944F5),
                                        ),
                                      ),
                                    ),
                                    endConnector: Padding(
                                      padding: EdgeInsets.only(top: 0.h),
                                      child: SizedBox(
                                        height: 40.0,
                                        child: DashedLineConnector(
                                          dash: 3,
                                          gap: 10,
                                          thickness: 1,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Color(0xff52EBFF)
                                              : Color(0xffA944F5),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                TimelineTile(
                                  nodeAlign: TimelineNodeAlign.start,
                                  contents: Padding(
                                    padding: EdgeInsets.only(left: 10.w),
                                    child: Text(
                                      translationControllers
                                                  .translations["pages"]
                                              ["dashboard"]["receive_notif"] ??
                                          "Il rejoint ton équipe et tu reçois une notif!",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 15.sp,
                                          ),
                                    ),
                                  ),
                                  node: TimelineNode(
                                    indicator: OutlinedDotIndicator(
                                      child: Center(
                                        child: Text(
                                          "3",
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff52EBFF)
                                                  : Color(0xffA944F5),
                                              fontSize: 18.sp),
                                        ),
                                      ),
                                      size: 47,
                                      backgroundColor: Colors.transparent,
                                      color: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? Color(0xff52EBFF)
                                          : Color(0xffA944F5),
                                      borderWidth: 2,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(
                            height: 100.h,
                          ),
                        ],
                      ),
                    ),
                  );
                }
              }),
        ),
      ),
    );
  }

  Future<void> launchEmail(String subject, String body) async {
    final Uri _emailLaunchUri = Uri(
      scheme: 'mailto',
      queryParameters: {
        'subject': subject,
        'body': body,
      },
    );

    final url = _emailLaunchUri.toString().replaceAll("+", "%20");

    if (await canLaunch(url)) {
      await launch(url);
    } else {
      print('Impossible de lancer l\'application de messagerie.');
    }
  }
}
