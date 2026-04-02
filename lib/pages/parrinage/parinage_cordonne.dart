import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:usmile/bloc/bloc_parrainage/bloc_parrainage_bloc.dart';
import 'package:usmile/bloc/bloc_parrainage/repo_parrainage.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/rounded_container.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/pages/parrinage/parrinage_telecom.dart';
import 'package:usmile/pages/parrinage/widgets/dots_row.dart';

class Parrinage_cordonne extends StatefulWidget {
  final String? email;
  final String? phone;
  Parrinage_cordonne({super.key, this.email, this.phone});

  @override
  State<Parrinage_cordonne> createState() => _Parrinage_cordonneState();
}

final TranslationController translationController =
    Get.put(TranslationController());

class _Parrinage_cordonneState extends State<Parrinage_cordonne> {
  final formKey = GlobalKey<FormState>();
  TextEditingController nom = TextEditingController();
  TextEditingController prenom = TextEditingController();
  TextEditingController datenes = TextEditingController();
  TextEditingController lang = TextEditingController();
  bool option1Selected = true;
  bool option2Selected = false;
  String sex = "female";
  ValueNotifier<bool> isChecked = ValueNotifier<bool>(false);
  String selectedLanguage = 'Changer la langue'; 
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SingleChildScrollView(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 30.h),
          child: Container(
            width: 372.w,
            decoration: BoxDecoration(
                color: AppConst.slidebtnleft.withOpacity(0.12),
                borderRadius: BorderRadius.circular(22.r)),
            child: Form(
              key: formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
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
                          ["win"],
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
                    secondContainer: AppConst.slidebtncenter,
                    thirdContainer: Colors.white,
                  ),
                  SizedBox(height: 33.h),
                  Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 40.w,
                    ),
                    child: Text(
                      translationController.translations["pages"]["referral"]
                          ["step2_paragraph"],
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 13.sp,
                          ),
                    ),
                  ),
                  SizedBox(
                    height: 40.h,
                  ),
                  Center(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Row(
                          children: [
                            Radio(
                              activeColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppConst.slidebtnright
                                  : AppConst.slidebtncenter,
                              value: true,
                              groupValue: option1Selected,
                              onChanged: (bool? value) {
                                setState(() {
                                  option1Selected = value ?? false;
                                  option2Selected = false;
                                  sex = "female";
                                });
                              },
                            ),
                            Text(
                              translationController.translations["pages"]
                                  ["create_profile"]["sex_female"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 90.w,
                        ),
                        Row(
                          children: [
                            Radio(
                              activeColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? AppConst.slidebtnright
                                  : AppConst.slidebtncenter,
                              value: true,
                              groupValue: option2Selected,
                              onChanged: (bool? value) {
                                setState(() {
                                  option1Selected = false;
                                  option2Selected = value ?? false;
                                  sex = "male";
                                });
                              },
                            ),
                            Text(
                              translationController.translations["pages"]
                                  ["create_profile"]["sex_male"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 12.w, right: 12.w),
                    child: CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF4E4E4E).withOpacity(0.2)
                          : Colors.white,
                      controller: prenom,
                      validator: ((value) {
                        if (value == null || value.isEmpty) {
                          return translationController.translations["pages"]
                              ["create_profile"]["first_name_required"];
                        }

                        return null;
                      }),
                      keyboardType: TextInputType.text,
                      placeholder: translationController.translations["pages"]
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
                    padding: EdgeInsets.only(left: 12.w, right: 12.w),
                    child: CustomTextform(
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF4E4E4E).withOpacity(0.2)
                          : Colors.white,
                      controller: nom,
                      validator: ((value) {
                        if (value == null || value.isEmpty) {
                          return translationController.translations["pages"]
                              ["create_profile"]["last_name_required"];
                        }

                        return null;
                      }),
                      keyboardType: TextInputType.text,
                      placeholder: translationController.translations["pages"]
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
                    padding: EdgeInsets.only(left: 12.w, right: 12.w),
                    child: CustomTextform(
                      readOnly: true,
                      fillColor: Theme.of(context).brightness == Brightness.dark
                          ? const Color(0xFF4E4E4E).withOpacity(0.2)
                          : Colors.white,
                      onTap: () {
                        final currentDate = DateTime.now();
                        final minDate = DateTime(currentDate.year - 18,
                            currentDate.month, currentDate.day);

                        showDatePicker(
                          helpText: translationController.translations["pages"]
                              ["signup"]["chose_date"],

                          fieldLabelText: translationController
                              .translations["pages"]["signup"]["chose_date"],
                          context: context,
                          initialDate: minDate,
                          firstDate:
                              DateTime(1900), 
                          lastDate: minDate, 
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
                            datenes.text = formattedDate;
                          }
                        });
                      },
                      suffix: SvgPicture.asset(
                        Theme.of(context).brightness == Brightness.dark
                            ? "assets/images/calendar_dark.svg" 
                            : "assets/images/calendar.svg", 
                      ),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return translationController.translations["pages"]
                              ["create_profile"]["birth_date_required"];
                        }

                        return null;
                      },
                      controller: datenes,
                      placeholder: translationController.translations["pages"]
                          ["create_profile"]["birth_date"],
                      iconPath: Theme.of(context).brightness == Brightness.light
                          ? "assets/images/smile.svg"
                          : "assets/images/smile_dark.svg",
                    ),
                  ),
                  SizedBox(
                    height: 15.h,
                  ),
                  Padding(
                    padding: EdgeInsets.only(left: 12.w, right: 12.w),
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
                                  ? const Color(0xFF4E4E4E).withOpacity(0.2)
                                  : Colors.white,
                          controller: lang,
                          validator: ((value) {
                            if (value == null || value.isEmpty) {
                              return translationController.translations["pages"]
                                  ["create_profile"]["langue_required"];
                            }

                            return null;
                          }),
                          keyboardType: TextInputType.text,
                          placeholder:
                              translationController.translations["pages"]
                                  ["create_profile"]["langue"],
                          iconPath:
                              Theme.of(context).brightness == Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                        )),
                  ),
                  SizedBox(
                    height: 45.h,
                  ),
                  ButtonSwipeParrainage(
                    action: () {
                      if (formKey.currentState!.validate()) {
                        print(lang.text);
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) => MultiBlocProvider(
                                    providers: [
                                      BlocProvider(
                                        create: (context) =>
                                            MixPartnerDashbordBloc(
                                                ParrainageApiService()),
                                      ),
                                      BlocProvider(
                                        create: (context) => BlocParrainageBloc(
                                            (ParrainageApiService())),
                                      ),
                                    ],
                                    child: Parrinage_telecom(
                                      sex: sex,
                                      email: widget.email,
                                      phone: widget.phone,
                                      nom: nom.text,
                                      prenom: prenom.text,
                                      datenes: datenes.text,
                                      lang: lang.text,
                                    ),
                                  )),
                        );
                       
                      }
                    },
                    title: translationController.translations["pages"]
                        ["exchange"]['next_step'],
                  ),
                  SizedBox(
                    height: 30.h,
                  )
                ],
              ),
            ),
          ),
        )),
      ),
    );
  }

  void _showLanguageBottomSheet(BuildContext context) async {
    String? newValue = await showModalBottomSheet<String>(
      context: context,
      builder: (BuildContext context) {
        return Column(
          mainAxisSize: MainAxisSize.min, 
          children: [
            ListTile(
              title: Text(
                translationController.translations["pages"]["translations"]
                    ["french"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  translationController.translations["pages"]["translations"]
                      ["french"],
                );
              },
            ),
            ListTile(
              title: Text(
                translationController.translations["pages"]["translations"]
                    ["english"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  translationController.translations["pages"]["translations"]
                      ["english"],
                );
              },
            ),
            ListTile(
              title: Text(
                translationController.translations["pages"]["translations"]
                    ["dutch"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              ),
              onTap: () {
                Navigator.pop(
                  context,
                  translationController.translations["pages"]["translations"]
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
        lang.text = selectedLanguage;
      });
    }
  }

  void _showLanguageDropdown(BuildContext context) async {
    final RenderBox textField = context.findRenderObject() as RenderBox;

    String? newValue = await showMenu(
      context: context,
      position: RelativeRect.fromLTRB(
        textField.size.width -
            48.0, 
        textField.size.height,
        0,
        0,
      ),
      items: <PopupMenuEntry<String>>[
        PopupMenuItem<String>(
          value: 'Français',
          child: Text(
            translationController.translations["pages"]["translations"]
                ["french"],
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 14.sp,
                ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'Anglais',
          child: Text(
            translationController.translations["pages"]["translations"]
                ["english"],
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 14.sp,
                ),
          ),
        ),
        PopupMenuItem<String>(
          value: 'Néérlandais',
          child: Text(
            translationController.translations["pages"]["translations"]
                ["dutch"],
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  fontSize: 14.sp,
                ),
          ),
        ),
      ],
    );

    if (newValue != null) {
      setState(() {
        selectedLanguage = newValue;
        lang.text = selectedLanguage;
      });
    }
  }
}
