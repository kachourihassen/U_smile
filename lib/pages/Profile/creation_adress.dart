import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_bloc.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_event.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_state.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/bloc/bloc_user/user_state.dart';
import 'package:usmile/bloc/zipCodes/zipCodes_controller.dart';
import 'package:usmile/bloc/zipCodes/zipCodes_model.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/core/widgets/custom_dialog_succes.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/profile_menu.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/custom_textfield.dart';
import 'package:usmile/widgets/button_widget.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class creation_adress extends StatefulWidget {
  const creation_adress({Key? key}) : super(key: key);

  @override
  State<creation_adress> createState() => _creation_adressState();
}

class _creation_adressState extends State<creation_adress> {
  TextEditingController adress = TextEditingController();
  TextEditingController numero = TextEditingController();
  TextEditingController etage = TextEditingController();
  TextEditingController boite = TextEditingController();
  TextEditingController codepost = TextEditingController();
  TextEditingController ville = TextEditingController();
  int? id_zip;
  bool option1Selected = false;
  bool option2Selected = false;
  String? selectedValue;
  String? selectedValue2;
  UserBloc? _userBloc;
  ProfileadressBloc? _profileadressBloc;
  String? namezipdata = "";
  String? regiondata = "";
  String? villeZip = "";
  late Future<UserState> _userDataFuture;
  final formKey = GlobalKey<FormState>();
  final TranslationController _translationController =
      Get.put(TranslationController());

  UserModel? userModel;
  final ZipCodesController zipCodesController = Get.put(ZipCodesController());
  final StreamController<List<String>> _matchingNamesStreamController =
      StreamController<List<String>>();
  ZipCodes?
      selectedZipCode; 
  String? UserinitialZipCode; 


  @override
  void initState() {
    super.initState();
    _userBloc = BlocProvider.of<UserBloc>(context);
    _profileadressBloc = BlocProvider.of<ProfileadressBloc>(context);
    _userDataFuture = _fetchUserData();
    data();
    userService.getUserDetailsall().then((value) {
      var data = User.fromJson(value);
      selectedValue = data.profile!.habitationType;
      print("initial sex value $selectedValue");
      id_zip = data.profile!.zipCodeId;
      adress.text = data.profile!.address.toString();
      adress.text = (adress.text == "null") ? "" : adress.text;
      numero.text = data.profile!.number.toString();
      numero.text = (numero.text == "null") ? "" : numero.text;
      etage.text = data.profile!.stage.toString();
      etage.text = (etage.text == "null") ? "" : etage.text;
      boite.text = data.profile!.box.toString();
      boite.text = (boite.text == "null") ? "" : boite.text;
      ville.text = namezipdata!;
      codepost.text = regiondata!;
      zipCodesController.fetchZipCodes();
    });
  }

  void data() async {
    await NamezipManager().loadNamezip();
    namezipdata = NamezipManager().namezip;
    await RegionManager().loadRegion();
    regiondata = RegionManager().region;
    ever(zipCodesController.zipCodes, (_) {
      int? idFromAuth = id_zip;
      print("zip code id of user $idFromAuth");

      ZipCodes matchingZipCode = zipCodesController.zipCodes.firstWhere(
        (zipCode) => zipCode.id == idFromAuth,
        orElse: () => ZipCodes(
          id: 0,
          zipCode: 0,
          name: '',
          region: Region.NAMUR,
        ),
      );

      // Populate the text field controllers with the values
      codepost.text = (matchingZipCode.zipCode?.toString() ?? '') == "0"
          ? ""
          : matchingZipCode.zipCode?.toString() ?? '';
      // print("codepost : ${codepost.text}");
      ville.text = matchingZipCode.name ?? '';
      // print("villeeeeee : ${ville.text}");
      // print("ville zip $villeZip");
      UserinitialZipCode = matchingZipCode.zipCode?.toString();
      // print("ville zip $UserinitialZipCode");
    });
  }

  UserService userService = UserService();
  @override
  Widget build(BuildContext context) {
    print("region data : ${regiondata}");
    codepost.text = (codepost.text == "") ? "" : codepost.text;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: Obx(() => Text(
              _translationController.translations["pages"]["profile"]
                  ["address"],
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
      body: GestureDetector(
        onTap: () {
         
          FocusScope.of(context).unfocus();
        },
        child: FutureBuilder<UserState>(
          future: _userDataFuture,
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
            } else if (snapshot.hasData && snapshot.data is UserSuccState) {

              return SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      const SizedBox(height: 35),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedValue = 'individual';
                                    selectedValue2 = 'individual';
                                  });
                                },
                                child: Row(
                                  children: [
                                    Radio(
                                      activeColor:
                                          Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? AppConst.slidebtnright
                                              : AppConst.text,
                                      value: 'individual',
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedValue = value as String;
                                          selectedValue2 = value;
                                        });
                                      },
                                    ),
                                    Text(
                                        _translationController
                                                .translations["pages"]
                                            ["mes_adresses"]["housing"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 14,
                                            )),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedValue = 'building';
                                    selectedValue2 = 'building';
                                  });
                                },
                                child: Row(
                                  children: [
                                    Radio(
                                      activeColor:
                                          Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? AppConst.slidebtnright
                                              : AppConst.text,
                                      value: 'building',
                                      groupValue: selectedValue,
                                      onChanged: (value) {
                                        setState(() {
                                          selectedValue = value;
                                          selectedValue2 = value;
                                        });
                                      },
                                    ),
                                    Text(
                                        _translationController
                                                .translations["pages"]
                                            ["mes_adresses"]["building"],
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 14,
                                            )),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 30,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 15),
                        child: Column(
                          children: [
                            CustomTextform(
                              fillColor: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? const Color(0xFF4E4E4E).withOpacity(0.20)
                                  : AppConst.inactiveInd.withOpacity(0.62),
                              keyboardType: TextInputType.text,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return _translationController
                                          .translations["pages"]
                                      ["create_profile"]["address_required"];
                                }
                                if (value.length < 3 || value.length > 60) {
                                  return _translationController
                                          .translations["pages"]
                                      ["create_profile"]["address_length"];
                                }

                                return null;
                              },
                              controller: adress,
                              placeholder:
                                  _translationController.translations["pages"]
                                      ["create_profile"]["address"],
                              iconPath: Theme.of(context).brightness ==
                                      Brightness.light
                                  ? "assets/images/smile.svg"
                                  : "assets/images/smile_dark.svg",
                            ),
                            const SizedBox(height: 30),
                            if (selectedValue == "building")
                              Row(
                                children: [
                                  Expanded(
                                    child: CustomTextform(
                                      fillColor: Theme.of(context).brightness ==
                                              Brightness.dark
                                          ? const Color(0xFF4E4E4E)
                                              .withOpacity(0.20)
                                          : AppConst.inactiveInd
                                              .withOpacity(0.62),
                                      keyboardType: TextInputType.text,
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["box_required"];
                                        }
                                        if (value.length > 4) {
                                          return _translationController
                                                  .translations["pages"]
                                              ["create_profile"]["box_length"];
                                        }

                                        return null;
                                      },
                                      controller: boite,
                                      placeholder: _translationController
                                              .translations["pages"]
                                          ["create_profile"]["box"],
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
                                              ["floor_required"];
                                        }
                                        if (value.length > 2) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["floor_length"];
                                        }
                                        if (!RegExp(r'^[0-9]+$')
                                            .hasMatch(value)) {
                                          return _translationController
                                                      .translations["pages"]
                                                  ["create_profile"]
                                              ["floor_numeric"];
                                        }

                                        return null;
                                      },
                                      controller: etage,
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
                            const SizedBox(height: 30),
                            Row(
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
                                                    .translations["pages"]
                                                ["create_profile"]
                                            ["number_required"];
                                      }
                                      if (value.isEmpty || value.length > 4) {
                                        return _translationController
                                                .translations["pages"]
                                            ["create_profile"]["number_length"];
                                      }
                                      if (!RegExp(r'^[0-9]+$')
                                          .hasMatch(value)) {
                                        return _translationController
                                                    .translations["pages"]
                                                ["create_profile"]
                                            ["number_numeric"];
                                      }

                                      return null;
                                    },
                                    controller: numero,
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
                                      if (value == null || value.isEmpty) {
                                        return _translationController
                                                    .translations["pages"]
                                                ["create_profile"]
                                            ["zip_code_required"];
                                      } else if (value.length != 4 ||
                                          !RegExp(r'^\d+$').hasMatch(value)) {
                                        return _translationController
                                                    .translations["pages"]
                                                ["create_profile"]
                                            ["zipcode_length"];
                                      }

                                      return null;
                                    },
                                    controller: codepost,
                                    placeholder: _translationController
                                            .translations["pages"]
                                        ["create_profile"]["postal_code"],
                                    iconPath: Theme.of(context).brightness ==
                                            Brightness.light
                                        ? "assets/images/smile.svg"
                                        : "assets/images/smile_dark.svg",
                                    onChanged: (value) {
                                      List<String> matchingNames =
                                          zipCodesController.zipCodes
                                              .where((zipCode) =>
                                                  zipCode.zipCode?.toString() ==
                                                  value)
                                              .map((zipCode) => zipCode.name)
                                              .whereType<String>()
                                              .toList();

                                      if (matchingNames.isNotEmpty) {
                                        _matchingNamesStreamController
                                            .add(matchingNames);
                                        ville.text = matchingNames.first;
                                      } else {
                                        _matchingNamesStreamController.add([]);
                                        ville.text = '';
                                      }
                                    },
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            StreamBuilder<List<String>>(
                              stream: _matchingNamesStreamController.stream,
                              builder: (context, snapshot) {
                                List<String> matchingNames = snapshot.data ??
                                    []; 

                                return CustomTextform(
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
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return _translationController
                                              .translations["pages"]
                                          ["create_profile"]["city_required"];
                                    }
                                    return null;
                                  },
                                  controller: ville,
                                  enabled: codepost.text.isNotEmpty,
                                  readOnly: true,
                                  onTap: () {
                                    if (matchingNames.length > 0) {
                                      _showDropdownMenu(context, matchingNames);
                                    }
                                  },
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      BlocListener<ProfileadressBloc, BlocProfileState>(
                        listener: (context, state) {
                          if (state is ProfileadressLoading) {
                          } else if (state is ProfileadressSuccessful) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return SuccesDialog(
                                  successMessage: _translationController
                                          .translations["pages"]["profile"]
                                      ["profile_updated"],
                                );
                              },
                            );
                            Navigator.of(context).pushReplacement(
                              PageRouteBuilder(
                                pageBuilder:
                                    (context, animation, secondaryAnimation) =>
                                        MultiBlocProvider(
                                  providers: [
                                    BlocProvider(
                                      create: (context) =>
                                          UserBloc((UserService())),
                                    ),
                                  ],
                                  child: const ProfileMenu(),
                                ),
                              ),
                            );
                          } else if (state is ProfileadressError) {
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return FailureDialog(
                                  failureMessage: _translationController
                                          .translations["pages"]["dashboard"]
                                      ['error_title'],
                                );
                              },
                            );
                          }
                        },
                        child: Button_swipe(
                          title: _translationController.translations["pages"]
                              ["profile"]["update"],
                          action: () {
                            print(codepost.text);
                            if (formKey.currentState!.validate()) {
                              id_zip == null ? id_zip = 201 : id_zip;
                              print(selectedValue);

                              _profileadressBloc!.add(
                                DoProfileadressEvent(
                                  habitation_type: selectedValue,
                                  number: numero.text,
                                  stage: etage.text,
                                  box: boite.text,
                                  zip_code_id: selectedZipCode?.id ?? id_zip,
                                  address: adress.text,
                                ),
                              );
                            }
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else {
              return const Center(
                child: Text('No data available'),
              );
            }
          },
        ),
      ),
    );
  }

  void _showDropdownMenu(BuildContext context, List<String> matchingNames) {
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
                    color: const Color(0xFF787E89)),
              ),
              ListView.builder(
                shrinkWrap: true,
                itemCount: matchingNames.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(
                      matchingNames[index],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 14.sp,
                          ),
                    ),
                    onTap: () {
                      ville.text = matchingNames[index];
                      Navigator.pop(context);

                      //find the ZipCodes object with the selected name
                      selectedZipCode = zipCodesController.zipCodes.firstWhere(
                        (zipCode) => zipCode.name == matchingNames[index],
                        orElse: () => ZipCodes(
                          id: 0, //replace with the default id value
                          zipCode: 0, //replace with the default zipCode value
                          name:
                              'No matching zip code found', //default name when no match is found
                          region: Region
                              .NAMUR, //replace with the default region value
                        ),
                      );

                      //print the id of the selected ZipCodes object
                      print('Selected ID: ${selectedZipCode!.id}');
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

  Future<UserState> _fetchUserData() async {
    try {
      _userBloc!.add(DogetUserEvent());
      await Future.delayed(const Duration(seconds: 2));
      return _userBloc!.state;
    } catch (error) {
      throw error;
    }
  }
}
