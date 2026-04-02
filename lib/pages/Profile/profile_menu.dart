import 'dart:convert';
import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tutorial_coach_mark/tutorial_coach_mark.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/delete_account/delete_account_repo.dart';
import 'package:usmile/core/widgets/tutorialDesc.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/models/user_model.dart';
import 'package:usmile/pages/Profile/creation_iban_bic.dart';
import 'package:image_picker/image_picker.dart';
import 'package:usmile/bloc/bloc_profie/bloc_profie_bloc.dart';
import 'package:usmile/bloc/bloc_profie/repo_profile.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/bloc/bloc_user/user_event.dart';
import 'package:usmile/bloc/bloc_user/user_state.dart';
import 'package:usmile/pages/Profile/Create_profile/widgets/clickable_list_tile.dart';
import 'package:usmile/pages/Profile/Create_profile/widgets/custom_progress_bar.dart';
import 'package:usmile/pages/Profile/creation_adress.dart';
import 'package:usmile/pages/Profile/creation_cin.dart';
import 'package:usmile/pages/Profile/creation_nom_prenom.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/widgets/tokenmanager.dart';
import 'package:image/image.dart' as img;
import '../../core/colors/app_const.dart';

class ProfileMenu extends StatefulWidget {
  const ProfileMenu({Key? key}) : super(key: key);

  @override
  State<ProfileMenu> createState() => _ProfileMenuState();
}

class _ProfileMenuState extends State<ProfileMenu> {
  final TranslationController _translationController = Get.find();

  UpdateProfileStep1ApiService apiService = UpdateProfileStep1ApiService();
  String emaildata = "";
  String imageBase64 = "";
  late bool switchValue = false;
  String token = "";
  double score = 0;
  UserBloc? _userBloc;
  double somme = 0.0;
  String? cin = "";
  ///////////////////////////////////////////////
  TutorialCoachMark? tutorialCoachMark;
  List<TargetFocus> targets = [];
  GlobalKey profileIlmageKey = GlobalKey();
  GlobalKey personalInfoKey = GlobalKey();
  GlobalKey adressesKey = GlobalKey();
  GlobalKey bankingInfoKey = GlobalKey();
  GlobalKey identityDocumentsKey = GlobalKey();
  GlobalKey biometricAuthKey = GlobalKey();
  GlobalKey accountDeleteKey = GlobalKey();
///////////////////////////////////////////////

  void _showTutorialPart1() {
    if (mounted) {
      _initTargets();
      tutorialCoachMark =
          TutorialCoachMark(targets: targets, useSafeArea: true, hideSkip: true)
            ..show(context: context);
    }
  }

  void _initTargets() {
    targets = [
      //PROFILEimage
      TargetFocus(
          identify: "profileIlmageKey",
          keyTarget: profileIlmageKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "U can click on ur profile picture to update it from gallery or from camera",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //personalInfo
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "personalInfoKey",
          keyTarget: personalInfoKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "In this section u can find all your personal infos , like first name, last name ... ",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //adresses
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "adressesKey",
          keyTarget: adressesKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "In this section u can update all the infos related to your addresse",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //bankingInfo
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "bankingInfoKey",
          keyTarget: bankingInfoKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "In this section u can update your banking info including your BIC and your IBAN",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //identityDocuments
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "identityDocumentsKey",
          keyTarget: identityDocumentsKey,
          contents: [
            TargetContent(
              align: ContentAlign.bottom,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "In this section , you should add your identity documents to verify your profile",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //biometricAuth
      TargetFocus(
          radius: 20.r,
          shape: ShapeLightFocus.RRect,
          identify: "biometricAuthKey",
          keyTarget: biometricAuthKey,
          contents: [
            TargetContent(
              align: ContentAlign.top,
              builder: (context, controller) {
                return TutorialDescription(
                  text:
                      "In this section you can enable loggin in  using biometrics ",
                  skip: "skip",
                  next: "next",
                  onNext: () {
                    controller.next();
                  },
                  onSkip: () {
                    controller.skip();
                  },
                );
              },
            )
          ]),
      //balance switcher
      // TargetFocus(
      //     radius: 20.r,
      //     identify: "accountDeleteKey",
      //     keyTarget: accountDeleteKey,
      //     contents: [
      //       TargetContent(
      //         align: ContentAlign.top,
      //         builder: (context, controller) {
      //           return TutorialDescription(
      //             text: "Using this button u can delete your account",
      //             skip: "skip",
      //             next: "Finish",
      //             onNext: () {
      //               controller.next();
      //             },
      //             onSkip: () {
      //               controller.skip();
      //             },
      //           );
      //         },
      //       )
      //     ]),
    ];
  }

  @override
  void dispose() {
    super.dispose();
    _userBloc!.close();
  }

  @override
  void initState() {
    super.initState();
    _userBloc = BlocProvider.of<UserBloc>(context);
    _userBloc!.add(DogetUserEvent());
    data();
    _loadSwitchValue();
    fetchDataAndUpdateSomme();
    // //showing the tutorial
    // Future.delayed(Duration(seconds: 1), () {
    //   if (mounted) {
    //     _showTutorialPart1();
    //   }
    // });
  }

  Future<void> fetchDataAndUpdateSomme() async {
    double value = await calculscore();
    setState(() {
      try {
        somme = (value / 12 * 100);
      } catch (e) {
        somme = 0;
      }
    });
  }

  void data() async {
    await EmailManager().loadEmail();
    emaildata = EmailManager().email;
    await TokenManager().loadToken();
    token = TokenManager().token;
    await CinManager().loadCin();
    cin = CinManager().cin;
  }

  UserService userService = UserService();
  Future<double> calculscore() async {
    var value = await userService.getUserDetailsall();
    var data = User.fromJson(value);
    score = 0.0;
    var sex = data.profile!.sex.toString();
    (sex != "null") ? score += 1 : score;

    var prenom = data.profile!.firstName.toString();
    (prenom != "null") ? score += 1 : score;

    var nom = data.profile!.lastName.toString();
    (nom != "null") ? score += 1 : score;

    var dndata = data.profile!.birthDate.toString();
    (dndata != "null") ? score += 1 : score;

    var cinRectoImageBase64 = data.profile!.cinRecto.toString();
    (cinRectoImageBase64 != "null") ? score += 1 : score;

    var cinVersoImageBase64 = data.profile!.cinVerso.toString();
    (cinVersoImageBase64 != "null") ? score += 1 : score;

    var selfieImageBase64 = data.profile!.selfie.toString();
    (selfieImageBase64 != "null") ? score += 1 : score;

    var cinscore = data.profile!.cin.toString();
    (cinscore != "null") ? score += 1 : score;

    var iban = data.profile!.iban.toString();
    (iban != "null") ? score += 1 : score;

    var bic = data.profile!.bic.toString();
    (bic != "null") ? score += 1 : score;

    var adress = data.profile!.address.toString();
    (adress != "null") ? score += 1 : score;

    var numero = data.profile!.number.toString();
    (numero != "null") ? score += 1 : score;

    return score;
  }

  Future<void> _loadSwitchValue() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      switchValue = prefs.getBool('switchValue') ?? false;
    });
  }

  _pickImage1() {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          content: IntrinsicHeight(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.camera_alt_outlined),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              _translationController.translations["pages"]
                                  ["create_profile"]["open_camera"],
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 12.sp,
                                  ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.camera);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
                Expanded(
                  child: ListTile(
                    title: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Icon(Icons.file_copy),
                        SizedBox(
                          width: 10.w,
                        ),
                        Expanded(
                          child: Text(
                            _translationController.translations["pages"]
                                ["create_profile"]["open_gallery"],
                            overflow: TextOverflow.ellipsis,
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 12.sp,
                                    ),
                          ),
                        ),
                      ],
                    ),
                    onTap: () {
                      _pickImage(ImageSource.gallery);
                      Navigator.of(context).pop();
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Uint8List resizeImage(Uint8List bytes,
      {int maxWidth = 800, int maxHeight = 800}) {
    img.Image? imageNullable = img.decodeImage(bytes);

    if (imageNullable != null) {
      if (imageNullable.width > maxWidth || imageNullable.height > maxHeight) {
        imageNullable =
            img.copyResize(imageNullable, width: maxWidth, height: maxHeight);
      }

      return Uint8List.fromList(img.encodeJpg(imageNullable));
    } else {
      print('Error: Failed to decode the image.');
      return Uint8List(0);
    }
  }

  Future<void> _pickImage(ImageSource source) async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: source);

    if (pickedFile != null) {
      final bytes = await pickedFile.readAsBytes();

      final resizedBytes = resizeImage(bytes, maxWidth: 800, maxHeight: 800);

      setState(() {
        imageBase64 = base64Encode(Uint8List.fromList(resizedBytes));
        token = TokenManager().token;
        apiService.uploadImage(token, 'data:image/jpeg;base64,$imageBase64');
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    String firstname = "";
    String lastname = "";
    String image = "";

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
          title: Text(
            _translationController.translations["pages"]["profile"]
                ["my_profile"],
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
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) =>
                        MultiBlocProvider(
                      providers: [
                        BlocProvider(
                          create: (context) => DashbordBloc((DashRepo())),
                        ),
                        BlocProvider(
                          create: (context) =>
                              BalenceDashbordBloc((DashRepo())),
                        ),
                        BlocProvider(
                          create: (context) => LeadfieulleBloc((DashRepo())),
                        ),
                        BlocProvider(
                          create: (context) => UserBloc((UserService())),
                        ),
                      ],
                      child: const Dashbord(),
                    ),
                    transitionsBuilder:
                        (context, animation, secondaryAnimation, child) {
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
                    transitionDuration: const Duration(milliseconds: 800),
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
              ))),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 26.w, vertical: 20.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 342.w,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.all(
                      Radius.circular(22.r),
                    ),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [
                        Color(0xff511DE3),
                        Color(0xff7600FF),
                        Color(0xff9F7CFF),
                      ],
                    )),
                child: Padding(
                  padding:
                      EdgeInsets.symmetric(vertical: 20.h, horizontal: 30.w),
                  child: Column(
                    children: [
                      BlocConsumer<UserBloc, UserState>(
                        builder: (context, state) {
                          if (state is UserSuccState) {
                            image = state.user.profile?.image ??
                                "https://cdn.icon-icons.com/icons2/1378/PNG/512/avatardefault_92824.png";
                            firstname =
                                state.user.profile!.firstName.toString();
                            lastname = state.user.profile!.lastName.toString();
                          }
                          return Column(
                            children: [
                              // GestureDetector(
                              //   onTap: () => _pickImage1(),
                              //   child: Container(
                              //     padding: const EdgeInsets.all(
                              //         2), // Adjust the padding to control the border width
                              //     decoration: BoxDecoration(
                              //       color: Colors
                              //           .white, // Set the color of the border
                              //       shape: BoxShape.circle,
                              //       border: Border.all(
                              //         color: AppConst
                              //             .text, // Set the color of the border
                              //         width: 2, // Set the width of the border
                              //       ),
                              //     ),
                              //     child: CircleAvatar(
                              //       radius: 43,
                              //       child: Center(
                              //         child: imageBase64.isNotEmpty
                              //             ? Image.memory(
                              //                 const Base64Decoder()
                              //                     .convert(imageBase64),
                              //                 width: 40,
                              //                 height: 40,
                              //                 fit: BoxFit.contain,
                              //               )
                              //             : CachedNetworkImage(
                              //                 imageUrl: image,
                              //                 placeholder: (context, url) =>
                              //                     const CircularProgressIndicator(),
                              //                 errorWidget: (context, url,
                              //                         error) =>
                              //                     const Icon(
                              //                         Icons.person_2_outlined),
                              //               ),
                              //       ),
                              //     ),
                              //   ),
                              // ),
                              GestureDetector(
                                key: profileIlmageKey,
                                onTap: () => _pickImage1(),
                                child: CircleAvatar(
                                  radius: 45,
                                  backgroundColor: AppConst.text,
                                  foregroundColor: Colors.transparent,
                                  child: Container(
                                    padding: EdgeInsets.all(2),
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                          width: 2, color: Colors.white),
                                    ),
                                    child: ClipOval(
                                      child: Container(
                                        width: 86.w,
                                        height: 86.h,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                        ),
                                        child: imageBase64.isNotEmpty
                                            ? Image.memory(
                                                const Base64Decoder()
                                                    .convert(imageBase64),
                                                fit: BoxFit
                                                    .cover, // Use BoxFit.cover to maintain aspect ratio
                                              )
                                            : CachedNetworkImage(
                                                imageUrl: image,
                                                placeholder: (context, url) =>
                                                    Center(
                                                  child: LoadingAnimationWidget
                                                      .inkDrop(
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? Colors.white
                                                        : AppConst.text,
                                                    size: 35,
                                                  ),
                                                ),
                                                errorWidget:
                                                    (context, url, error) =>
                                                        const Icon(Icons
                                                            .person_2_outlined),
                                              ),
                                      ),
                                    ),
                                  ),
                                ),
                              ),

                              SizedBox(height: 14.h),
                              Text(
                                "$firstname $lastname",
                                style: TextStyle(
                                    fontSize: 17.sp, color: Colors.white),
                              ),
                              SizedBox(height: 5.h),
                              Text(
                                emaildata,
                                style: TextStyle(
                                    fontSize: 12.sp, color: Colors.white),
                              ),
                            ],
                          );
                        },
                        listener: (context, state) {
                          Column(
                            children: [
                              CircleAvatar(
                                radius: 43,
                                child: Center(
                                  child: Image.network(
                                    image,
                                    width: 40,
                                    height: 40,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                              SizedBox(height: 14.h),
                              Text(
                                "$firstname $lastname",
                                style: TextStyle(
                                    fontSize: 17.sp, color: Colors.white),
                              ),
                              SizedBox(height: 5.h),
                              Text(
                                "${emaildata}",
                                style: TextStyle(
                                    fontSize: 12.sp, color: Colors.white),
                              ),
                            ],
                          );
                        },
                      ),
                      SizedBox(height: 18.h),
                      Visibility(
                          visible: somme !=
                              100, // Check if somme is not equal to 100
                          child: CustomProgressBar(
                            initialValue: 100,
                            currentValue: somme,
                            width: 271,
                            height: 11,
                            backgroundColor: Colors.white,
                            progressColor: AppConst.text,
                            borderRadius: 15,
                            borderColor: Colors.white,
                          ),
                          replacement: Container(
                            width: 190.w,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(17.r),
                              color: Colors.transparent,
                              border: Border.all(
                                  color: Colors.white.withOpacity(0.32)),
                            ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15.w, vertical: 8.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  FittedBox(
                                    fit: BoxFit.contain,
                                    child: Text(
                                      _translationController
                                              .translations["pages"]["profile"]
                                          ['compte_verifie'],
                                      style: TextStyle(
                                        fontFamily: "Montserrat",
                                        color: Colors.white,
                                        fontSize: 12.sp,
                                      ),
                                      maxLines:
                                          1, // Set maxLines to 1 to avoid text overflow
                                    ),
                                  ),
                                  SizedBox(
                                    width: 5.w,
                                  ),
                                  SvgPicture.asset(
                                      'assets/images/verif_icon.svg'),
                                ],
                              ),
                            ),
                          )),

                      SizedBox(height: 30.h),
                      //   TransparentRoundedButton(
                      //     buttonText: "Completer votre profil",
                      //     onPressed: () {
                      //       // Your button click logic here
                      //     },
                      //   )
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20.h),
              Container(
                width: 342.w,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.all(
                    Radius.circular(22.r),
                  ),
                  color: Theme.of(context).brightness == Brightness.dark
                      ? const Color(0xFF1B2948)
                      : AppConst.slidebtn,
                ),
                child: Padding(
                  padding: EdgeInsets.only(
                      top: 10.h, bottom: 10.h, left: 10.w, right: 10.w),
                  child: Column(
                    children: [
                      ClickableListTile(
                        key: personalInfoKey,
                        title: _translationController.translations["pages"]
                            ["profile"]['personnel_info'],
                        startImagePath:
                            Theme.of(context).brightness == Brightness.dark
                                ? 'assets/images/info_perso_dark.svg'
                                : 'assets/images/info_perso.svg',
                        width: 24.h,
                        height: 24.h,
                        onTap: () {
                          Navigator.of(context).push(
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      MultiBlocProvider(providers: [
                                BlocProvider(
                                  create: (context) =>
                                      UserBloc((UserService())),
                                ),
                                BlocProvider(
                                  create: (context) => ProfileBloc(
                                      (UpdateProfileStep1ApiService())),
                                ),
                              ], child: const CreationNomPrenom()),
                            ),
                          );
                        },
                      ),
                      ClickableListTile(
                        key: adressesKey,
                        title: _translationController.translations["pages"]
                            ["profile"]['address'],
                        startImagePath:
                            Theme.of(context).brightness == Brightness.dark
                                ? 'assets/images/mes_adresses_dark.svg'
                                : 'assets/images/mes_adresses.svg',
                        width: 24.h,
                        height: 24.h,
                        onTap: () {
                          Navigator.of(context).push(
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      MultiBlocProvider(providers: [
                                BlocProvider(
                                  create: (context) =>
                                      UserBloc((UserService())),
                                ),
                                BlocProvider(
                                  create: (context) => ProfileadressBloc(
                                      (UpdateProfileStep1ApiService())),
                                ),
                              ], child: creation_adress()),
                            ),
                          );
                        },
                      ),
                      ClickableListTile(
                        key: bankingInfoKey,
                        title: _translationController.translations["pages"]
                            ["profile"]['bank_details'],
                        startImagePath: Theme.of(context).brightness ==
                                Brightness.dark
                            ? 'assets/images/cordonnees_bancaires_dark.svg'
                            : 'assets/images/cordonnees_bancaires.svg', // Replace with your SVG path
                        width: 15.h,
                        height: 15.h,
                        onTap: () {
                          Navigator.of(context).push(
                            PageRouteBuilder(
                              pageBuilder:
                                  (context, animation, secondaryAnimation) =>
                                      MultiBlocProvider(providers: [
                                BlocProvider(
                                  create: (context) =>
                                      UserBloc((UserService())),
                                ),
                                BlocProvider(
                                  create: (context) => ProfileibanbicBloc(
                                      (UpdateProfileStep1ApiService())),
                                ),
                              ], child: const creation_iban_bic()),
                            ),
                          );
                        },
                      ),
                      cin == "null"
                          ? ClickableListTile(
                              key: identityDocumentsKey,
                              title:
                                  _translationController.translations["pages"]
                                      ["profile"]['id_information'],
                              startImagePath: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? 'assets/images/info_perso_dark.svg'
                                  : 'assets/images/info_perso.svg', // Replace with your SVG path
                              width: 24.h,
                              height: 24.h,
                              onTap: () {
                                Navigator.of(context).push(
                                  PageRouteBuilder(
                                    pageBuilder: (context, animation,
                                            secondaryAnimation) =>
                                        MultiBlocProvider(providers: [
                                      BlocProvider(
                                        create: (context) =>
                                            UserBloc((UserService())),
                                      ),
                                      BlocProvider(
                                        create: (context) => ProfilecinBloc(
                                            (UpdateProfileStep1ApiService())),
                                      ),
                                    ], child: const creation_cin()),
                                  ),
                                );
                              },
                            )
                          : const SizedBox(),
                      ClickableListTile(
                        key: biometricAuthKey,
                        title: _translationController.translations["pages"]
                            ["profile"]['biometric'],
                        startImagePath:
                            Theme.of(context).brightness == Brightness.dark
                                ? 'assets/images/info_perso_dark.svg'
                                : 'assets/images/info_perso.svg',
                        width: 24.h,
                        height: 24.h,
                        isSwitch: true,
                        switchValue: switchValue,
                        onChangedSwitch: (value) async {
                          print('Switch value: $value');

                          setState(() {
                            switchValue = value;
                          });

                          SharedPreferences prefs =
                              await SharedPreferences.getInstance();
                          prefs.setBool('switchValue', value);
                        },
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 70.h,
              ),
              TextButton.icon(
                // key: accountDeleteKey,
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text(_translationController.translations["pages"]
                            ["profile"]['confirm_deletion']),
                        content: Text(
                            _translationController.translations["pages"]
                                ["profile"]['account_deletion_body']),
                        actions: [
                          TextButton(
                            onPressed: () async {
                              await AccountDeletionApiService()
                                  .deleteAccountAndLogout(context);
                              // await updateSwitchValueToFalse();
                            },
                            child: Text(
                              _translationController.translations["pages"]
                                  ["create_profile"]['confirm'],
                              style: TextStyle(color: Colors.red),
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pop(context); // Close the dialog
                            },
                            child: Text(
                              _translationController.translations["pages"]
                                  ["create_profile"]['cancel'],
                              style: TextStyle(color: Colors.blue),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                },
                label: Text(
                  _translationController.translations["pages"]["profile"]
                      ['delete_account'],
                  style: TextStyle(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.redAccent
                        : Colors.red,
                  ),
                ),
                icon: Icon(
                  CupertinoIcons.delete,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.redAccent
                      : Colors.red,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
