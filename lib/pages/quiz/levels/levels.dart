import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/bloc_levels/repo_levels.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/user_language.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Profile/Create_profile/widgets/custom_progress_bar.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:usmile/pages/quiz/levels/level_surprise.dart';
import 'package:usmile/pages/quiz/quetes_widgets/quetes.dart';
import 'package:usmile/widgets/tokenmanager.dart';

class LevelsPage extends StatefulWidget {
  const LevelsPage({Key? key}) : super(key: key);

  @override
  State<LevelsPage> createState() => _LevelsPageState();
}

class _LevelsPageState extends State<LevelsPage>
    with SingleTickerProviderStateMixin {
  String namedata = "";
  String imagedata = "";
  late double score = 0.0;
  late double scores = 0.0;
  late int indexs = 0;
  late int indexpage = 0;
  late int currentLocal = 1;

  late TabController _tabController;
  final _selectedColor = const Color(0xff2536B5);
  final LevelsController levelsController = Get.put(LevelsController());
  final TranslationController _translationController = Get.find();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    loadUserData();
    currentLocal = 1;
    _loadCurrentLocal();
  }

  void _loadCurrentLocal() async {
    currentLocal = await loadCurrentLocal();
    setState(() {}); // Trigger a rebuild after getting the value
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  void loadUserData() async {
    await Get.put(LevelsController());
    await ActiveBalanceManager().loadActiveBalance();
    await NameuserManager().loadNameuser();
    namedata = NameuserManager().nameuser;
    await ImageManager().loadImage();
    imagedata = ImageManager().image;
  }

  @override
  Widget build(BuildContext context) {
    final _tabs = [
      Tab(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Obx(() => Text(
                _translationController.translations["pages"]["dashboard"]
                    ['quests'],
                style: TextStyle(
                  fontFamily: "Montserrat",
                  fontSize: 16.sp,
                ),
              )),
        ),
      ),
      Tab(
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            _translationController.translations["pages"]["dashboard"]
                ['opt_quests'],
            style: TextStyle(
              fontFamily: "Montserrat",
              fontSize: 16.sp,
            ),
          ),
        ),
      ),
    ];
    namedata = NameuserManager().nameuser;
    imagedata = ImageManager().image;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        drawer: NavigationDrawerWidget(),
        body: FutureBuilder(
          future: levelsController.fetchLevels(),
          builder: (BuildContext context, AsyncSnapshot snapshot) {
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
              return Center(child: Text('Error: ${snapshot.error}'));
            } else {
              indexs = levelsController.levels.length;
              double totalQuests = levelsController
                  .levels[0].levels![indexs - 1].quests!.length
                  .toDouble();

              scores = (levelsController.levels[0].levels![indexs - 1].quests!
                          .where((quest) => quest.userQuest?.finishedAt != null)
                          .length
                          .toDouble() /
                      totalQuests) *
                  100;

              return Stack(
                children: [
                  SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 17.w),
                              child: Container(
                                height: 103.h,
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(50.r),
                                  child: Image.network(
                                    imagedata,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                              child: Container(
                                padding: EdgeInsets.only(top: 60.h),
                                height: 193.h,
                                child: ListTile(
                                  title: Padding(
                                      padding: const EdgeInsets.only(bottom: 2),
                                      child: Text(
                                        namedata.isNotEmpty
                                            ? namedata[0].toUpperCase() +
                                                namedata.substring(1)
                                            : namedata,
                                        style: TextStyle(
                                          fontFamily: "Montserrat",
                                          fontSize: 27,
                                          color: Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? Colors.white
                                              : AppConst.text,
                                        ),
                                      )),
                                  subtitle: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Column(
                                        children: [
                                          Text(
                                            _translationController
                                                    .translations["pages"]
                                                ["dashboard"]['level'],
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              fontSize: 12.sp,
                                              fontWeight: FontWeight.bold,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff9F7CFF)
                                                  : Color(0xffE204C8),
                                            ),
                                          ),
                                          Text(
                                            "${levelsController.levels[0].currentUserLevel!.id}",
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                            ),
                                          ),
                                        ],
                                      ),
                                      Column(
                                        children: [
                                          Text(
                                            "U-COIN",
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12.sp,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Color(0xff9F7CFF)
                                                  : Color(0xffE204C8),
                                            ),
                                          ),
                                          Text(
                                            "${ActiveBalanceManager().activeBalance}",
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              fontWeight: FontWeight.bold,
                                              fontSize: 12,
                                              color: Theme.of(context)
                                                          .brightness ==
                                                      Brightness.dark
                                                  ? Colors.white
                                                  : AppConst.text,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  isThreeLine: true,
                                ),
                              ),
                            ),
                          ],
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17.w),
                          child: Text(
                            "${"${_translationController.translations["pages"]["dashboard"]['level']}  ${levelsController.levels[0].currentUserLevel!.id}"} ${"-> "}${"${_translationController.translations["pages"]["dashboard"]['level']} ${levelsController.levels[0].currentUserLevel!.id != null ? levelsController.levels[0].currentUserLevel!.id! + 1 : 'Unknown'}"}",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 14,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17.w),
                          child: CustomProgressBarLevel(
                            initialValue: 100,
                            currentValue: scores,
                            width: width,
                            height: 11,
                            backgroundColor: Colors.white,
                            progressColor: AppConst.text,
                            borderRadius: 15,
                            borderColor: Colors.white,
                          ),
                        ),
                        SizedBox(
                          height: 20.h,
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 17.w),
                          child: Container(
                            height: kToolbarHeight - 8.0,
                            decoration: BoxDecoration(
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Color(0xFF131C60)
                                  : Color(0xFFCAC3DF).withOpacity(0.16),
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
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(7.r),
                                      topRight: Radius.circular(7.r)),
                                  color: _selectedColor,
                                ),
                                labelColor: Colors.white,
                                unselectedLabelColor:
                                    Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : AppConst.text,
                                tabs: _tabs,
                              ),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height * .02,
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 32.w),
                          child: Text(
                            _translationController.translations["pages"]
                                    ["dashboard"]['levels_list'] ??
                                "Les niveaux",
                            style: TextStyle(
                              fontFamily: "Montserrat",
                              fontSize: 14.sp,
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).brightness ==
                                      Brightness.dark
                                  ? Colors.white
                                  : AppConst.text,
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height * .02,
                        ),
                        SizedBox(
                          height: height * 0.56,
                          child: FutureBuilder(
                            future: levelsController.fetchLevels(),
                            builder: ((context, snapshot) {
                              if (snapshot.connectionState ==
                                  ConnectionState.waiting) {
                                return Center(
                                  child: LoadingAnimationWidget.inkDrop(
                                    color: Theme.of(context).brightness ==
                                            Brightness.dark
                                        ? Colors.white
                                        : AppConst.text,
                                    size: 35,
                                  ),
                                );
                              } else if (snapshot.hasError) {
                                return Center(
                                    child: Lottie.asset(
                                        'assets/images/emptybox.json'));
                              } else {
                                return TabBarView(
                                  controller: _tabController,
                                  children: [
                                    Container(
                                      child: Obx(
                                        () => levelsController.levels.isEmpty
                                            ? Center(
                                                child: Lottie.asset(
                                                    'assets/images/emptybox.json'))
                                            : ListView.builder(
                                                padding: EdgeInsets.zero,
                                                shrinkWrap: true,
                                                itemCount: levelsController
                                                    .levels[0].levels!.length,
                                                itemBuilder:
                                                    (BuildContext context,
                                                        int index) {
                                                  double totalQuests =
                                                      levelsController
                                                          .levels[0]
                                                          .levels![index]
                                                          .quests!
                                                          .length
                                                          .toDouble();
                                                  indexpage = index;
                                                  score = (levelsController
                                                              .levels[0]
                                                              .levels![index]
                                                              .quests!
                                                              .where((quest) =>
                                                                  quest
                                                                      .userQuest
                                                                      ?.finishedAt !=
                                                                  null)
                                                              .length
                                                              .toDouble() /
                                                          totalQuests) *
                                                      100;
                                                  return GestureDetector(
                                                    onTap: () {
                                                      levelsController
                                                                  .levels[0]
                                                                  .currentUserLevel!
                                                                  .id! <
                                                              levelsController
                                                                  .levels[0]
                                                                  .levels![
                                                                      index]
                                                                  .id!
                                                          ? showDialog(
                                                              context: context,
                                                              builder:
                                                                  (BuildContext
                                                                      context) {
                                                                return FailureDialog(
                                                                  failureMessage:
                                                                      _translationController.translations["pages"]
                                                                              [
                                                                              "dashboard"]
                                                                          [
                                                                          'complete_previous_tasks'],
                                                                );
                                                              },
                                                            )
                                                          : Navigator
                                                              .pushReplacement(
                                                              context,
                                                              MaterialPageRoute(
                                                                  builder:
                                                                      (context) =>
                                                                          Quetes(
                                                                            index1:
                                                                                index,
                                                                          )),
                                                            );
                                                    },
                                                    child: Padding(
                                                      padding:
                                                          EdgeInsets.symmetric(
                                                              horizontal: 17.w),
                                                      child: Column(
                                                        children: [
                                                          levelsController
                                                                      .levels[0]
                                                                      .currentUserLevel!
                                                                      .id! <
                                                                  levelsController
                                                                      .levels[0]
                                                                      .levels![
                                                                          index]
                                                                      .id!
                                                              ? Align(
                                                                  alignment:
                                                                      Alignment
                                                                          .topRight,
                                                                  child:
                                                                      SvgPicture
                                                                          .asset(
                                                                    "assets/images/lockquest.svg",
                                                                    height:
                                                                        18.5,
                                                                    width: 18.5,
                                                                  ),
                                                                )
                                                              : SizedBox(
                                                                  height: 10.h,
                                                                ),
                                                          Opacity(
                                                            opacity: levelsController
                                                                        .levels[
                                                                            0]
                                                                        .currentUserLevel!
                                                                        .id! <
                                                                    levelsController
                                                                        .levels[
                                                                            0]
                                                                        .levels![
                                                                            index]
                                                                        .id!
                                                                ? 0.5
                                                                : 1.0,
                                                            child: Container(
                                                              decoration:
                                                                  BoxDecoration(
                                                                      borderRadius:
                                                                          BorderRadius.circular(10
                                                                              .r),
                                                                      gradient:
                                                                          LinearGradient(
                                                                        begin: Theme.of(context).brightness ==
                                                                                Brightness.dark
                                                                            ? Alignment.topCenter
                                                                            : Alignment.centerLeft,
                                                                        end: Theme.of(context).brightness ==
                                                                                Brightness.dark
                                                                            ? Alignment.bottomCenter
                                                                            : Alignment.centerRight,
                                                                        colors: Theme.of(context).brightness ==
                                                                                Brightness
                                                                                    .dark
                                                                            ? [
                                                                                Color(0xff302B79),
                                                                                Color(0xFF162034),
                                                                              ]
                                                                            : [
                                                                                Color(0xff9E7DFF),
                                                                                Color(0xff8055FA)
                                                                              ],
                                                                      )),
                                                              child: ListTile(
                                                                leading:
                                                                    Image.asset(
                                                                  "assets/images/level1.png",
                                                                ),
                                                                title: Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  children: [
                                                                    Obx(() =>
                                                                        Text(
                                                                          levelsController.levels[0].levels![index].translation?.data?.name?[currentLocal].value?.toString() ??
                                                                              levelsController.levels[0].levels![index].name.toString(),
                                                                          // " ${levelsController.levels[0].levels![index].name!.isNotEmpty ? levelsController.levels[0].levels![index].name![0].toUpperCase() + levelsController.levels[0].levels![index].name!.substring(1) : levelsController.levels[0].levels![index].name} ",
                                                                          style:
                                                                              TextStyle(
                                                                            fontFamily:
                                                                                "Montserrat",
                                                                            fontWeight:
                                                                                FontWeight.bold,
                                                                            fontSize:
                                                                                14.sp,
                                                                            color:
                                                                                Colors.white,
                                                                          ),
                                                                        )),
                                                                    SizedBox(
                                                                        height:
                                                                            5.h),
                                                                    CustomProgressBarLevel(
                                                                      initialValue:
                                                                          100, // Total value
                                                                      currentValue:
                                                                          score, // Current value
                                                                      width:
                                                                          width, // Width of the progress bar
                                                                      height: 10
                                                                          .h, // Height of the progress bar
                                                                      backgroundColor:
                                                                          Colors
                                                                              .white,
                                                                      progressColor:
                                                                          AppConst
                                                                              .text,
                                                                      borderRadius:
                                                                          15,
                                                                      borderColor:
                                                                          Colors
                                                                              .white,
                                                                    ),
                                                                  ],
                                                                ),
                                                                trailing:
                                                                    Padding(
                                                                  padding: EdgeInsets
                                                                      .only(
                                                                          bottom:
                                                                              30),
                                                                  child: Image
                                                                      .asset(
                                                                    "assets/images/crown.png",
                                                                    width: 24.w,
                                                                    height:
                                                                        17.h,
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          SizedBox(
                                                            height:
                                                                height * .02,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                                },
                                              ),
                                      ),
                                    ),
                                    ListView.separated(
                                      separatorBuilder: (context, indexquest) =>
                                          SizedBox(),
                                      physics: BouncingScrollPhysics(),
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      itemCount: levelsController
                                          .levels[0].levels!.length,
                                      itemBuilder: (BuildContext context,
                                          int indexquestlev) {
                                        return Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 17.w, vertical: 15.h),
                                          child: ListView.separated(
                                            separatorBuilder:
                                                (context, indexquest) =>
                                                    SizedBox(
                                              height: 10.h,
                                            ),
                                            physics: BouncingScrollPhysics(),
                                            padding: EdgeInsets.zero,
                                            shrinkWrap: true,
                                            itemCount: levelsController
                                                .levels[0]
                                                .levels![indexquestlev]
                                                .quests!
                                                .length,
                                            itemBuilder: (BuildContext context,
                                                int indexquest) {
                                              var questshort = levelsController
                                                  .levels[0]
                                                  .levels![indexquestlev]
                                                  .quests!;
                                              return levelsController
                                                          .levels[0]
                                                          .levels![
                                                              indexquestlev]
                                                          .id ==
                                                      0
                                                  ? level_surprise(
                                                      levelsController,
                                                      questshort,
                                                      indexpage)
                                                  : SizedBox();
                                            },
                                          ),
                                        );
                                      },
                                    ),
                                  ],
                                );
                              }
                            }),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: height * .8,
                    ),
                    child: const MyMenu(
                      img1: 'home.png',
                      img2: 'quiz_Select.svg',
                      img3: 'invit.png',
                      img4: 'u_smile.png',
                      img5: 'ranking.png',
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
