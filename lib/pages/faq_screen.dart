import 'dart:io';
import 'package:accordion/accordion.dart';
import 'package:flutter/material.dart';
import 'package:flutter_pdfview/flutter_pdfview.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:usmile/bloc/bloc_faq/repo_faq.dart';
import 'package:usmile/bloc/systemVariables/system_variable_controller.dart';
import 'package:usmile/bloc/ucare/contracts_list/contracts_list_controller.dart';
import 'package:usmile/bloc/ucare/contracts_list/pdfview.dart';
import 'package:usmile/bloc/ucare/createTicket/create_ticket_controller.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/faq_model.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/widgets/custom_dialog_succes.dart';

class faq_screen extends StatefulWidget {
  const faq_screen({super.key});

  @override
  State<faq_screen> createState() => _faq_screenState();
}

class Transation {
  final image;
  final name;
  final date;
  final date2;

  Transation(this.image, this.name, this.date, this.date2);
}

final TextEditingController description = TextEditingController();
final GetContractsController controller = Get.put(GetContractsController());

class _faq_screenState extends State<faq_screen>
    with SingleTickerProviderStateMixin {
  final TranslationController _translationController = Get.find();
  final SystemVariableController _systemVariableController = Get.find();
  final FaqController faqController = Get.put(FaqController());
  final TextEditingController sujet = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final CreateTicketController createTicketController =
      Get.put(CreateTicketController());

  final bool isTablet = false;

  List transaction = [
    Transation(
      "assets/images/faq.png",
      'Question ?',
      "Categorie : U-smile",
      "assets/images/faqs.png",
    ),
  ];
  late TabController _tabController;
  final _selectedColor = const Color(0xffE2DBFF);

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final _tabs = [
      const Tab(text: 'FAQ'),
      Tab(
          text: _translationController.translations["pages"]["ucare"]
                  ["my_contracts"] ??
              'My contracts'),
    ];
    var height = MediaQuery.of(context).size.height;
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        drawer: NavigationDrawerWidget(),
        body: Stack(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(vertical: 15.h),
              child: Column(
                children: [
                  SizedBox(
                    height: 55.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 22.w),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        _translationController.translations["pages"]["ucare"]
                            ['assistance'],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 21.sp,
                            ),
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Row(
                    children: [
                      SizedBox(width: 10.w),
                      GestureDetector(
                        onTap: () async {
                          launchPhone(
                              'tel:${_systemVariableController.systemVariable.value.ucarePhoneNumber}');
                        },
                        child: contrectangelfq(
                            context,
                            _translationController.translations["pages"]
                                ["ucare"]['phone'],
                            "assets/images/Telephone.svg"),
                      ),
                      SizedBox(width: 10.w),
                      GestureDetector(
                        onTap: () async {
                          launchEmail(
                              _systemVariableController
                                  .systemVariable.value.ucareEmail
                                  .toString(),
                              "",
                              "");
                        },
                        child: contrectangelfq(
                            context,
                            _translationController.translations["pages"]
                                ["ucare"]['mail'],
                            "assets/images/Mail.svg"),
                      ),
                      SizedBox(width: 10.w),
                      GestureDetector(
                        onTap: () async {
                          _showBottomSheet(context);
                        },
                        child: contrectangelfq(
                            context,
                            _translationController.translations["pages"]
                                ["ucare"]['ticket_supp'],
                            "assets/images/Ticket.svg"),
                      ),
                    ],
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Padding(
                    padding: EdgeInsets.only(left: 22.w),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: Text(
                        "FAQs",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 21.sp,
                            ),
                      ),
                    ),
                  ),
                  SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                  Padding(
                    padding: EdgeInsets.only(left: 23.w, right: 23.w),
                    child: Container(
                      height: kToolbarHeight - 8.0,
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.transparent
                            : Color(0xFFCAC3DF).withOpacity(0.16),
                        border: Border(
                          top: BorderSide(
                            color: AppConst.slidebtncenter.withOpacity(0.59),
                            width: 1.5,
                          ),
                          bottom: BorderSide(
                            color: AppConst.slidebtncenter.withOpacity(0.59),
                            width: 1,
                          ),
                          left: BorderSide(
                            color: AppConst.slidebtncenter.withOpacity(0.59),
                            width: 1.5,
                          ),
                          right: BorderSide(
                            color: AppConst.slidebtncenter.withOpacity(0.59),
                            width: 1.5,
                          ),
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(10.r),
                          topRight: Radius.circular(10.r),
                        ),
                      ),
                      child: Padding(
                        padding: EdgeInsets.only(
                            top: 5.h, bottom: 5.h, left: 5.w, right: 5.w),
                        child: TabBar(
                          dividerHeight: 0,
                          controller: _tabController,
                          indicatorSize: TabBarIndicatorSize.tab,
                          indicator: BoxDecoration(
                            borderRadius: BorderRadius.circular(7.r
                                // bottomLeft: Radius.circular(7.r),
                                // topRight: Radius.circular(7.r)
                                ),
                            color: _selectedColor,
                          ),
                          labelColor: AppConst.text,
                          unselectedLabelColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                          tabs: _tabs,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding:
                          EdgeInsets.only(left: 23.w, right: 23.w, top: 1.h),
                      child: TabBarView(
                        controller: _tabController,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20.r),
                                bottomRight: Radius.circular(20.r),
                              ),
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xff1B2948)
                                  : Color(0xffDCD5F4),
                            ),
                            child: Obx(
                              () => faqController.faqs.isEmpty
                                  ? Center(
                                      child: Lottie.asset(
                                          'assets/images/emptybox.json'))
                                  : ListView.builder(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount: faqController.faqs.length,
                                      itemBuilder:
                                          (BuildContext context, int index) {
                                        final Faq faq =
                                            faqController.faqs[index];

                                        return Column(
                                          children: [
                                            ExpansionTile(
                                              iconColor: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                              title: Row(
                                                children: [
                                                  SvgPicture.asset(
                                                    Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? "assets/images/faq_dark.svg"
                                                        : "assets/images/faq_light.svg",
                                                  ),
                                                  SizedBox(
                                                    width: 10.w,
                                                  ),
                                                  Text(
                                                    faq.subject
                                                        .toString()
                                                        .toUpperCase(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                          fontSize: 14.sp,
                                                        ),
                                                  ),
                                                ],
                                              ),
                                              children: [
                                                Padding(
                                                  padding: EdgeInsets.symmetric(
                                                      horizontal: 10.w,
                                                      vertical: 10.h),
                                                  child: Align(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    child: Text(
                                                      faq.description
                                                          .toString(),
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 14.sp,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        );
                                      },
                                    ),
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(20.r),
                                bottomRight: Radius.circular(20.r),
                              ),
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xff1B2948)
                                  : Color(0xffDCD5F4),
                            ),
                            child: Center(
                              child: Obx(
                                () {
                                  if (controller.isLoading.value) {
                                    return Center(
                                      child: LoadingAnimationWidget.inkDrop(
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                        size: 35,
                                      ),
                                    );
                                  } else if (controller.contractsList.isEmpty) {
                                    return Center(
                                        child: Lottie.asset(
                                            'assets/images/emptybox.json'));
                                  } else {
                                    return ListView.builder(
                                      padding: EdgeInsets.zero,
                                      itemCount:
                                          controller.contractsList.length,
                                      itemBuilder: (context, index) {
                                        final contract =
                                            controller.contractsList[index];
                                        return Accordion(
                                            maxOpenSections: 1,
                                            disableScrolling: true,
                                            headerBackgroundColor:
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFF162034)
                                                        .withOpacity(0.2)
                                                    : const Color(0xff511DE3)
                                                        .withOpacity(0.12),
                                            contentBackgroundColor:
                                                Theme.of(context).brightness ==
                                                        Brightness.dark
                                                    ? const Color(0xFF162034)
                                                        .withOpacity(0.2)
                                                    : const Color(0xff511DE3)
                                                        .withOpacity(0.12),
                                            contentHorizontalPadding: 20,
                                            scaleWhenAnimating: true,
                                            openAndCloseAnimation: true,
                                            headerPadding: EdgeInsets.symmetric(
                                                vertical: 7.h,
                                                horizontal: 15.w),
                                            children: [
                                              AccordionSection(
                                                  headerBackgroundColor: Theme.of(context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? const Color(0xFF162034)
                                                          .withOpacity(0.2)
                                                      : const Color(0xff511DE3)
                                                          .withOpacity(0.12),
                                                  headerBackgroundColorOpened: Theme.of(
                                                                  context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? const Color(0xFF162034)
                                                      : const Color(0xff511DE3)
                                                          .withOpacity(0.12),
                                                  contentBackgroundColor: Theme.of(
                                                                  context)
                                                              .brightness ==
                                                          Brightness.dark
                                                      ? const Color(0xFF162034)
                                                      : const Color(0xff511DE3)
                                                          .withOpacity(0.12),
                                                  contentBorderWidth: 0,
                                                  contentVerticalPadding: 30,
                                                  header: Row(
                                                    children: [
                                                      SvgPicture.asset(
                                                          "assets/images/contract.svg"),
                                                      SizedBox(
                                                        width: 5.w,
                                                      ),
                                                      Obx(() => Text(
                                                            "${_translationController.translations["pages"]["exchange"]["partner"]} : ${contract.partner ?? ''}",
                                                            style: Theme.of(
                                                                    context)
                                                                .textTheme
                                                                .bodyLarge
                                                                ?.copyWith(
                                                                  fontSize:
                                                                      13.sp,
                                                                ),
                                                          )),
                                                    ],
                                                  ),
                                                  content: Column(
                                                    children: [
                                                      Container(
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      20.r),
                                                          border: Border.all(
                                                            width: 1,
                                                            color: Theme.of(context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? const Color(
                                                                        0xFF162034)
                                                                    .withOpacity(
                                                                        0.2)
                                                                : const Color(
                                                                        0xff511DE3)
                                                                    .withOpacity(
                                                                        0.12),
                                                          ),
                                                          color: Theme.of(context)
                                                                      .brightness ==
                                                                  Brightness
                                                                      .dark
                                                              ? const Color(
                                                                      0xFF4E4E4E)
                                                                  .withOpacity(
                                                                      0.2)
                                                              : const Color(
                                                                      0xff511DE3)
                                                                  .withOpacity(
                                                                      0.12),
                                                        ),
                                                        child: ListTile(
                                                            title: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              children: [
                                                                Obx(() => Text(
                                                                    style: Theme.of(
                                                                            context)
                                                                        .textTheme
                                                                        .bodyLarge
                                                                        ?.copyWith(
                                                                          fontSize:
                                                                              13.sp,
                                                                        ),
                                                                    "${_translationController.translations["pages"]["mes_adresses"]["number"]} : #${contract.number ?? ''}")),
                                                                Obx(() => Text(
                                                                    style: Theme.of(
                                                                            context)
                                                                        .textTheme
                                                                        .bodyLarge
                                                                        ?.copyWith(
                                                                          fontSize:
                                                                              13.sp,
                                                                        ),
                                                                    "${_translationController.translations["pages"]["exchange"]["status"]} : ${traduireStatutContrat(contract.status!, _translationController)}")),
                                                                //"${_translationController.translations["pages"]["exchange"]["status"]} : ${contract.status ?? ''}")),
                                                                if (contract
                                                                        .installationDate !=
                                                                    null)
                                                                  Obx(() =>
                                                                      Text(
                                                                        "${_translationController.translations["pages"]["ucare"]["installation_date"]}: ${DateFormat('dd/MM/yyyy').format(contract.installationDate!)}",
                                                                        style: Theme.of(context)
                                                                            .textTheme
                                                                            .bodyLarge
                                                                            ?.copyWith(fontSize: 13.sp),
                                                                      )),
                                                                Obx(() => Text(
                                                                      "${_translationController.translations["pages"]["exchange"]["date"]} : ${DateFormat('dd/MM/yyyy').format(contract.signatureDate ?? DateTime.now())}",
                                                                      style: Theme.of(
                                                                              context)
                                                                          .textTheme
                                                                          .bodyLarge
                                                                          ?.copyWith(
                                                                              fontSize: 13.sp),
                                                                    )),
                                                              ],
                                                            ),
                                                            subtitle: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(8.0),
                                                              child:
                                                                  GestureDetector(
                                                                onTap:
                                                                    () async {
                                                                  String urlWithoutBrackets = contract
                                                                      .pdf
                                                                      .toString()
                                                                      .replaceAll(
                                                                          RegExp(
                                                                              r"[\[\]]"),
                                                                          "");
                                                                  // _launchURL(
                                                                  //     urlWithoutBrackets);
                                                                  // await FlutterWebBrowser
                                                                  //     .openWebPage(
                                                                  //   url:
                                                                  //       urlWithoutBrackets,
                                                                  // );

                                                                  Navigator
                                                                      .push(
                                                                    context,
                                                                    MaterialPageRoute(
                                                                      builder: (context) => PDFViewer(
                                                                          pdfUrl:
                                                                              urlWithoutBrackets
                                                                          // contract.pdf.toString()
                                                                          ),
                                                                    ),
                                                                  );
                                                                },
                                                                child:
                                                                    Container(
                                                                  width: 10.w,
                                                                  decoration:
                                                                      BoxDecoration(
                                                                          borderRadius: BorderRadius.circular(30
                                                                              .r),
                                                                          color: Colors
                                                                              .transparent,
                                                                          border:
                                                                              Border.all(
                                                                            width:
                                                                                2,
                                                                            color: Theme.of(context).brightness == Brightness.dark
                                                                                ? const Color(0xFF4E4E4E).withOpacity(0.2)
                                                                                : const Color(0xff511DE3).withOpacity(0.40),
                                                                          )),
                                                                  child: Center(
                                                                      child:
                                                                          Text(
                                                                    "PDF",
                                                                    style: Theme.of(
                                                                            context)
                                                                        .textTheme
                                                                        .bodyLarge
                                                                        ?.copyWith(
                                                                            fontSize:
                                                                                13.sp),
                                                                  )),
                                                                ),
                                                              ),
                                                            )),
                                                      ),
                                                    ],
                                                  ))
                                            ]);
                                      },
                                    );
                                  }
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 8.0),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                top: height * .8,
              ),
              child: const MyMenu(
                img1: 'home.png',
                img2: 'quiz.png',
                img3: 'invit.png',
                img4: 'u_smile_Select.svg',
                img5: 'ranking.png',
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20.r),
            color: Theme.of(context).colorScheme.background,
          ),
          width: double.infinity,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
            child: SingleChildScrollView(
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Container(
                      height: 5.h,
                      width: 80.w,
                      decoration: BoxDecoration(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white.withOpacity(0.5)
                            : Colors.grey,
                        borderRadius: BorderRadius.circular(30.r),
                      ),
                    ),
                    SizedBox(height: 20.h),
                    Obx(() => Text(
                          _translationController.translations["pages"]["ucare"]
                              ["support_demand"],
                          style:
                              Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontSize: 30.sp,
                                  ),
                          textAlign: TextAlign.center,
                        )),
                    SizedBox(height: 20.h),
                    Obx(() => CustomTextform(
                          fillColor:
                              Theme.of(context).brightness == Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                          keyboardType: TextInputType.text,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return _translationController
                                      .translations["pages"]["ucare"]
                                  ["subject_req"];
                            } else if (value.length < 5) {
                              return _translationController
                                      .translations["pages"]["ucare"]
                                  ["subject_min_length"];
                            }
                            return null;
                          },
                          controller: sujet,
                          placeholder: _translationController
                              .translations["pages"]["ucare"]["subject"],
                          iconPath:
                              Theme.of(context).brightness == Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                        )),
                    SizedBox(height: 20.h),
                    DescirptionField(controller: description),
                    SizedBox(height: 20.h),
                    GestureDetector(
                      onTap: () {
                        createTicketController.pickImageOrPDF();
                      },
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              Theme.of(context).brightness == Brightness.light
                                  ? "assets/images/upload.svg"
                                  : "assets/images/upload_dark.svg",
                              height: 35.h,
                              width: 35.w,
                            ),
                            SizedBox(height: 5.h),
                            Obx(() => Text(
                                  _translationController.translations["pages"]
                                          ["ucare"]["add_attachment"] ??
                                      "add attachment",
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyLarge
                                      ?.copyWith(
                                        fontSize: 14.sp,
                                      ),
                                )),
                          ],
                        ),
                        height: 120.h,
                        width: 300.w,
                        decoration: BoxDecoration(
                          border: Border.all(
                            width: 2,
                            color:
                                Theme.of(context).brightness == Brightness.dark
                                    ? const Color(0xFF4E4E4E).withOpacity(0.5)
                                    : AppConst.inactiveInd.withOpacity(0.70),
                          ),
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF4E4E4E).withOpacity(0.20)
                              : AppConst.inactiveInd.withOpacity(0.62),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                    Obx(() {
                      final attachments = createTicketController.attachments;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          for (int i = 0; i < attachments.length; i++)
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(vertical: 8.0),
                              child:
                                  _buildAttachmentWidget(attachments[i].path),
                            ),
                        ],
                      );
                    }),
                    SizedBox(
                      height: 20.h,
                    ),
                    ButtonSwipeParrainage(
                      action: () async {
                        if (_formKey.currentState?.validate() ?? false) {
                          await createTicketController.createTicket(
                            subject: sujet.text,
                            description: description.text,
                            attachments: createTicketController
                                    .selectedAttachments.isNotEmpty
                                ? createTicketController.selectedAttachments
                                    .toList()
                                : [],
                          );
                          if (createTicketController.isLoading.isFalse) {
                            sujet.clear();
                            description.clear();
                            createTicketController.attachments.clear();
                            createTicketController.selectedAttachments.clear();

                            Navigator.pop(context); // Close the bottom sheet

                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return SuccesDialog(
                                  successMessage: _translationController
                                          .translations["pages"]["login"]
                                      ['perfect'],
                                  // "Profil up to date with Successful ",
                                );
                              },
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text("Failed to create the ticket"),
                                duration: Duration(seconds: 2),
                              ),
                            );
                          }
                        }
                      },
                      title: _translationController.translations["pages"]
                          ["exchange"]['next_step'],
                    ),
                    SizedBox(
                      height: 20.h,
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  String traduireStatutContrat(
      String statut, TranslationController translations) {
    switch (statut) {
      case "1. Created":
        return translations.translations["pages"]["ucare"]["1._Created"];
      case "2. Submitted":
        return translations.translations["pages"]["ucare"]["2._Submitted"];
      case "3. MR Calling":
        return translations.translations["pages"]["ucare"]["3._MR Calling"];
      case "4. MR Reject":
        return translations.translations["pages"]["ucare"]["4._MR Reject"];
      case "5. Encoding":
        return translations.translations["pages"]["ucare"]["5._Encoding"];
      case "6. Complete":
        return translations.translations["pages"]["ucare"]["6._Complete"];
      case "7. Final Reject":
        return translations.translations["pages"]["ucare"]["7._Final Reject"];
      default:
        return statut;
    }
  }

  _launchURL(String urls) async {
    final Uri url = Uri.parse("googlechrome://navigate?url=${urls}");
    if (!await launchUrl(url)) {
      throw Exception('Could not launch ${urls}');
    }
  }

  Widget _buildAttachmentWidget(String filePath) {
    if (filePath.endsWith('.pdf')) {
      // Display PDF using flutter_pdfview
      return Container(
        height: 30,
        child: PDFView(
          filePath: filePath,
          enableSwipe: true,
          swipeHorizontal: true,
        ),
      );
    } else {
      // Display image using Image.file
      return Image.file(
        File(filePath),
        height: 30.h,
        width: 20.w,
      );
    }
  }

  Future<void> launchEmail(String email, String subject, String body) async {
    final Uri _emailLaunchUri = Uri(
      scheme: 'mailto',
      path: email,
      queryParameters: {
        'subject': subject,
        'body': body,
      },
    );
    await launch(_emailLaunchUri.toString());
  }

  Future<void> launchPhone(String phone) async {
    final cleanPhoneNumber = phone.replaceAll(RegExp(r'[^0-9]'), '');

    final Uri _phoneLaunchUri = Uri(scheme: 'tel', path: cleanPhoneNumber);
    await launch(_phoneLaunchUri.toString());
  }

  Future<void> launchWebsite(String url) async {
    await launch(url);
  }

  Widget contrectangelfq(BuildContext context, String title, String image) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.14,
      width: MediaQuery.of(context).size.width * 0.3,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: Theme.of(context).brightness == Brightness.dark
              ? [Color(0xff1F1E5E), Color(0xff341B7E)]
              : [
                  Color(0xff0E0867).withOpacity(0.18),
                  Color(0xff7600FF).withOpacity(0.45)
                ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
        borderRadius: BorderRadius.circular(17.r),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SvgPicture.asset(
            image,
            height: 25.h,
            width: 25.w,
          ),
          SizedBox(height: 10.h),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                title,
                style: TextStyle(fontSize: 12.sp, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DescirptionField extends StatelessWidget {
  final TextEditingController? controller;
  final bool isTablet;

  const DescirptionField({
    super.key,
    this.controller,
    this.isTablet = false,
  });

  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();
    return TextFormField(
      maxLines: 10,
      cursorColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.white
          : AppConst.text,
      style: TextStyle(
          color: Theme.of(context).brightness == Brightness.dark
              ? Colors.white
              : AppConst.text,
          fontSize: 13.sp),
      autovalidateMode: AutovalidateMode.onUserInteraction,
      controller: controller,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return _translationController.translations["pages"]["ucare"]
              ["description_req"];
        } else if (value.length < 10) {
          return _translationController.translations["pages"]["ucare"]
              ["description_min_length"];
        }
        return null;
      },
      keyboardType: TextInputType.text,
      decoration: InputDecoration(
        errorStyle: TextStyle(
          color: Theme.of(context).brightness == Brightness.light
              ? Colors.red
              : Colors.orange,
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(
            color: Theme.of(context).brightness == Brightness.light
                ? Colors.red
                : Colors.orange,
          ),
          borderRadius: BorderRadius.circular(31.0),
        ),
        errorMaxLines: 2,
        prefixIconConstraints: BoxConstraints(
          minHeight: isTablet ? 26.h : 18.h,
          minWidth: isTablet ? 29.w : 20.w,
        ),
        hintText: _translationController.translations["pages"]["ucare"]
            ["description"],
        hintStyle: TextStyle(
          fontFamily: "Montserrat",
          fontSize: 13.sp,
          color: Theme.of(context).brightness == Brightness.light
              ? AppConst.text
              : Colors.white,
        ),
        border: Theme.of(context).brightness == Brightness.dark
            ? OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide:
                    const BorderSide(width: 2, color: Color(0xff162034)),
              )
            : OutlineInputBorder(
                borderRadius: BorderRadius.circular(31.0),
                borderSide: BorderSide.none,
              ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(31.0),
          borderSide: BorderSide.none,
        ),
        filled: true,
        fillColor: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF4E4E4E).withOpacity(0.20)
            : AppConst.inactiveInd.withOpacity(0.62),
      ),
    );
  }
}
