// ignore_for_file: camel_case_types, must_be_immutable
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_bloc.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_event.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/core/widgets/custom_dialog_succes.dart';
import 'package:usmile/core/widgets/rounded_container.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/parrinage/widgets/dots_row.dart';

class Parrinage_telecom extends StatefulWidget {
  String? email;
  String? phone;
  String? sex;
  String? nom;
  String? prenom;
  String? datenes;
  String? lang;
  Parrinage_telecom({
    super.key,
    this.email,
    this.phone,
    this.sex,
    this.nom,
    this.prenom,
    this.datenes,
    this.lang,
  });

  @override
  State<Parrinage_telecom> createState() => _Parrinage_telecomState();
}

ValueNotifier<bool> isChecked = ValueNotifier<bool>(false);

class _Parrinage_telecomState extends State<Parrinage_telecom> {
  MixPartnerDashbordBloc? _mixpartnerBloc;
  BlocParrainageBloc? _blocParrainageBloc;
  Set<int> selectedCardIndices = Set<int>();
  Set<int> selectedCardIndicesicon = Set<int>();
  final TranslationController translationController =
      Get.put(TranslationController());
  late int currentLocal = 1;

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    _mixpartnerBloc = BlocProvider.of<MixPartnerDashbordBloc>(context);
    _mixpartnerBloc!.add(DoMixPartnerdashEvent());
    _blocParrainageBloc = BlocProvider.of<BlocParrainageBloc>(context);
    _loadCurrentLocal();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
          child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
        child: Container(
          width: 372.w,
          decoration: BoxDecoration(
              color: AppConst.slidebtnleft.withOpacity(0.12),
              borderRadius: BorderRadius.circular(22.r)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
                child: Align(
                  alignment: Alignment.topLeft,
                  child: GestureDetector(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? "assets/images/backbtn_dark.svg" 
                          : "assets/images/backbtn.svg", 
                    ),
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Padding(
                    padding: EdgeInsets.only(top: 40.h, right: 12.w),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/1.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                    ),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/2.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  const Center(child: RoundedContainer()),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 20.h,
                    ),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/3.jpg"),
                      ),
                    ),
                  ),
                  SizedBox(width: 10),
                  Padding(
                    padding: EdgeInsets.only(top: 40.h, left: 12.w),
                    child: Container(
                      width: 45,
                      height: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle, 
                        color: Colors.transparent,
                        border: Border.all(color: Colors.white),
                      ),
                      child: ClipOval(
                        child: Image.asset("assets/images/4.jpg"),
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 24.h),
              Padding(
                padding: const EdgeInsets.only(left: 50, right: 50),
                child: Text(
                  translationController.translations["pages"]["referral"]
                      ["save"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 25.sp,
                      ),
                ),
              ),
              SizedBox(
                height: 18.h,
              ),
              const DotsRow(
                firstContainer: Colors.white,
                secondContainer: Colors.white,
                thirdContainer: AppConst.slidebtncenter,
              ),
              SizedBox(height: 33.h),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 40.w,
                ),
                child: Text(
                  translationController.translations["pages"]["referral"]
                      ["step3_paragraph"],
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                        fontSize: 13.sp,
                      ),
                ),
              ),
              Container(
                padding: EdgeInsets.only(left: 12.w, right: 12.w),
                child: Column(
                  children: [
                    BlocBuilder<MixPartnerDashbordBloc, BlocParrainageState>(
                      builder: (context, state) {
                        if (state is MixPartnerLoading) {
                          return Center(
                            child: LoadingAnimationWidget.inkDrop(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                              size: 35,
                            ),
                          );
                        } else if (state is MixPartnerSuccess) {
                          return Column(
                            children: [
                              SizedBox(
                                height: 10.h,
                              ),
                              // ElevatedButton(
                              //   onPressed: () {
                              //     // Select all cards
                              //     setState(() {
                              //       selectedCardIndices.clear();
                              //       selectedCardIndicesicon.clear();
                              //       for (int i = 0;
                              //           i < state.mixpartner!.length;
                              //           i++) {
                              //         selectedCardIndices.add(i);
                              //         selectedCardIndicesicon
                              //             .add(state.mixpartner![i].id!);
                              //       }
                              //     });
                              //   },
                              //   child: const Text(
                              //     'Select All',
                              //     style: TextStyle(color: Colors.black),
                              //   ),
                              // ),
                              ElevatedButton(
                                onPressed: () {
                                  setState(() {
                                  
                                    if (selectedCardIndices.length ==
                                        state.mixpartner!.length) {
                                      selectedCardIndices.clear();
                                      selectedCardIndicesicon.clear();
                                    } else {
                                      selectedCardIndices.clear();
                                      selectedCardIndicesicon.clear();
                                      for (int i = 0;
                                          i < state.mixpartner!.length;
                                          i++) {
                                        selectedCardIndices.add(i);
                                        selectedCardIndicesicon
                                            .add(state.mixpartner![i].id!);
                                      }
                                    }
                                  });
                                },
                                style: ButtonStyle(
                                  fixedSize: MaterialStateProperty.all(
                                      Size(300.w, 50.h)),
                                  backgroundColor: MaterialStateProperty.all(
                                    Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? AppConst.slidebtncenter
                                        : AppConst.text,
                                  ),
                                  shape: MaterialStateProperty.all(
                                    RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(
                                          10),
                                    ),
                                  ),
                                ),
                                child: Text(
                                  translationController.translations["pages"]
                                      ["referral"]["products_listed"],
                                  style: TextStyle(
                                      fontFamily: "Montserrat",
                                      fontSize: 14.sp,
                                      color: Colors.white),
                                ),
                              ),
                              SizedBox(height: 10.h),
                              SingleChildScrollView(
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: state.mixpartner!.length,
                                  itemBuilder: (context, index) {
                                    final mixPartner = state.mixpartner![index];
                                    return GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (selectedCardIndices
                                              .contains(index)) {
                                            selectedCardIndices.remove(index);
                                            selectedCardIndicesicon.remove(
                                              mixPartner.id!,
                                            );
                                          } else {
                                            selectedCardIndices.add(index);
                                            selectedCardIndicesicon
                                                .add(mixPartner.id!);
                                          }
                                        });
                                      },
                                      child: Container(
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            color: selectedCardIndices
                                                    .contains(index)
                                                ? const Color(0xff9F7FFF)
                                                : Colors.transparent,
                                            width: 2.0,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Card(
                                          color: const Color(0xFFFEFDFF),
                                          child: ListTile(
                                            leading: mixPartner.icon != null
                                                ? CircleAvatar(
                                                    backgroundColor:
                                                        const Color.fromARGB(
                                                                255,
                                                                184,
                                                                180,
                                                                180)
                                                            .withOpacity(0.2),
                                                    radius: 40.r,
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              15),
                                                      child: Image.network(
                                                        mixPartner.icon!,
                                                      ),
                                                    ),
                                                  )
                                                : CircleAvatar(
                                                    radius: 40,
                                                    backgroundColor:
                                                        const Color.fromARGB(
                                                                255,
                                                                184,
                                                                180,
                                                                180)
                                                            .withOpacity(0.2),
                                                    child: Text(
                                                      mixPartner.label
                                                          .toString()[0]
                                                          .toUpperCase(),
                                                    ),
                                                  ),
                                            title: Text(
                                              mixPartner.label.toString(),
                                              // modifyName(
                                              //     mixPartner.name.toString()),
                                              style: TextStyle(
                                                  fontSize: 15.sp,
                                                  color: AppConst.text),
                                            ),
                                            subtitle: Text(
                                              mixPartner.translation!.data!
                                                  .name![currentLocal].value
                                                  .toString(),
                                              // modifyInterestedIn(
                                              //   mixPartner.label.toString(),
                                              // ),
                                              style: TextStyle(
                                                  fontSize: 15.sp,
                                                  color: AppConst.text),
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // SingleChildScrollView(
                              //   child: GridView.count(
                              //     padding: EdgeInsets.zero,
                              //     crossAxisCount: 2,
                              //     crossAxisSpacing: 10.0,
                              //     mainAxisSpacing: 20.0,
                              //     shrinkWrap: true,
                              //     physics: const NeverScrollableScrollPhysics(),
                              //     children: state.mixpartner!
                              //         .asMap()
                              //         .entries
                              //         .map((entry) {
                              //       final int index = entry.key;
                              //       final mixPartner = entry.value;
                              //       return GestureDetector(
                              //         onTap: () {
                              //           setState(() {
                              //             if (selectedCardIndices
                              //                 .contains(index)) {
                              //               selectedCardIndices.remove(index);
                              //               selectedCardIndicesicon.remove(
                              //                 mixPartner.id!,
                              //               );
                              //             } else {
                              //               selectedCardIndices.add(index);
                              //               selectedCardIndicesicon
                              //                   .add(mixPartner.id!);
                              //             }
                              //           });
                              //         },
                              //         child: Container(
                              //           decoration: BoxDecoration(
                              //             border: Border.all(
                              //               color: selectedCardIndices
                              //                       .contains(index)
                              //                   ? const Color(0xff9F7FFF)
                              //                   : Colors.transparent,
                              //               width: 2.0,
                              //             ),
                              //             borderRadius:
                              //                 BorderRadius.circular(20),
                              //           ),
                              //           child: Card(
                              //             color: const Color(0xFFFEFDFF),
                              //             child: Column(
                              //               children: [
                              //                 SizedBox(
                              //                   height: 4.h,
                              //                 ),
                              //                 mixPartner.icon != null
                              //                     ? CircleAvatar(
                              //                         backgroundColor:
                              //                             const Color.fromARGB(
                              //                                     255,
                              //                                     184,
                              //                                     180,
                              //                                     180)
                              //                                 .withOpacity(0.2),
                              //                         radius: 40.r,
                              //                         child: Padding(
                              //                           padding:
                              //                               const EdgeInsets
                              //                                   .all(8.0),
                              //                           child: Image.network(
                              //                             mixPartner.icon!,
                              //                           ),
                              //                         ),
                              //                       )
                              //                     : CircleAvatar(
                              //                         radius: 40,
                              //                         backgroundColor:
                              //                             const Color.fromARGB(
                              //                                     255,
                              //                                     184,
                              //                                     180,
                              //                                     180)
                              //                                 .withOpacity(0.2),
                              //                         child: Text(
                              //                           mixPartner.label
                              //                               .toString()[0]
                              //                               .toUpperCase(),
                              //                         ),
                              //                       ),
                              //                 SizedBox(
                              //                   height: 10.h,
                              //                 ),
                              //                 Text(
                              //                   mixPartner.name.toString(),
                              //                   style: TextStyle(
                              //                       fontSize: 15.sp,
                              //                       color: AppConst.text),
                              //                 ),
                              //                 SizedBox(
                              //                   height: 10.h,
                              //                 ),
                              //                 Text(
                              //                   mixPartner.label.toString(),
                              //                   style: TextStyle(
                              //                       fontSize: 15.sp,
                              //                       color: AppConst.text),
                              //                 ),
                              //               ],
                              //             ),
                              //           ),
                              //         ),
                              //       );
                              //     }).toList(),
                              //   ),
                              // ),
                            ],
                          );
                        } else if (state is MixPartnerError) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                failureMessage: state.msgError.toString(),
                              );
                            },
                          );

                          return Container();
                        }

                        return Container();
                      },
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 45.h,
              ),
              BlocListener<BlocParrainageBloc, BlocParrainageState>(
                listener: (context, state) {
                  if (state is BlocParrainageLoading) {
                    Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : AppConst.text,
                        size: 35,
                      ),
                    );
                  } else if (state is BlocParrainageSuccessful) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return SuccesDialog(
                          onDismissed: () {
                            // setState(() {
                            //   widget.email = null;
                            //   widget.phone = null;
                            //   widget.sex = null;
                            //   widget.nom = null;
                            //   widget.prenom = null;
                            //   widget.datenes = null;
                            //   widget.lang = null;
                            // });
                            Navigator.of(context).pushReplacement(
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          DashbordBloc((DashRepo())),
                                    ),
                                    BlocProvider(
                                      create: (context) =>
                                          BalenceDashbordBloc((DashRepo())),
                                    ),
                                    BlocProvider(
                                      create: (context) =>
                                          LeadfieulleBloc((DashRepo())),
                                    ),
                                    BlocProvider(
                                      create: (context) =>
                                          UserBloc((UserService())),
                                    ),
                                  ],
                                  child: Dashbord(),
                                ),
                                transitionsBuilder: (context, animation,
                                    secondaryAnimation, child) {
                                  const begin = 0.0;
                                  const end = 1.0;
                                  const curve = Curves.easeInOutQuart;

                                  var tween = Tween(begin: begin, end: end)
                                      .chain(CurveTween(curve: curve));

                                  var opacityAnimation = animation.drive(tween);

                                  return FadeTransition(
                                    opacity: opacityAnimation,
                                    child: child,
                                  );
                                },
                                transitionDuration: Duration(milliseconds: 800),
                              ),
                            );
                          },
                          successMessage:
                              translationController.translations["pages"]
                                  ["referral"]['parrainage_success'],
                        );
                      },
                    );
                  } else if (state is ErrorBlocParrainageState) {
                    showDialog(
                      context: context,
                      builder: (BuildContext context) {
                        return FailureDialog(
                          failureMessage:
                              translationController.translations["pages"]
                                  ["dashboard"]['error_title'],
                        );
                      },
                    );
                  }
                },
                child: ButtonSwipeParrainage(
                  action: () {
                    String modifiedLang = '';
                    if (widget.lang == 'Français' ||
                        widget.lang == 'French' ||
                        widget.lang == 'Frans') {
                      modifiedLang = 'fr';
                    } else if (widget.lang == 'Néerlandais' ||
                        widget.lang == 'Dutch' ||
                        widget.lang == 'Nederlands') {
                      modifiedLang = 'nl';
                    } else if (widget.lang == 'Anglais' ||
                        widget.lang == "Engels" ||
                        widget.lang == "English") {
                      modifiedLang = 'en';
                    }

                    List<int> selectedCardIndicesList =
                        selectedCardIndicesicon.toList();

                    if (selectedCardIndicesList.isEmpty) {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return FailureDialog(
                            failureMessage:
                                translationController.translations["pages"]
                                    ["referral"]['select_product'],
                            // "Veuillez séléctionner au moins un partenaire",
                          );
                        },
                      );
                    } else {
                      _blocParrainageBloc!.add(
                        DoParrainageEvent(
                          email: widget.email,
                          phone: widget.phone,
                          sex: widget.sex,
                          lastName: widget.nom,
                          firstName: widget.prenom,
                          dateOfBirth: widget.datenes,
                          language: modifiedLang,
                          interestedIn: selectedCardIndicesList,
                        ),
                      );
                    }
                  },
                  title: translationController.translations["pages"]["exchange"]
                      ['next_step'],
                ),
              ),
              SizedBox(
                height: 30.h,
              )
            ],
          ),
        ),
      )),
    );
  }
}

// Function to conditionally modify interestedIn value
String modifyInterestedIn(String originalInterestedIn) {
  final TranslationController _translationController =
      Get.put(TranslationController());
  String modifiedInterestedIn = originalInterestedIn;
  if (originalInterestedIn == 'sponsorship.intrested_in_partner_proximus') {
    modifiedInterestedIn = _translationController.translations["pages"]
        ["referral"]["telecom_desc"];
  } else if (originalInterestedIn == 'sponsorship.intrested_in_partner_pv') {
    modifiedInterestedIn = _translationController.translations["pages"]
        ["referral"]["insurance_desc"];
  } else if (originalInterestedIn ==
      'sponsorship.intrested_in_partner_u_power') {
    modifiedInterestedIn = _translationController.translations["pages"]
        ["referral"]["photovoltaic_desc"];
  } else if (originalInterestedIn ==
      'sponsorship.intrested_in_partner_u_energy') {
    modifiedInterestedIn = "U-Energy";
  }
  return modifiedInterestedIn;
}

String modifyName(String originalName) {
  // final TranslationController _translationController =
  //     Get.put(TranslationController());
  String modifiedInterestedIn = originalName;
  if (originalName == 'proximus') {
    modifiedInterestedIn = "Produits télécom";
  } else if (originalName == 'pv_insurance') {
    modifiedInterestedIn = "Produits de sécurité";
  } else if (originalName == 'u_power') {
    modifiedInterestedIn = "Produits photovoltaïque";
  } else if (originalName == 'u_energy') {
    modifiedInterestedIn = "Gaz & Électricité";
  } else if (originalName == 'aci_system') {
    modifiedInterestedIn = "Produit de sécurité";
  }
  return modifiedInterestedIn;
}
