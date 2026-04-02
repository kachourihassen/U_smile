import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:usmile/bloc/welcome_call/client_data_controller.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/countries_model.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/client_data_model.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/cin/cin_welcome_call.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/custom_phone_field.dart';

class User_info_prox extends StatefulWidget {
  final dynamic result;
  final String typecontract;
  final String codeverif;

  User_info_prox(this.typecontract, this.result, this.codeverif, {super.key});

  @override
  State<User_info_prox> createState() => _User_info_proxState();
}

class _User_info_proxState extends State<User_info_prox> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  final ClientDataController clientDataController =
      Get.put(ClientDataController());
  final StreamController<List<String>> _matchingNamesStreamController =
      StreamController<List<String>>.broadcast();
  final StreamController<List<String>> _matchingNamesStreamController1 =
      StreamController<List<String>>.broadcast();
  final StreamController<List<String>> _matchingNamesStreamController2 =
      StreamController<List<String>>.broadcast();
  String selectedLanguage = 'Changer la langue';
  String? phoneC;
  int? id1;
  int? id2;
  int? id3;
  int? id4;
  String? selectedValue1;
  String? selectedValue2;
  int? type_client;
  TextEditingController controller1 = TextEditingController();
  TextEditingController controller2 = TextEditingController();
  TextEditingController controller3 = TextEditingController();
  TextEditingController controller4 = TextEditingController();
  TextEditingController controller5 = TextEditingController();
  TextEditingController controller6 = TextEditingController();
  TextEditingController controller7 = TextEditingController();
  TextEditingController controller8 = TextEditingController();
  TextEditingController controller9 = TextEditingController();
  TextEditingController controller10 = TextEditingController();
  TextEditingController controller11 = TextEditingController();
  TextEditingController controller12 = TextEditingController();
  TextEditingController controller13 = TextEditingController();
  TextEditingController controller14 = TextEditingController();
  TextEditingController controller15 = TextEditingController();
  TextEditingController controller16 = TextEditingController();
  TextEditingController controller17 = TextEditingController();
  TextEditingController controller18 = TextEditingController();
  TextEditingController controller19 = TextEditingController();
  TextEditingController controller20 = TextEditingController();
  TextEditingController controller21 = TextEditingController();
  TextEditingController controller22 = TextEditingController();
  TextEditingController controller23 = TextEditingController();
  TextEditingController controller24 = TextEditingController();
  TextEditingController controller25 = TextEditingController();
  TextEditingController controller26 = TextEditingController();
  TextEditingController controller27 = TextEditingController();
  TextEditingController controller28 = TextEditingController();
  TextEditingController controller29 = TextEditingController();
  TextEditingController controller30 = TextEditingController();

  @override
  void initState() {
    super.initState();
    controller1.text = widget.result['client']["nom_societe"] ?? "";
    controller2.text = widget.result['client']["id_forme_juridique"].toString();
    id1 = widget.result['client']["id_forme_juridique"];
    id2 = widget.result['client']["id_adresse_client_code_postal"];
    id3 = widget.result['client']["id_adresse_facturation_code_postal"];
    id4 = widget.result['client']["id_adresse_installation_code_postal"];

    controller3.text = widget.result['client']["numero_tva"] ?? "";
    controller4.text = widget.result['client']["nom"] ?? "";
    controller5.text = widget.result['client']["prenom"] ?? "";
    controller6.text = widget.result['client']["date_naissance"] ?? "";
    String? numeroContact = widget.result['client']["numero_contact"];
    if (numeroContact != null && numeroContact.startsWith("0032")) {
      numeroContact = numeroContact.substring(4);
    }
    controller7.text = numeroContact ?? "";

    controller8.text = widget.result['client']["adresse_email"] ?? "";
    controller9.text = widget.result['client']["numero_carte_identite"] ?? "";
    controller10.text = widget.result['client']["langue"] == 'Fr'
        ? _translationController.translations["pages"]["translations"]["french"]
        : widget.result['client']["langue"] == 'Nl'
            ? _translationController.translations["pages"]["translations"]
                ["dutch"]
            : widget.result['client']["langue"] == 'En'
                ? _translationController.translations["pages"]["translations"]
                    ["english"]
                : '';

    controller11.text = widget.result['client']["iban"] ?? "";
    controller12.text = widget.result['client']["bic"] ?? "";
    controller13.text = widget.result['client']["adresse_client"] ?? "";
    controller14.text = widget.result['client']["adresse_client_numero"] ?? "";
    controller15.text = widget.result['client']["adresse_client_boite"] ?? "";
    controller16.text = widget.result['client']["adresse_client_etage"] ?? "";
    controller17.text =
        widget.result['client']["id_adresse_client_code_postal"]?.toString() ??
            "";
    controller18.text = "";
    controller19.text = widget.result['client']["adresse_facturation"] ?? "";
    controller20.text =
        widget.result['client']["adresse_facturation_numero"] ?? "";
    controller21.text =
        widget.result['client']["adresse_facturation_boite"] ?? "";
    controller22.text =
        widget.result['client']["adresse_facturation_etage"] ?? "";
    controller23.text = widget.result['client']
                ["id_adresse_facturation_code_postal"]
            ?.toString() ??
        "";
    controller24.text = "";
    controller25.text = widget.result['client']["adresse_installation"] ?? "";
    controller26.text =
        widget.result['client']["adresse_installation_numero"] ?? "";
    controller27.text =
        widget.result['client']["adresse_installation_boite"] ?? "";
    controller28.text =
        widget.result['client']["adresse_installation_etage"] ?? "";
    controller29.text = widget.result['client']
                ["id_adresse_installation_code_postal"]
            ?.toString() ??
        "";
    controller30.text = "";

    selectedValue1 =
        widget.result['client']["id_civilite"] == 1 ? "Monsieur" : "Madame";

    selectedValue2 = widget.result['client']["type_client"] == 1
        ? "Profession"
        : "Particulier";
    type_client = widget.result['client']["type_client"] == 1 ? 1 : 0;
    int? adresseClient =
        widget.result['client']["id_adresse_client_code_postal"];
    int? adresseFacturation =
        widget.result['client']["id_adresse_facturation_code_postal"];
    int? adresseInstallation =
        widget.result['client']["id_adresse_installation_code_postal"];
    int? formeJuridique = widget.result['client']["id_forme_juridique"];
    widget.result['client']["id_adresse_client_code_postal"];

    Map<String, String> initialData =
        clientDataController.getLocaliteAndCodePostalById(adresseClient ?? 0);
    controller18.text = initialData['localite'] ?? '';
    controller17.text = initialData['codePostal'] ?? '';
    Map<String, String> initialData1 = clientDataController
        .getLocaliteAndCodePostalById(adresseFacturation ?? 0);
    controller23.text = initialData1['codePostal'] ?? '';
    controller24.text = initialData1['localite'] ?? '';
    Map<String, String> initialData2 = clientDataController
        .getLocaliteAndCodePostalById(adresseInstallation ?? 0);
    controller29.text = initialData2['codePostal'] ?? '';
    controller30.text = initialData2['localite'] ?? '';
    Map<String, String> initialData3 =
        clientDataController.getFormesJuridiquesbyID(formeJuridique ?? 0);
    controller2.text = initialData3['affichage'] ?? '';
  }

  @override
  void dispose() {
    super.dispose();
    _matchingNamesStreamController.close();
    _matchingNamesStreamController1.close();
    _matchingNamesStreamController2.close();
  }

  final formkey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Obx(() => Text(
                _translationController.translations["pages"]["profile"]
                    ["personnel_info"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                    ),
              )),
          centerTitle: true,
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
          leading: GestureDetector(
            onTap: () {
              setState(() {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => LoginTabbar()),
                );
              });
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
        body: Center(
          child: SingleChildScrollView(
              child: Form(
            key: formkey,
            child: Column(
              children: [
                const SizedBox(height: 25),

                Padding(
                  padding: EdgeInsets.only(left: 70),
                  child: Center(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(right: 9),
                          child: Row(
                            children: [
                              Row(
                                children: [
                                  Radio(
                                    activeColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? AppConst.slidebtnright
                                        : AppConst.text,
                                    value: 'Monsieur',
                                    groupValue: selectedValue1,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedValue1 = value as String;
                                      });
                                    },
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedValue1 = 'Monsieur';
                                      });
                                    },
                                    child: Obx(() => Text(
                                        _translationController
                                                .translations["pages"]
                                            ["create_profile"]["sex_male"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 14,
                                            ))),
                                  ),
                                ],
                              ),
                              SizedBox(
                                width: 5,
                              ),
                              Row(
                                children: [
                                  Radio(
                                    activeColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? AppConst.slidebtnright
                                        : AppConst.text,
                                    value: 'Madame',
                                    groupValue: selectedValue1,
                                    onChanged: (value) {
                                      setState(() {
                                        selectedValue1 = value;
                                      });
                                    },
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        selectedValue1 = 'Madame';
                                      });
                                    },
                                    child: Obx(() => Text(
                                        _translationController
                                                .translations["pages"]
                                            ["create_profile"]["sex_female"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 14,
                                            ))),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Row(
                          children: [
                            Row(
                              children: [
                                Radio(
                                  activeColor: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? AppConst.slidebtnright
                                      : AppConst.text,
                                  value: 'Particulier',
                                  groupValue: selectedValue2,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue2 = value as String;
                                      selectedValue2 == "Particulier"
                                          ? type_client = 0
                                          : type_client = 1;
                                    });
                                  },
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedValue2 = 'Particulier';
                                      selectedValue2 == "Particulier"
                                          ? type_client = 0
                                          : type_client = 1;
                                    });
                                  },
                                  child: Obx(
                                    () => Text(
                                      _translationController
                                              .translations["pages"]["wcd"]
                                          ["particulier"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14,
                                          ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Radio(
                                  activeColor: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? AppConst.slidebtnright
                                      : AppConst.text,
                                  value: 'Profession',
                                  groupValue: selectedValue2,
                                  onChanged: (value) {
                                    setState(() {
                                      selectedValue2 = value;
                                      selectedValue2 == "Profession"
                                          ? type_client = 1
                                          : type_client = 0;
                                    });
                                  },
                                ),
                                GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      selectedValue2 = 'Profession';
                                      selectedValue2 == "Profession"
                                          ? type_client = 1
                                          : type_client = 0;
                                    });
                                  },
                                  child: Obx(() => Text(
                                      _translationController
                                              .translations["pages"]["wcd"]
                                          ["professionel"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14,
                                          ))),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(
                  height: 25.w,
                ),
                //Condition 1
                Padding(
                  padding: EdgeInsets.only(right: 170.w, bottom: 16.h),
                  child: Text(
                    _translationController.translations["pages"]["wcd"]
                        ["personal_data_title"],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14,
                        ),
                  ),
                ),
                type_client == 1
                    ? Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["company_name_req"];
                                } else if (value.length > 100) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["company_name_length"];
                                }
                                return null;
                              },
                              controller: controller1,
                              placeholder: _translationController
                                  .translations["pages"]["wcd"]["nom_societe"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              suffix: Icon(Icons.arrow_drop_down_rounded),
                              readOnly: true,
                              onTap: () {
                                _showFormesJuridiquesDropdown(context);
                              },
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                return null;
                              },
                              controller: controller2,
                              placeholder: _translationController
                                  .translations["pages"]["wcd"]["legal_form"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.number,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["num_tva_req"];
                                } else if (value.length > 100) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["num_tva_length"];
                                }
                                return null;
                              },
                              controller: controller3,
                              placeholder: _translationController
                                  .translations["pages"]["wcd"]["num_tva"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                        ],
                      )
                    : SizedBox(),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return _translationController.translations["pages"]
                            ["create_profile"]["last_name_required"];
                      }
                      if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                        return _translationController.translations["pages"]
                            ["create_profile"]["last_name_alphabetic"];
                      }
                      return null;
                    },
                    controller: controller4,
                    placeholder: _translationController.translations["pages"]
                        ["create_profile"]["last_name"],
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return _translationController.translations["pages"]
                            ["create_profile"]["first_name_required"];
                      }
                      if (!RegExp(r'^[a-zA-Z]+$').hasMatch(value)) {
                        return _translationController.translations["pages"]
                            ["create_profile"]["first_name_alphabetic"];
                      }
                      return null;
                    },
                    controller: controller5,
                    placeholder: _translationController.translations["pages"]
                        ["create_profile"]["first_name"],
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    readOnly: true,
                    onTap: () {
                      final currentDate = DateTime.now();
                      final minDate = DateTime(currentDate.year - 18,
                          currentDate.month, currentDate.day);

                      showDatePicker(
                        helpText: _translationController.translations["pages"]
                            ["signup"]["chose_date"],

                        fieldLabelText: _translationController
                            .translations["pages"]["signup"]["chose_date"],
                        context: context,
                        initialDate: minDate,
                        firstDate: DateTime(1900), // Set a date far in the past
                        lastDate: minDate, // Set lastDate to minDate
                        builder: (BuildContext context, Widget? child) {
                          return Theme(
                            data: ThemeData.light().copyWith(
                              colorScheme: const ColorScheme.light().copyWith(
                                primary: AppConst.text,
                                onPrimary: Colors.white,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20.r),
                              child: child!,
                            ),
                          );
                        },
                      ).then((selectedDate) {
                        if (selectedDate != null) {
                          final formattedDate =
                              DateFormat('yy-MM-dd').format(selectedDate);
                          controller6.text = formattedDate;
                        }
                      });
                    },
                    suffix: SvgPicture.asset(
                      Theme.of(context).brightness == Brightness.dark
                          ? "assets/images/calendar_dark.svg" // SVG path for dark mode
                          : "assets/images/calendar.svg", // SVG path for non-dark mode
                    ),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return _translationController.translations["pages"]
                            ["create_profile"]["birth_date_required"];
                      }

                      return null;
                    },
                    controller: controller6,
                    placeholder: "Date de naissance",
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomPhoneField(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    num: _translationController.translations["pages"]["login"]
                        ["gsm_number"],
                    controller: controller7,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return _translationController.translations["pages"]
                            ["login"]["gsm_required"];
                      }

                      // Check if the length is 9 when it doesn't start with 0
                      if (!value.startsWith('0') && value.length != 9) {
                        return _translationController.translations["pages"]
                            ["login"]["invalid_phone_number"];
                      }

                      // Check if the length is 10 when it starts with 0
                      if (value.startsWith('0') && value.length != 10) {
                        return _translationController.translations["pages"]
                            ["login"]["invalid_phone_number"];
                      }

                      return null;
                    },
                  ),
                ),

                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    readOnly: true,
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      return null;
                    },
                    controller: controller8,
                    placeholder: "Adresse mail",
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.number,
                    // validator: (value) {
                    //   if (value == null || value.isEmpty) {
                    //     return _translationController.translations["pages"]
                    //         ["wcd"]["id_number_req"];
                    //   } else if (value.length > 30) {
                    //     return _translationController.translations["pages"]
                    //         ["wcd"]["id_number_length"];
                    //   }

                    //   return null;
                    // },
                    controller: controller9,
                    placeholder: _translationController.translations["pages"]
                        ["wcd"]["id_number"],
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),

                Padding(
                  padding: EdgeInsets.only(left: 15.w, right: 15.w),
                  child: Obx(() => CustomTextform(
                        readOnly: true,
                        suffix: GestureDetector(
                          onTap: () {
                            _showLanguageBottomSheet(context);
                          },
                          child: const Icon(Icons.arrow_drop_down),
                        ),
                        onTap: () {
                          _showLanguageBottomSheet(context);
                        },
                        fillColor:
                            Theme.of(context).brightness == Brightness.dark
                                ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                : AppConst.inactiveInd.withOpacity(0.62),
                        controller: controller10,
                        validator: ((value) {
                          if (value == null || value.isEmpty) {
                            return _translationController.translations["pages"]
                                ["create_profile"]["langue_required"];
                          }

                          return null;
                        }),
                        keyboardType: TextInputType.text,
                        placeholder: _translationController
                            .translations["pages"]["create_profile"]["langue"],
                        iconPath:
                            Theme.of(context).brightness == Brightness.light
                                ? "assets/images/smile.svg"
                                : "assets/images/smile_dark.svg",
                      )),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.text,
                    validator: (value) {
                      if (value != null && value.isNotEmpty) {
                        if (value.length > 30) {
                          return _translationController.translations["pages"]
                              ["wcd"]["iban_length"];
                        }
                        if (value.length >= 2) {
                          // Add this condition to check the length
                          String countryCode =
                              value.substring(0, 2).toUpperCase();

                          List<String> validCountryCodes = [
                            'FR',
                            'NL',
                            'BE',
                            'LT',
                            'DE',
                            'IT',
                            'ES'
                          ];

                          if (!validCountryCodes.contains(countryCode)) {
                            return "${_translationController.translations["pages"]["profile"]["iban_start_with_be"]}";
                            // : ${validCountryCodes.join(', ')
                          }
                        } else {
                          // Handle the case where the value is too short to extract the country code
                          return "";
                        }

                        return null;
                      }
                      return null;
                    },
                    controller: controller11,
                    placeholder: "IBAN",
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 15, right: 15),
                  child: CustomTextform(
                    fillColor: Theme.of(context).brightness == Brightness.dark
                        ? const Color(0xFF4E4E4E).withOpacity(0.20)
                        : AppConst.inactiveInd.withOpacity(0.62),
                    keyboardType: TextInputType.number,
                    validator: (value) {
                      // if (value == null || value.isEmpty) {
                      //   return _translationController.translations["pages"]
                      //       ["wcd"]["bic_req"];
                      // } else
                      if (value!.length > 30) {
                        return _translationController.translations["pages"]
                            ["wcd"]["bic_length"];
                      }
                      return null;
                    },
                    controller: controller12,
                    placeholder:
                        "BIC", // _translationController.translations["pages"]
                    //     ["create_profile"]["address"],
                    iconPath: Theme.of(context).brightness == Brightness.light
                        ? "assets/images/smile.svg"
                        : "assets/images/smile_dark.svg",
                  ),
                ),
                SizedBox(
                  height: 15.h,
                ),
                //Condition 3
                Padding(
                  padding: EdgeInsets.only(right: 300.w, bottom: 16.h),
                  child: Text(
                    _translationController.translations["pages"]["wcd"]
                        ["address_title"],
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 14,
                        ),
                  ),
                ),
                widget.typecontract == "proximus" ||
                        widget.typecontract == "mega" && type_client == 1
                    ? Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["adresse_client_req"];
                                } else if (value.length > 120) {
                                  return _translationController
                                          .translations["pages"]["wcd"]
                                      ["adresse_client_length"];
                                }
                                return null;
                              },
                              controller: controller13,
                              placeholder:
                                  _translationController.translations["pages"]
                                      ["create_profile"]["address"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["numero_req"];
                                      } else if (value.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["number_length"];
                                      }
                                      return null;
                                    },
                                    controller: controller14,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["create_profile"]["number"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller15,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["floor"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller16,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["box"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value == null || value.isEmpty) {
                                        return _translationController
                                                    .translations["pages"]
                                                ["create_profile"]
                                            ["zip_code_required"];
                                      }

                                      return null;
                                    },
                                    controller: controller17,
                                    placeholder: _translationController
                                                .translations["pages"]
                                            ["mes_adresses"][
                                        "code"], // _translationController.translations["pages"]
                                    //     ["create_profile"]["address"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                    onChanged: (value) {
                                      List<String> matchingLocalites =
                                          clientDataController.clientData.value
                                                  ?.codesPostaux
                                                  .where((code) =>
                                                      code.codePostal == value)
                                                  .map((code) => code.localite)
                                                  .toList() ??
                                              [];

                                      if (matchingLocalites.isNotEmpty) {
                                        _matchingNamesStreamController
                                            .add(matchingLocalites);

                                        controller18.text =
                                            matchingLocalites.first;
                                      } else {
                                        _matchingNamesStreamController.add([]);
                                        controller18.text = '';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          StreamBuilder<List<String>>(
                            stream: _matchingNamesStreamController.stream,
                            builder: (context, snapshot) {
                              List<String> matchingNames =
                                  snapshot.data ?? []; // Get the matching names

                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                child: CustomTextform(
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return _translationController
                                              .translations["pages"]
                                          ["create_profile"]["city_required"];
                                    }
                                    return null;
                                  },
                                  placeholder: _translationController
                                          .translations["pages"]["mes_adresses"]
                                      ["city"],
                                  suffix: matchingNames.length > 1
                                      ? Icon(Icons.arrow_drop_down_rounded)
                                      : null,
                                  fillColor: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? const Color(0xFF4E4E4E)
                                          .withOpacity(0.20)
                                      : AppConst.inactiveInd.withOpacity(0.62),
                                  iconPath: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? "assets/images/smile.svg"
                                      : "assets/images/smile_dark.svg",
                                  controller: controller18,
                                  enabled: controller17.text.isNotEmpty,
                                  readOnly: true,
                                  onTap: () {
                                    if (matchingNames.length > 0) {
                                      _showDropdownMenu(context, matchingNames);
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      )
                    : SizedBox(),
                SizedBox(
                  height: 15.h,
                ),

                //Condition 2
                type_client == 1 && widget.typecontract == "proximus"
                    ? Column(
                        children: [
                          Padding(
                            padding:
                                EdgeInsets.only(right: 190.w, bottom: 16.h),
                            child: Text(
                              _translationController.translations["pages"]
                                  ["wcd"]["invoice_address_title"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 14,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.length > 120) {
                                  return 'value cannot exceed 120 caracter';
                                }
                                return null;
                              },
                              controller: controller19,
                              placeholder:
                                  _translationController.translations["pages"]
                                      ["wcd"]["adresse_facturation"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller20,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["create_profile"]["number"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },

                                    controller: controller21,
                                    placeholder: _translationController
                                                .translations["pages"]
                                            ["mes_adresses"][
                                        "floor"], // _translationController.translations["pages"]
                                    //     ["create_profile"]["address"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },

                                    controller: controller22,
                                    placeholder: _translationController
                                                .translations["pages"]
                                            ["mes_adresses"][
                                        "box"], // _translationController.translations["pages"]
                                    //     ["create_profile"]["address"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    // validator: (value) {
                                    //   if (value == null || value.isEmpty) {
                                    //     return _translationController
                                    //                 .translations["pages"]
                                    //             ["create_profile"]
                                    //         ["zip_code_required"];
                                    //   }

                                    //   return null;
                                    // },
                                    controller: controller23,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["code"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                    onChanged: (value) {
                                      List<String> matchingLocalites =
                                          clientDataController.clientData.value
                                                  ?.codesPostaux
                                                  .where((code) =>
                                                      code.codePostal == value)
                                                  .map((code) => code.localite)
                                                  .toList() ??
                                              [];

                                      if (matchingLocalites.isNotEmpty) {
                                        _matchingNamesStreamController1
                                            .add(matchingLocalites);

                                        controller24.text =
                                            matchingLocalites.first;
                                      } else {
                                        _matchingNamesStreamController1.add([]);
                                        controller24.text = '';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          StreamBuilder<List<String>>(
                            stream: _matchingNamesStreamController1.stream,
                            builder: (context, snapshot) {
                              List<String> matchingNames =
                                  snapshot.data ?? []; // Get the matching names

                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                child: CustomTextform(
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return _translationController
                                  //             .translations["pages"]
                                  //         ["create_profile"]["city_required"];
                                  //   }
                                  //   return null;
                                  // },
                                  placeholder: _translationController
                                          .translations["pages"]["mes_adresses"]
                                      ["city"],
                                  suffix: matchingNames.length > 1
                                      ? Icon(Icons.arrow_drop_down_rounded)
                                      : null,
                                  fillColor: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? const Color(0xFF4E4E4E)
                                          .withOpacity(0.20)
                                      : AppConst.inactiveInd.withOpacity(0.62),
                                  iconPath: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? "assets/images/smile.svg"
                                      : "assets/images/smile_dark.svg",
                                  controller: controller24,
                                  enabled: controller23.text.isNotEmpty,
                                  readOnly: true,
                                  onTap: () {
                                    if (matchingNames.length > 0) {
                                      _showDropdownMenu1(
                                          context, matchingNames);
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding:
                                EdgeInsets.only(right: 190.w, bottom: 16.h),
                            child: Text(
                              _translationController.translations["pages"]
                                  ["wcd"]["installation_address_title"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 14,
                                  ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value!.length > 120) {
                                  return 'value cannot exceed 120 caracter';
                                }
                                return null;
                              },
                              controller: controller25,
                              placeholder:
                                  _translationController.translations["pages"]
                                      ["wcd"]["adresse_installation"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      // if (value == null || value.isEmpty) {
                                      //   return 'numéro cannot be empty';
                                      // } else
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller26,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["create_profile"]["number"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller27,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["floor"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 15, right: 15),
                            child: Row(
                              children: [
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    validator: (value) {
                                      if (value!.length > 4) {
                                        return _translationController
                                                .translations["pages"]["wcd"]
                                            ["length"];
                                      }
                                      return null;
                                    },
                                    controller: controller28,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["box"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                  ),
                                ),
                                const SizedBox(
                                  width: 20,
                                ),
                                Expanded(
                                  child: CustomTextform(
                                    fillColor: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? const Color(0xFF4E4E4E)
                                            .withOpacity(0.20)
                                        : AppConst.inactiveInd
                                            .withOpacity(0.62),
                                    keyboardType: TextInputType.number,
                                    // validator: (value) {
                                    //   if (value == null || value.isEmpty) {
                                    //     return _translationController
                                    //                 .translations["pages"]
                                    //             ["create_profile"]
                                    //         ["zip_code_required"];
                                    //   }

                                    //   return null;
                                    // },
                                    controller: controller29,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["mes_adresses"]["code"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                    onChanged: (value) {
                                      List<String> matchingLocalites =
                                          clientDataController.clientData.value
                                                  ?.codesPostaux
                                                  .where((code) =>
                                                      code.codePostal == value)
                                                  .map((code) => code.localite)
                                                  .toList() ??
                                              [];

                                      if (matchingLocalites.isNotEmpty) {
                                        _matchingNamesStreamController2
                                            .add(matchingLocalites);

                                        controller30.text =
                                            matchingLocalites.first;
                                      } else {
                                        _matchingNamesStreamController1.add([]);
                                        controller30.text = '';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 15.h,
                          ),
                          StreamBuilder<List<String>>(
                            stream: _matchingNamesStreamController2.stream,
                            builder: (context, snapshot) {
                              List<String> matchingNames =
                                  snapshot.data ?? []; // Get the matching names

                              return Padding(
                                padding:
                                    const EdgeInsets.only(left: 15, right: 15),
                                child: CustomTextform(
                                  // validator: (value) {
                                  //   if (value == null || value.isEmpty) {
                                  //     return _translationController
                                  //             .translations["pages"]
                                  //         ["create_profile"]["city_required"];
                                  //   }
                                  //   return null;
                                  // },
                                  placeholder: _translationController
                                          .translations["pages"]["mes_adresses"]
                                      ["city"],
                                  suffix: matchingNames.length > 1
                                      ? Icon(Icons.arrow_drop_down_rounded)
                                      : null,
                                  fillColor: Theme.of(context).brightness ==
                                          Brightness.dark
                                      ? const Color(0xFF4E4E4E)
                                          .withOpacity(0.20)
                                      : AppConst.inactiveInd.withOpacity(0.62),
                                  iconPath: Theme.of(context).brightness ==
                                          Brightness.light
                                      ? "assets/images/smile.svg"
                                      : "assets/images/smile_dark.svg",
                                  controller: controller30,
                                  enabled: controller29.text.isNotEmpty,
                                  readOnly: true,
                                  onTap: () {
                                    if (matchingNames.length > 0) {
                                      _showDropdownMenu2(
                                          context, matchingNames);
                                    }
                                  },
                                ),
                              );
                            },
                          ),
                        ],
                      )
                    : SizedBox(),
                SizedBox(
                  height: 35.h,
                ),
                Button_swipe(
                  title: _translationController.translations["pages"]
                      ["create_profile"]["confirm"],
                  action: () {
                    String prefix =
                        Get.find<CustomPhoneController>().getPrefix();
                    String phoneNumber = controller7.text;
                    var phoneC = prefix +
                        (phoneNumber.startsWith('0')
                            ? phoneNumber.substring(1)
                            : phoneNumber);

                    // String phoneNumber = controller7.text;
                    // String phoneC = '$prefix$phoneNumber';
                    if (formkey.currentState!.validate()) {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (context) => cin_welcome_call(
                                  widget.typecontract,
                                  widget.result,
                                  widget.codeverif,
                                  selectedValue1 == "Monsieur" ? 1 : 2,
                                  type_client,
                                  controller1.text,
                                  controller2.text,
                                  controller3.text,
                                  controller4.text,
                                  controller5.text,
                                  controller6.text,
                                  controller7.text,
                                  controller8.text,
                                  controller9.text,
                                  controller10.text,
                                  controller11.text,
                                  controller12.text,
                                  controller13.text,
                                  controller14.text,
                                  controller15.text,
                                  controller16.text,
                                  controller17.text,
                                  controller18.text,
                                  controller19.text,
                                  controller20.text,
                                  controller21.text,
                                  controller22.text,
                                  controller23.text,
                                  controller24.text,
                                  controller25.text,
                                  controller26.text,
                                  controller27.text,
                                  controller28.text,
                                  controller29.text,
                                  controller30.text,
                                  id1,
                                  id2,
                                  id3,
                                  id4,
                                  phoneC,
                                )),
                      );
                    }
                  },
                ),
                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          )),
        ),
      ),
    );
  }

  void _showDropdownMenu(BuildContext context, List<String> matchingLocalites) {
    showModalBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.background,
      context: context,
      builder: (context) => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 5.h),
              Container(
                height: 5.h,
                width: 80.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xFF787E89),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: matchingLocalites.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      matchingLocalites[index],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    onTap: () {
                      controller18.text = matchingLocalites[index];
                      Navigator.pop(context);

                      CodesPostaux? selectedCode = clientDataController
                          .clientData.value?.codesPostaux
                          .firstWhere(
                        (code) => code.localite == matchingLocalites[index],
                        orElse: () => CodesPostaux(
                          id: 0,
                          codePostal: '0',
                          localite: 'No matching localite found',
                        ),
                      );

                      if (selectedCode != null) {
                        id4 = selectedCode.id;
                        print('Selected ID: ${selectedCode.id}');
                        print(
                            'Selected CodePostal client: ${selectedCode.codePostal}');
                        print(
                            'Selected Localite client: ${selectedCode.localite}');
                      } else {
                        print('No matching CodesPostaux found.');
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDropdownMenu1(
      BuildContext context, List<String> matchingLocalites) {
    showModalBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.background,
      context: context,
      builder: (context) => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 5.h),
              Container(
                height: 5.h,
                width: 80.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xFF787E89),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: matchingLocalites.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      matchingLocalites[index],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    onTap: () {
                      controller24.text = matchingLocalites[index];
                      Navigator.pop(context);

                      CodesPostaux? selectedCode1 = clientDataController
                          .clientData.value?.codesPostaux
                          .firstWhere(
                        (code) => code.localite == matchingLocalites[index],
                        orElse: () => CodesPostaux(
                          id: 0,
                          codePostal: '0',
                          localite: 'No matching localite found',
                        ),
                      );

                      if (selectedCode1 != null) {
                        id3 = selectedCode1.id;
                        print('Selected ID: ${selectedCode1.id}');
                        print(
                            'Selected CodePostal facturation: ${selectedCode1.codePostal}');
                        print(
                            'Selected Localite facturation: ${selectedCode1.localite}');
                      } else {
                        print('No matching CodesPostaux found.');
                        print('No matching CodesPostaux found.');
                        print('No matching CodesPostaux found.');
                        print('No matching CodesPostaux found.');
                        print('No matching CodesPostaux found.');
                        print('No matching CodesPostaux found.');
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showDropdownMenu2(
      BuildContext context, List<String> matchingLocalites) {
    showModalBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.background,
      context: context,
      builder: (context) => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 5.h),
              Container(
                height: 5.h,
                width: 80.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xFF787E89),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: matchingLocalites.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      matchingLocalites[index],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    onTap: () {
                      controller30.text = matchingLocalites[index];
                      Navigator.pop(context);

                      CodesPostaux? selectedCode2 = clientDataController
                          .clientData.value?.codesPostaux
                          .firstWhere(
                        (code) => code.localite == matchingLocalites[index],
                        orElse: () => CodesPostaux(
                          id: 0,
                          codePostal: '0',
                          localite: 'No matching localite found',
                        ),
                      );

                      if (selectedCode2 != null) {
                        id2 = selectedCode2.id;
                        print('Selected ID: ${selectedCode2.id}');
                        print(
                            'Selected CodePostal installation: ${selectedCode2.codePostal}');
                        print(
                            'Selected Localite installation: ${selectedCode2.localite}');
                      } else {
                        print('No matching CodesPostaux found.');
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showFormesJuridiquesDropdown(BuildContext context) {
    List<FormesJuridiques> formesJuridiquesList =
        clientDataController.getFormesJuridiquesList();

    showModalBottomSheet(
      backgroundColor: Theme.of(context).colorScheme.background,
      context: context,
      builder: (context) => SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Container(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              SizedBox(height: 5.h),
              Container(
                height: 5.h,
                width: 80.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20.r),
                  color: const Color(0xFF787E89),
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: formesJuridiquesList.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      formesJuridiquesList[index].affichage,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    onTap: () {
                      controller2.text = formesJuridiquesList[index].affichage;
                      Navigator.pop(context);

                      FormesJuridiques? selectedFormeJuridique =
                          formesJuridiquesList[index];
                      id1 = selectedFormeJuridique.id;
                      print('Selected ID: ${selectedFormeJuridique.id}');
                      print('Selected Nom: ${selectedFormeJuridique.nom}');
                      print(
                          'Selected Affichage: ${selectedFormeJuridique.affichage}');
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) async {
    String? newValue = await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min, // Use min to wrap content
          children: [
            ListTile(
              title: Text(
                _translationController.translations["pages"]["translations"]
                    ["french"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  _translationController.translations["pages"]["translations"]
                      ["french"],
                );
              },
            ),
            ListTile(
              title: Text(
                _translationController.translations["pages"]["translations"]
                    ["english"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  _translationController.translations["pages"]["translations"]
                      ["english"],
                );
              },
            ),
            ListTile(
              title: Text(
                _translationController.translations["pages"]["translations"]
                    ["dutch"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  _translationController.translations["pages"]["translations"]
                      ["dutch"],
                );
              },
            ),
          ],
        );
      },
    );

    if (newValue != null) {
      setState(() {
        selectedLanguage = newValue;
        controller10.text = selectedLanguage;
      });
    }
  }
}
