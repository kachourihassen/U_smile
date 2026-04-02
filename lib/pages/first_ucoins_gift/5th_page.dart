import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/first_ucoins_gift/6th_page.dart';
import 'package:usmile/widgets/button_widget.dart';

class FifthPage extends StatefulWidget {
  const FifthPage({super.key});

  @override
  State<FifthPage> createState() => _FifthPageState();
}

class _FifthPageState extends State<FifthPage> {
  final TranslationController _translationController =
      Get.put(TranslationController());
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
    return Scaffold(
        body: FutureBuilder<String>(
            future: fetchDataFuture,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return Center(
                  child: LoadingAnimationWidget.inkDrop(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white
                        : AppConst.text,
                    size: 35,
                  ),
                );
              } else if (snapshot.hasError) {
                return Center(
                  child: Text('Error: ${snapshot.error}'),
                );
              } else {
                cleanedUrl = snapshot.data ?? "";
                return Container(
                  decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [
                    Color(0xff33006F).withOpacity(0.28),
                    Color(0xff4900AD).withOpacity(0.28),
                  ], begin: Alignment.topCenter, end: Alignment.bottomCenter)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 80.h),
                      Padding(
                        padding: EdgeInsets.only(left: 30.w, right: 30.w),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["welcome"] ??
                                  "Bienvenue",
                              style: TextStyle(
                                  fontSize: 40.sp,
                                  color: Color(0xffE0AFFF),
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["good_luck"] ??
                                  "et bonne chance !!",
                              style: TextStyle(
                                  fontSize: 35.sp,
                                  color: Color(0xffE0AFFF),
                                  fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 15.h),
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["occasion"] ??
                                  "Ne manque pas cette occasion unique.",
                              style: TextStyle(
                                  fontSize: 17.sp, color: Colors.white),
                            ),
                            SizedBox(height: 15.h),
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["booster"] ??
                                  "booster ton solde de u-coins dès ton arrivée",
                              style: TextStyle(
                                  fontSize: 17.sp,
                                  color: Color(0xffE0AFFF),
                                  fontWeight: FontWeight.bold),
                            ),
                            Text(
                              _translationController.translations["pages"]
                                      ["first_ucoins_gift"]["share_link"] ??
                                  "Partage vite ce lien à 3 personnes et Commence à accumuler des U-coins!",
                              style: TextStyle(
                                  fontSize: 17.sp, color: Colors.white),
                            ),
                            SizedBox(height: 30.h),
                          ],
                        ),
                      ),
                      Obx(
                        () => Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: TextField(
                            readOnly: true,
                            decoration: InputDecoration(
                              hintText: cleanedUrl,
                              filled: true,
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xffD3D3D3).withOpacity(0.16)
                                  : Color(0xFFFFFFFF).withOpacity(0.65),
                              suffixIcon: Padding(
                                padding: EdgeInsets.symmetric(
                                    horizontal: 7.w, vertical: 4.h),
                                child: GestureDetector(
                                  onTap: () {
                                    Clipboard.setData(
                                        ClipboardData(text: cleanedUrl));

                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        backgroundColor:
                                            Theme.of(context).brightness ==
                                                    Brightness.dark
                                                ? Colors.black
                                                : Colors.white,
                                        content: Text(
                                          _translationController
                                                  .translations["pages"]
                                              ["referral"]["copied"],
                                          style: TextStyle(
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                              fontFamily: "Montserrat"),
                                        ),
                                        duration: Duration(seconds: 2),
                                      ),
                                    );
                                  },
                                  child: Container(
                                    height: 36.h,
                                    width: 63.w,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10.r),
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
                                        _translationController
                                                .translations["pages"]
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
                                borderRadius: BorderRadius.circular(12.r),
                                borderSide: BorderSide(
                                  color: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? Color(0xffD3D3D3).withOpacity(0.0)
                                      : Color(0xFFFFFFFF).withOpacity(0.65),
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 200.h),
                      Center(
                        child: Button_swipe(
                          title: _translationController.translations["pages"]
                                  ["create_profile"]["next_step"] ??
                              "Suivant",
                          action: () { 
                            Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                    builder: (BuildContext context) =>
                                        SixthPage()));
                          },
                        ),
                      ),
                    ],
                  ),
                );
              }
            }));
  }
}
