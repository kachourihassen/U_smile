import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:timelines/timelines.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:share_plus/share_plus.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';

class Parrinage_ios extends StatefulWidget {
  const Parrinage_ios({Key? key});

  @override
  State<Parrinage_ios> createState() => _Parrinage_iosState();
}

final TranslationController translationControllers =
    Get.put(TranslationController());

class _Parrinage_iosState extends State<Parrinage_ios> {
  late Future<String> fetchDataFuture;
  String cleanedUrl = "";

  @override
  void initState() {
    super.initState();
    fetchDataFuture = fetchData();
  }

  Future<String> fetchData() async {
    try {
      String data = await IosController().fetchUrlData();
      return data.replaceAll('\\', '').replaceAll('"', '');
    } catch (e) {
      print("Error fetching data: $e");
      return "";
    }
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        drawer: NavigationDrawerWidget(),
        body: Stack(children: [
          SingleChildScrollView(
            child: FutureBuilder<String>(
                future: fetchDataFuture,
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Scaffold(
                        backgroundColor:
                            Theme.of(context).colorScheme.background,
                        body: Center(
                          child: LoadingAnimationWidget.inkDrop(
                            color:
                                Theme.of(context).brightness == Brightness.dark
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
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? Theme.of(context).colorScheme.background
                                    : AppConst.slidebtnleft.withOpacity(0.12),
                            borderRadius: BorderRadius.circular(22.r)),
                        child: Column(
                          children: [
                            Image.asset("assets/images/parrainage_ios.png"),

                            SizedBox(height: 24.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18.w),
                              child: Text(
                                translationControllers.translations["pages"]
                                        ["referral"]["add_friend"] ??
                                    "Comment aider un proche grâce à la U-App ?",
                                textAlign: TextAlign.left,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        fontSize: 22.sp,
                                        fontWeight: FontWeight.bold),
                              ),
                            ),

                            SizedBox(height: 11.h),
                            Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: 18.w,
                              ),
                              child: Text(
                                translationControllers.translations["pages"]
                                        ["referral"]["body_refer_friend"] ??
                                    "C’est facile ! La U-app te permet d’aider tes proches en leur partageant des promotions exclusives sur des produits et services du quotidien. Quand l’un de tes proches profite d’une promotion, tu gagnes des U-coins !",
                                textAlign: TextAlign.start,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                      fontSize: 13.sp,
                                    ),
                              ),
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18.w),
                              child: Text(
                                translationControllers.translations["pages"]
                                    ["referral"]["your_link"],
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyLarge
                                    ?.copyWith(
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.bold),
                              ),
                            ),
                            SizedBox(
                              height: 14.h,
                            ),

                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18.w),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? [
                                            Color(0xff0D006F).withOpacity(0.2),
                                            Color(0xFF080F6C).withOpacity(0.2),
                                          ]
                                        : [
                                            Color(0xff0D006F).withOpacity(0.1),
                                            Color(0xFF080F6C).withOpacity(0.1),
                                          ],
                                  ),
                                  borderRadius: BorderRadius.circular(20.r),
                                  border: Border.all(
                                    color: Color(0xFFE3E3E3).withOpacity(0.2),
                                    width: 1,
                                  ),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(18.0),
                                  child: Column(
                                    children: [
                                      // Text(
                                      //   translationControllers
                                      //               .translations["pages"]
                                      //           ["referral"]["link_text"] ??
                                      //       "Partage ce lien à un maximum de personnes et gagne des U-Coins quand elles acceptent la promotion.",
                                      //   textAlign: TextAlign.center,
                                      //   style: Theme.of(context)
                                      //       .textTheme
                                      //       .bodyLarge
                                      //       ?.copyWith(
                                      //         fontSize: 12.sp,
                                      //       ),
                                      // ),
                                      SizedBox(
                                        height: 15.h,
                                      ),
                                      Row(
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
                                                        ["share_body"] +
                                                    ' ' +
                                                    cleanedUrl;
                                                // var url =
                                                //     'mailto:?subject=${subject}&body=${body}';
                                                // if (await canLaunch(url)) {
                                                //   await launch(url);
                                                // } else {
                                                //   // Handle error
                                                // }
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
                                                        ["share_body"] +
                                                    ' ' +
                                                    cleanedUrl;
                                                if (await canLaunch(url)) {
                                                  await launch(url);
                                                } else {
                                                  // Handle error
                                                }
                                              },
                                              child: SvgPicture.asset(
                                                  "assets/images/sms.svg")),
                                          GestureDetector(
                                              onTap: () async {
                                                var message = translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["share_body"] +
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
                                                        ["share_body"] +
                                                    ' ' +
                                                    cleanedUrl);
                                              },
                                              child: SvgPicture.asset(
                                                  "assets/images/share.svg")),
                                        ],
                                      ),
                                      SizedBox(
                                        height: 30.h,
                                      ),
                                      Obx(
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
                                                  horizontal: 7.w,
                                                  vertical: 4.h),
                                              child: GestureDetector(
                                                onTap: () {
                                                  Clipboard.setData(
                                                      ClipboardData(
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
                                                      begin:
                                                          Alignment.centerLeft,
                                                      end:
                                                          Alignment.centerRight,
                                                    ),
                                                  ),
                                                  child: Center(
                                                    child: Text(
                                                      translationControllers
                                                                  .translations[
                                                              "pages"]
                                                          ["referral"]["copy"],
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
                                                  BorderRadius.circular(6.r),
                                              borderSide: BorderSide(
                                                color: Theme.of(context)
                                                            .brightness ==
                                                        Brightness.dark
                                                    ? Color(0xffD3D3D3)
                                                        .withOpacity(.16)
                                                    : Color(0xFFFFFFFF)
                                                        .withOpacity(0.65),
                                                width: 1,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 28.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18.w),
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20.r),
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Color(0xffD3D3D3).withOpacity(0.16)
                                      : AppConst.slidebtnleft.withOpacity(0.12),
                                ),
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 12.w, vertical: 13.h),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        'assets/images/thumbs_up.png',
                                        height: 74.h,
                                        width: 71.w,
                                      ),
                                      SizedBox(
                                          width: 10
                                              .w), 
                                      Flexible(
                                        fit: FlexFit
                                            .tight,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["validated_promo"] ??
                                                  "Un de tes proches a validé sa promo ?",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 17.sp,
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                            ),
                                            Text(
                                              translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["explore_ucoins"] ??
                                                  "Découvre ci-dessous le nombre de U-Coins que tu vas recevoir :",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 13.sp,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 50.h),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 18.w),
                              child: FixedTimeline(
                                children: [
                                  TimelineTile(
                                    nodeAlign: TimelineNodeAlign.start,
                                    contents: RewardContainer(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w, vertical: 16.h),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              translationControllers
                                                          .translations["pages"]
                                                      ["referral"]["gsm"] ??
                                                  "GSM,Internet et TV",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                      fontSize: 14.sp,
                                                      fontWeight:
                                                          FontWeight.bold),
                                            ),
                                            SizedBox(height: 5.h),
                                            Text(
                                              translationControllers
                                                              .translations[
                                                          "pages"]["referral"]
                                                      ["best_offer"] ??
                                                  "les meilleurs offres négociées avec bienveillance par nos experts",
                                              style: Theme.of(context)
                                                  .textTheme
                                                  .bodyLarge
                                                  ?.copyWith(
                                                    fontSize: 13.sp,
                                                  ),
                                            ),
                                            SizedBox(height: 5.h),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/coins_parr.png",
                                                  height: 29.h,
                                                  width: 27.w,
                                                ),
                                                SizedBox(
                                                  width: 5.w,
                                                ),
                                                Flexible(
                                                    child: Text(
                                                  translationControllers
                                                                  .translations[
                                                              "pages"]["referral"]
                                                          ["gsm_reward"] ??
                                                      "De 5 à 20 U-Coins par service sélectionné",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.copyWith(
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ))
                                              ],
                                            ),
                                            SizedBox(
                                              height: 10.h,
                                            ),
                                            Row(
                                              children: [
                                                Image.asset(
                                                  "assets/images/notes_parr.png",
                                                  height: 29.h,
                                                  width: 27.w,
                                                ),
                                                SizedBox(
                                                  width: 5.w,
                                                ),
                                                Flexible(
                                                    child: Text(
                                                  translationControllers
                                                                  .translations[
                                                              "pages"]["referral"]
                                                          ["gsm_note"] ??
                                                      "1 abonnement GSM = 1 service 1 / abonnement internet = 1 service / 1 contrat peut contenir plusieurs services",
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodyLarge
                                                      ?.copyWith(
                                                          fontSize: 13.sp,
                                                          fontWeight:
                                                              FontWeight.bold),
                                                ))
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    node: TimelineNode(
                                      indicatorPosition: 0,
                                      indicator: Padding(
                                        padding: EdgeInsets.only(top: 10.h),
                                        child: Container(
                                          height: 55.h,
                                          width: 55.w,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(
                                                "assets/images/gsm_parrainage.png"),
                                          ),
                                        ),
                                      ),
                                      endConnector: Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 8, top: 10),
                                        child: DashedLineConnector(
                                          thickness: 1,
                                          dash: 5,
                                          gap: 8,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ///////////////////////////////////////////////////////////
                                  TimelineTile(
                                    nodeAlign: TimelineNodeAlign.start,
                                    contents: RewardContainer(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w, vertical: 16.h),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["gaz_elect"] ??
                                                    "Gaz et Électricité",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                              SizedBox(height: 5.h),
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["gaz_elect_body"] ??
                                                    "Offre un audit énergétique gratuit et sans enagement.",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      fontSize: 13.sp,
                                                    ),
                                              ),
                                              SizedBox(height: 5.h),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/coins_parr.png",
                                                    height: 29.h,
                                                    width: 27.w,
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  Flexible(
                                                      child: Text(
                                                    translationControllers
                                                                    .translations[
                                                                "pages"]["referral"]
                                                            ["gaz_reward"] ??
                                                        "De 5 à 20 U-Coins par compteur (gaz et électricité) ",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                            fontSize: 13.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ))
                                                ],
                                              ),
                                            ]),
                                      ),
                                    ),
                                    node: TimelineNode(
                                      indicatorPosition: 0,
                                      indicator: Padding(
                                        padding: EdgeInsets.only(top: 10.h),
                                        child: Container(
                                          height: 55.h,
                                          width: 55.w,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(
                                                "assets/images/energie_parrainage.png"),
                                          ),
                                        ),
                                      ),
                                      // startConnector: Padding(
                                      //   padding: const EdgeInsets.only(
                                      //       bottom: 8, top: 10),
                                      //   child: DashedLineConnector(
                                      //     thickness: 1,
                                      //     dash: 5,
                                      //     gap: 8,
                                      //     color: Colors.white,
                                      //   ),
                                      // ),
                                      endConnector: Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 8, top: 8),
                                        child: DashedLineConnector(
                                          thickness: 1,
                                          dash: 5,
                                          gap: 8,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      ),
                                    ),
                                  ),
                                  ///////////////////////////////////////////////////
                                  TimelineTile(
                                    nodeAlign: TimelineNodeAlign.start,
                                    contents: RewardContainer(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w, vertical: 16.h),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["solar_sys"] ??
                                                    "Panneaux solaires, Pompes à chaleur, Bornes électriques",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                              SizedBox(height: 5.h),
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["solar_sys_body"] ??
                                                    "Le meilleur de l'énergie durable avec nos experts passionnés ",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      fontSize: 13.sp,
                                                    ),
                                              ),
                                              SizedBox(height: 5.h),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/coins_parr.png",
                                                    height: 29.h,
                                                    width: 27.w,
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  Flexible(
                                                      child: Text(
                                                    translationControllers
                                                                    .translations[
                                                                "pages"]["referral"]
                                                            [
                                                            "solar_sys_reward"] ??
                                                        "De 60 à 150 U-Coins... et plus encore",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                            fontSize: 13.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ))
                                                ],
                                              ),
                                            ]),
                                      ),
                                    ),
                                    node: TimelineNode(
                                      indicatorPosition: 0,
                                      indicator: Padding(
                                        padding: EdgeInsets.only(top: 10.h),
                                        child: Container(
                                          height: 55.h,
                                          width: 55.w,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(
                                                "assets/images/solar_parrainge.png"),
                                          ),
                                        ),
                                      ),
                                      startConnector: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 8),
                                        child: DashedLineConnector(
                                          thickness: 1,
                                          dash: 5,
                                          gap: 8,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      ),
                                      endConnector: Padding(
                                        padding: const EdgeInsets.only(
                                            bottom: 8, top: 8),
                                        child: DashedLineConnector(
                                          thickness: 1,
                                          dash: 5,
                                          gap: 8,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      ),
                                    ),
                                  ),
                                  //////////////////////////////////////////////////////////
                                  TimelineTile(
                                    nodeAlign: TimelineNodeAlign.start,
                                    contents: RewardContainer(
                                      child: Padding(
                                        padding: EdgeInsets.symmetric(
                                            horizontal: 15.w, vertical: 16.h),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["insurance"] ??
                                                    "Assurance",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                        fontSize: 14.sp,
                                                        fontWeight:
                                                            FontWeight.bold),
                                              ),
                                              SizedBox(height: 5.h),
                                              Text(
                                                translationControllers
                                                                .translations[
                                                            "pages"]["referral"]
                                                        ["insurance_body"] ??
                                                    "Un check-up des assurances permet de faire baisser ses primes jusqu’à 30%… ça, c’est un super cadeau à offrir ! ",
                                                style: Theme.of(context)
                                                    .textTheme
                                                    .bodyLarge
                                                    ?.copyWith(
                                                      fontSize: 13.sp,
                                                    ),
                                              ),
                                              SizedBox(height: 5.h),
                                              Row(
                                                children: [
                                                  Image.asset(
                                                    "assets/images/coins_parr.png",
                                                    height: 29.h,
                                                    width: 27.w,
                                                  ),
                                                  SizedBox(
                                                    width: 5.w,
                                                  ),
                                                  Flexible(
                                                      child: Text(
                                                    translationControllers
                                                                    .translations[
                                                                "pages"]["referral"]
                                                            [
                                                            "insurance_reward"] ??
                                                        "De 3 à 60 U-Coins par compteur assurance sélectionnée ",
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                            fontSize: 13.sp,
                                                            fontWeight:
                                                                FontWeight
                                                                    .bold),
                                                  ))
                                                ],
                                              ),
                                            ]),
                                      ),
                                    ),
                                    node: TimelineNode(
                                      indicatorPosition: 0,
                                      indicator: Padding(
                                        padding: EdgeInsets.only(top: 10.h),
                                        child: Container(
                                          height: 55.h,
                                          width: 55.w,
                                          decoration: BoxDecoration(
                                              shape: BoxShape.circle,
                                              color: Colors.white),
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Image.asset(
                                                "assets/images/safety_parrainage.png"),
                                          ),
                                        ),
                                      ),
                                      startConnector: Padding(
                                        padding:
                                            const EdgeInsets.only(bottom: 8),
                                        child: DashedLineConnector(
                                          thickness: 1,
                                          dash: 5,
                                          gap: 8,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(height: 200.h),
                          ],
                        ),
                      ),
                    );
                  }
                }),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: height * .8,
            ),
            child: const MyMenu(
              img1: 'home.png',
              img2: 'quiz.png',
              img3: 'invit_Select.svg',
              img4: 'u_smile.png',
              img5: 'ranking.png',
            ),
          ),
        ]),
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

class RewardContainer extends StatelessWidget {
  final Widget child;

  const RewardContainer({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 10.w,
        top: 10.h,
      ),
      child: Container(
        width: 292.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: Color(0xffE3E3E3).withOpacity(0.40),
            width: 0.5,
          ),
          gradient: LinearGradient(
            colors: [
              Color(0xff250DDE).withOpacity(0.2),
              Color(0xff080F6C).withOpacity(0.2),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: child, 
      ),
    );
  }
}
