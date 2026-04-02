import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/welcome_call/welcome_call_digit.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/cin/photo_welcome_call.dart';
import 'package:usmile/pages/welcome_call_digital/User_info/welcome_call_questions/questions.dart';
import 'package:usmile/widgets/button_widget.dart';

class cin_welcome_call extends StatefulWidget {
  final String typecontract;
  final result;
  final String codeverif;
  final int? selectedValue1;
  final int? type_client;
  final String? controller1;
  final String? controller2;
  final String? controller3;
  final String? controller4;
  final String? controller5;
  final String? controller6;
  final String? controller7;
  final String? controller8;
  final String? controller9;
  final String? controller10;
  final String? controller11;
  final String? controller12;
  final String? controller13;
  final String? controller14;
  final String? controller15;
  final String? controller16;
  final String? controller17;
  final String? controller18;
  final String? controller19;
  final String? controller20;
  final String? controller21;
  final String? controller22;
  final String? controller23;
  final String? controller24;
  final String? controller25;
  final String? controller26;
  final String? controller27;
  final String? controller28;
  final String? controller29;
  final String? controller30;
  final int? id1;
  final int? id2;
  final int? id3;
  final int? id4;
  final String? phoneC;
  cin_welcome_call(
      this.typecontract,
      this.result,
      this.codeverif,
      this.selectedValue1,
      this.type_client,
      this.controller1,
      this.controller2,
      this.controller3,
      this.controller4,
      this.controller5,
      this.controller6,
      this.controller7,
      this.controller8,
      this.controller9,
      this.controller10,
      this.controller11,
      this.controller12,
      this.controller13,
      this.controller14,
      this.controller15,
      this.controller16,
      this.controller17,
      this.controller18,
      this.controller19,
      this.controller20,
      this.controller21,
      this.controller22,
      this.controller23,
      this.controller24,
      this.controller25,
      this.controller26,
      this.controller27,
      this.controller28,
      this.controller29,
      this.controller30,
      this.id1,
      this.id2,
      this.id3,
      this.id4,
      this.phoneC,
      {super.key});
  @override
  State<cin_welcome_call> createState() => _cin_welcome_callState();
}

String? base64data;
String? base64data1;
String? base64data2;
var darkmode = false;
bool isLoading = false;

class _cin_welcome_callState extends State<cin_welcome_call> {
  final contractService = Get.put(ContractService());

  TextEditingController cin = TextEditingController();
  @override
  Widget build(BuildContext context) {
    print(widget.controller10);
    print(widget.phoneC);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final TranslationController _translationController =
        Get.put(TranslationController());

    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(
            _translationController.translations["pages"]["profile"]
                ["id_information"],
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
              Navigator.of(context).pop();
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
        body: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 53.h),
              Align(
                alignment: Alignment.bottomLeft,
                child: Padding(
                  padding: EdgeInsets.only(left: 12.0),
                  child: Obx(() => Text(
                        _translationController.translations["pages"]["wcd"]
                                ["security"] ??
                            "Votre identification pour plus de sécurité!",
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              fontSize: 18.sp,
                            ),
                      )),
                ),
              ),
              SizedBox(height: 23.h),
              Column(
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 40.0),
                      child: Obx(() => Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["id_recto"],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: height * .0275,
                  ),
                  Photo_cin(
                    name: "assets/images/cin1.png",
                    onImagePicked: (base64Image) {
                      base64data = 'data:image/jpeg;base64,$base64Image';
                    },
                  ),
                ],
              ),
              SizedBox(
                width: width * .04,
              ),
              Column(
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 40.0),
                      child: Obx(() => Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["id_verso"],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: height * .0275,
                  ),
                  Photo_cin(
                    name: "assets/images/cin2.png",
                    onImagePicked: (base64Image1) {
                      base64data1 = 'data:image/jpeg;base64,$base64Image1';
                    },
                  ),
                ],
              ),
              SizedBox(
                height: height * .03,
              ),
              Column(
                children: [
                  Align(
                    alignment: Alignment.bottomLeft,
                    child: Padding(
                      padding: EdgeInsets.only(left: 40.0),
                      child: Obx(() => Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["selfie"],
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          )),
                    ),
                  ),
                  SizedBox(
                    height: height * .0275,
                  ),
                  Photo_cin(
                    name: "assets/images/cin3.png",
                    onImagePicked: (base64Image2) {
                      base64data2 = 'data:image/jpeg;base64,$base64Image2';
                    },
                  ),
                ],
              ),
              SizedBox(
                height: height * .06,
              ),
              Center(
                child: Obx(() => isLoading
                    ? Center(
                                      child: LoadingAnimationWidget.inkDrop(
                                        color: Theme.of(context).brightness ==
                                                Brightness.dark
                                            ? Colors.white
                                            : AppConst.text,
                                        size: 35,
                                      ),
                                    )
                    : Button_swipe(
                        title: _translationController.translations["pages"]
                            ["profile"]["update"],
                        action: () async {
                          setState(() {
                            isLoading = true;
                          });
                          String modifiedLang = '';
                          if (widget.controller10 == 'Français' ||
                              widget.controller10 == 'French' ||
                              widget.controller10 == 'Frans') {
                            modifiedLang = 'Fr';
                          } else if (widget.controller10 == 'Néerlandais' ||
                              widget.controller10 == 'Dutch' ||
                              widget.controller10 == 'Nederlands') {
                            modifiedLang = 'Nl';
                          } else if (widget.controller10 == 'Anglais' ||
                              widget.controller10 == "Engels" ||
                              widget.controller10 == "English") {
                            modifiedLang = 'En';
                          }

                          // print(base64data ?? '');
                          // print("image 222222222${base64data1 ?? ''}");
                          // print(base64data2 ?? '');
                          // print(widget.controller4 ?? '');
                          // print(widget.controller5 ?? '');
                          // print(widget.selectedValue1 ?? 0);
                          // print(widget.controller6 ?? '');
                          // print(widget.controller7 ?? '');
                          // print(widget.controller9 ?? '');
                          // print(widget.type_client ?? 0);
                          // print(widget.controller1 ?? '');
                          // print(widget.controller3 ?? '');
                          // print(widget.id1 ?? 0);
                          // print(widget.controller10 ?? '');
                          // print(widget.controller11 ?? '');
                          // print(widget.controller12 ?? '');
                          // print(widget.controller13 ?? '');
                          // print(widget.controller14 ?? '');
                          // print(widget.controller15 ?? '');
                          // print(widget.controller16 ?? '');
                          // print(widget.id2 ?? 0);
                          // print(widget.controller25 ?? '');
                          // print(widget.controller26 ?? '');
                          // print(widget.controller27 ?? '');
                          // print(widget.controller28 ?? '');
                          // print(widget.id4 ?? 0);
                          // print(widget.controller19 ?? '');
                          // print(widget.controller20 ?? '');
                          // print(widget.controller21 ?? '');
                          // print(widget.controller22 ?? '');
                          // print(widget.id3 ?? 0);
                          if (base64data != null &&
                              base64data1 != null &&
                              base64data2 != null) {
                            bool result = await contractService.updateUserData(
                              code: widget.codeverif,
                              contractType: widget.typecontract,
                              cinRecto: base64data ?? '',
                              cinVerso: base64data1 ?? '',
                              selfie: base64data2 ?? '',
                              nom: widget.controller4 ?? '',
                              prenom: widget.controller5 ?? '',
                              idCivilite: widget.selectedValue1 ?? 0,
                              dateNaissance: widget.controller6 ?? '',
                              // numeroContact: widget.controller7 ?? '',
                              numeroContact: widget.phoneC ?? '',
                              adresseEmail: widget.controller8 ?? '',
                              numeroCarteIdentite: widget.controller9 ?? '',
                              typeClient: widget.type_client ?? 0,
                              nomSociete: widget.controller1 ?? '',
                              numeroTva: widget.controller3 ?? '',
                              idFormeJuridique:
                                  widget.id1 != null ? widget.id1 : null,

                              // idFormeJuridique: widget.id1 ?? 0, //
                              // langue: widget.controller10 ?? '',
                              langue: modifiedLang,
                              iban: widget.controller11 ?? '',
                              bic: widget.controller12 ?? '',
                              adresseClient: widget.controller13 ?? '',
                              adresseClientNumero: widget.controller14 ?? '',
                              adresseClientBoite: widget.controller15 ?? '',
                              adresseClientEtage: widget.controller16 ?? '',
                              idAdresseClientCodePostal: widget.id2 ?? 0, //
                              adresseInstallation: widget.controller25 ?? '',
                              adresseInstallationNumero:
                                  widget.controller26 ?? '',
                              adresseInstallationBoite:
                                  widget.controller27 ?? '',
                              adresseInstallationEtage:
                                  widget.controller28 ?? '',
                              idAdresseInstallationCodePostal:
                                  widget.id4 != null ? widget.id4 : null,

                              // idAdresseInstallationCodePostal: widget.id4 ?? 0, //
                              adresseFacturation: widget.controller19 ?? '',
                              adresseFacturationNumero:
                                  widget.controller20 ?? '',
                              adresseFacturationBoite:
                                  widget.controller21 ?? '',
                              adresseFacturationEtage:
                                  widget.controller22 ?? '',
                              idAdresseFacturationCodePostal:
                                  widget.id3 != null ? widget.id3 : null,

                              // idAdresseFacturationCodePostal: widget.id3 ?? 0, //
                            );

                            if (result) {
                              print('Update was successful');
                              setState(() {
                                isLoading = false;
                              });
                              base64data = "";
                              base64data1 = "";
                              base64data2 = "";
                              Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => questions_wc(
                                    widget.typecontract,
                                    widget.result,
                                    widget.codeverif),
                              ));
                            } else {
                              setState(() {
                                isLoading = false;
                              });
                              base64data = "";
                              base64data1 = "";
                              base64data2 = "";
                              showDialog(
                                context: context,
                                builder: (BuildContext context) {
                                  return FailureDialog(
                                    failureMessage: _translationController
                                            .translations["pages"]["dashboard"]
                                        ['error_title'],
                                    // "Veuillez vérifier vos cordonnées",
                                  );
                                },
                              );
                            }
                          } else {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                              .translations["pages"]
                                          ["dashboard"]['add_photos'] ??
                                      "add photos",
                                  //_translationController.translations["pages"]
                                  //["dashboard"]['error_title'],
                                );
                              },
                            );
                          }
                        })),
              ),
              SizedBox(height: 20.h)
            ],
          ),
        ));
  }
}
