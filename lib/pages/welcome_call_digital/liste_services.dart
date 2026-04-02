import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/welcome_call/welcome_call_digit.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_tabbar.dart';
import 'package:usmile/pages/welcome_call_digital/welcomcallsuccess.dart';
import 'package:usmile/widgets/button_widget.dart';

class ListeServices extends StatefulWidget {
  final dynamic result;
  final String? typecontract;
  final String? codeverif;
  ListeServices(this.typecontract, this.result, this.codeverif, {Key? key})
      : super(key: key);

  @override
  State<ListeServices> createState() => _ListeServicesState();
}

bool? value = false;

class _ListeServicesState extends State<ListeServices> {
  final TranslationController _translationController =
      Get.put(TranslationController());
  final contractService = Get.put(ContractService());
  dynamic result;
  @override
  Widget build(BuildContext context) {
    List<dynamic> servicesFixes =
        (widget.result['services_fixes'] ?? []) as List<dynamic>;

    List<dynamic> servicesMobiles =
        (widget.result['services_mobiles'] ?? []) as List<dynamic>;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Obx(() => Text(
              _translationController.translations["pages"]["wcd"]
                  ["services_list"],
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
      body: Container(
        padding: EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Checkbox(
                      value: value,
                      onChanged: (newValue) {
                        setState(() {
                          value = newValue;
                        });
                      },
                      activeColor: value == true
                          ? Theme.of(context).brightness == Brightness.dark
                              ? Colors.white
                              : Color(0xff511DE3)
                          : null,
                    ),
                    Flexible(
                      child: Obx(() => Text(
                            _translationController.translations["pages"]["wcd"]
                                ["services_list_text"],
                            textAlign: TextAlign.start,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          )),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * .5,
                  child: ListView(
                    children: [
                      //////////////Proximus
                      servicesMobiles.length > 0
                          ? Column(
                              children: [
                                Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      _translationController
                                              .translations["pages"]["wcd"]
                                          ["services_mobiles"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                              fontSize: 15.sp,
                                              fontWeight: FontWeight.bold),
                                    )),
                                SizedBox(
                                  height: 20,
                                ),
                                ...servicesMobiles
                                    .map((service) => _buildListItem(
                                        service['nom'], "Subtitle 1"))
                                    .toList(),
                              ],
                            )
                          : SizedBox(),
                      SizedBox(
                        height: 15,
                      ),
                      servicesFixes.length > 0
                          ? Column(
                              children: [
                                Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      _translationController
                                              .translations["pages"]["wcd"]
                                          ["services_fixes"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                          ),
                                    )),
                                SizedBox(
                                  height: 20,
                                ),
                                ...servicesFixes.map((service) {
                                  String translatedService = service['nom'];

                                  if (service['nom'] == "Téléphonie fixe") {
                                    translatedService = _translationController
                                                .translations["pages"]["wcd"]
                                            ["telephonie_fixe"] ??
                                        service['nom'];
                                  } else if (service['nom'] ==
                                      "Décodeur supplémentaire") {
                                    translatedService = _translationController
                                                .translations["pages"]["wcd"]
                                            ["decodeur_sup"] ??
                                        service['nom'];
                                  } else if (service['nom'] == "Booster Wifi") {
                                    translatedService = _translationController
                                                .translations["pages"]["wcd"]
                                            ["wifi_booster"] ??
                                        service['nom'];
                                  } else if (service['nom'] ==
                                      "Appels illimités 24/7 à l'étranger (1000 minutes)") {
                                    translatedService = _translationController
                                                .translations["pages"]["wcd"]
                                            ["appl_ilimitees_1"] ??
                                        service['nom'];
                                  } else if (service['nom'] ==
                                      "Appels illimités vers les numéros fixes 24h/24 et 7j/7 pendant la journée (2000 minutes) à l'étranger") {
                                    translatedService = _translationController
                                                .translations["pages"]["wcd"]
                                            ["appl_ilimitees_2"] ??
                                        service['nom'];
                                  }

                                  return _buildListItem(
                                      translatedService, "Subtitle 1");
                                }).toList(),
                              ],
                            )
                          : SizedBox(),
                      SizedBox(
                        height: 20,
                      ),

                      widget.result['mega_service'] != null
                          ? Column(
                              children: [
                                Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      _translationController
                                              .translations["pages"]["wcd"]
                                          ["services_mega"],
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 14.sp,
                                          ),
                                    )),
                                SizedBox(
                                  height: 20,
                                ),
                                _buildListItem(
                                    (widget.result['mega_service']['object'] ==
                                            'gaz_uniquement')
                                        ? _translationController.translations["pages"]
                                                ["wcd"]["gaz_only"] ??
                                            widget.result['mega_service']
                                                ['object']
                                        : (widget.result['mega_service']['object'] ==
                                                'electricite_uniquement')
                                            ? _translationController.translations["pages"]
                                                        ["wcd"]
                                                    ["electricity_only"] ??
                                                widget.result['mega_service']
                                                    ['object']
                                            : (widget.result['mega_service']
                                                        ['object'] ==
                                                    'electricite_et_gaz')
                                                ? _translationController
                                                            .translations["pages"]["wcd"]
                                                        ["gaz_and_electricity"] ??
                                                    widget.result['mega_service']['object']
                                                : widget.result['mega_service']['object'],
                                    ""),
                              ],
                            )
                          : SizedBox(),
                    ],
                  ),
                ),
                SizedBox(height: 50.h),
                Center(
                  child: Button_swipe(
                      title: _translationController.translations["pages"]
                          ["profile"]["update"],
                      action: () async {
                        try {
                          result = await contractService.requestWelcomeCall(
                            code: widget.codeverif.toString(),
                            contractType: widget.typecontract.toString(),
                            condition: value,
                          );

                          if (result) {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                builder: (context) => welcomcallsuccess(),
                              ),
                            );
                          } else {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: "error",
                                );
                              },
                            );
                          }
                        } catch (e) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return FailureDialog(
                                failureMessage: e.toString(),
                              );
                            },
                          );
                        }
                      }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListItem(String title, String subtitle) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 8),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.light
              ? Color(0xFF7F52FF)
              : Color(0xFFE3E3E3).withOpacity(0.2),
        ),
        color: Theme.of(context).brightness == Brightness.light
            ? Color(0xFFDED8F0).withOpacity(0.36)
            : Color(0xFF4E4E4E).withOpacity(0.2),
        borderRadius: BorderRadius.all(Radius.circular(16.r)),
      ),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
