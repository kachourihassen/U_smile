import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_bloc.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_event.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_state.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/custom_dialog_failure.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/widgets/tokenmanager.dart';
//import 'package:usmile/widgets/appBar_widgets.dart';

class Ranking_regional extends StatefulWidget {
  const Ranking_regional({super.key});

  @override
  State<Ranking_regional> createState() => _Ranking_regionalState();
}

class _Ranking_regionalState extends State<Ranking_regional> {
  final TranslationController _translationController = Get.find();
  RankingRegionBloc? _rankingRegionBloc;
  String nomuser = "";
  String prenomuser = "";
  int? scoreuser;
  String imageuser = "";
  @override
  void initState() {
    super.initState();
    _rankingRegionBloc = BlocProvider.of<RankingRegionBloc>(context);
    _rankingRegionBloc!.add(DoRegionRankingEvent());
    doing();
  }

  @override
  void dispose() {
    super.dispose();
    _rankingRegionBloc!.close();
  }

  void doing() async {
    await IdManager().loadId();
    IdManager().id;
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Stack(
        children: [
          SingleChildScrollView(
            child: BlocBuilder<RankingRegionBloc, RankingState>(
              builder: (context, state) {
                if (state is LoadingRankingRegionState) {
                  return Center(
                    child: LoadingAnimationWidget.inkDrop(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white
                          : AppConst.text,
                      size: 35,
                    ),
                  );
                } else if (state is SuccessRankingRegionState) {
                  for (var i = 0; i < state.regionalrankingmodel!.length; i++) {
                    var myInt = int.parse(IdManager().id);

                    if (myInt == state.regionalrankingmodel![i].userId) {
                      // nomuser = state.regionalrankingmodel![i].lastName ?? "";
                      // prenomuser =
                      //     state.regionalrankingmodel![i].firstName ?? "";
                      nomuser = NameuserManager().nameuser;
                      // prenom = PrenomuserManager().nameuser;
                      scoreuser = state.regionalrankingmodel![i].total;
                      imageuser = state.regionalrankingmodel![i].image ?? "";
                    }
                  }
                  return Column(
                    children: [
                      Stack(
                        children: <Widget>[
                          Positioned.fill(
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        right: width * .13, top: height * .04),
                                    child: Iconimage(
                                        context,
                                        24,
                                        state.regionalrankingmodel!.length >= 3
                                            ? state.regionalrankingmodel![2]
                                                    .firstName ??
                                                ""
                                            : "",
                                        state.regionalrankingmodel!.length >= 3
                                            ? state.regionalrankingmodel![2]
                                                    .image ??
                                                ""
                                            : "",
                                        25.r),
                                  ),
                                  SizedBox(width: width * .02),
                                  Iconimage(
                                      context,
                                      30,
                                      state.regionalrankingmodel!.length >= 1
                                          ? state.regionalrankingmodel![0]
                                                  .firstName ??
                                              ""
                                          : "",
                                      state.regionalrankingmodel!.length >= 1
                                          ? state.regionalrankingmodel![0]
                                                  .image ??
                                              ""
                                          : "",
                                      40.r),
                                  SizedBox(width: width * .02),
                                  Padding(
                                    padding: EdgeInsets.only(
                                        left: width * .13, top: height * .04),
                                    child: Iconimage(
                                        context,
                                        24,
                                        state.regionalrankingmodel!.length >= 2
                                            ? state.regionalrankingmodel![1]
                                                    .firstName ??
                                                ""
                                            : "",
                                        state.regionalrankingmodel!.length >= 2
                                            ? state.regionalrankingmodel![1]
                                                    .image ??
                                                ""
                                            : "",
                                        25.r),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(top: 110.h),
                            child: Theme.of(context).brightness ==
                                    Brightness.dark
                                ? Image.asset("assets/images/ranking_dark.png")
                                : SvgPicture.asset(
                                    "assets/images/rank_light.svg"),
                          ),
                        ],
                      ),
                      Container(
                        width: width,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            topRight: Radius.circular(40.r),
                            topLeft: Radius.circular(40.r),
                          ),
                          color: Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFF040043)
                              : const Color(0xffDDD7F0),
                        ),
                        child: Column(
                          children: [
                            Container(
                              color: Colors.white,
                              height: height * .0067,
                              margin: EdgeInsets.only(
                                  left: width * .38,
                                  right: width * .38,
                                  top: height * .012),
                            ),
                            SizedBox(
                              height: height * .012,
                            ),
                            //////////////////////////////////////
                            SizedBox(
                              height: height * .45,
                              child: RefreshIndicator(
                                backgroundColor: AppConst.text,
                                color: AppConst.slidebtncenter,
                                onRefresh: () async {
                                  context
                                      .read<RankingRegionBloc>()
                                      .add(DoRegionRankingEvent());
                                },
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: width * .1,
                                          right: width * .023),
                                      child: Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 6, horizontal: 8),
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(38),
                                        ),
                                        child: Column(
                                          children: [
                                            ListTile(
                                              leading: SizedBox(
                                                height: height * .13,
                                                width: width * .17,
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          width: 2,
                                                          color:
                                                              AppConst.text)),
                                                  child: Padding(
                                                    padding:
                                                        const EdgeInsets.all(
                                                            1.0),
                                                    child: CircleAvatar(
                                                      radius: 29.r,
                                                      child: CachedNetworkImage(
                                                        imageUrl: imageuser,
                                                        placeholder:
                                                            (context, url) =>
                                                                Center(
                                                          child:
                                                              LoadingAnimationWidget
                                                                  .inkDrop(
                                                            color: Theme.of(context)
                                                                        .brightness ==
                                                                    Brightness
                                                                        .dark
                                                                ? Colors.white
                                                                : AppConst.text,
                                                            size: 35,
                                                          ),
                                                        ),
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Image.asset(
                                                                'assets/images/avatar_usmile.png'),
                                                        imageBuilder: (context,
                                                                imageProvider) =>
                                                            Container(
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            image:
                                                                DecorationImage(
                                                              image:
                                                                  imageProvider,
                                                              fit: BoxFit.cover,
                                                            ),
                                                          ),
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                                //  Container(
                                                //   padding:
                                                //       const EdgeInsets.all(2),
                                                //   decoration: BoxDecoration(
                                                //     color: Colors.white,
                                                //     shape: BoxShape.circle,
                                                //     border: Border.all(
                                                //       color: AppConst.text,
                                                //       width: 2,
                                                //     ),
                                                //   ),
                                                //   child: CircleAvatar(
                                                //     radius: 22,
                                                //     backgroundColor:
                                                //         Colors.transparent,
                                                //     child: Center(
                                                //       child: CachedNetworkImage(
                                                //         imageUrl: imageuser,
                                                //         placeholder: (context,
                                                //                 url) =>
                                                //             const CircularProgressIndicator(),
                                                //         errorWidget: (context,
                                                //                 url, error) =>
                                                //             Image.asset(
                                                //                 'assets/images/imageprofil.png'),
                                                //       ),
                                                //     ),
                                                //   ),
                                                // ),
                                              ),
                                              title: Text(
                                                _translationController
                                                        .translations["pages"][
                                                    "dashboard"]["player_name"],
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppConst.text),
                                              ),
                                              subtitle: Text(
                                                style: TextStyle(
                                                    fontSize: 12.sp,
                                                    color: AppConst.text),
                                                " $prenomuser  $nomuser"
                                                    .toUpperCase(),
                                              ),
                                              trailing: Column(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceEvenly,
                                                children: [
                                                  Text(
                                                    _translationController
                                                                .translations[
                                                            "pages"]
                                                        ["dashboard"]["score"],
                                                    style: TextStyle(
                                                        fontFamily:
                                                            "Montserrat",
                                                        fontSize: 14.sp,
                                                        color: AppConst.text),
                                                  ),
                                                  Text(
                                                    "${scoreuser ?? 0}",
                                                    style: TextStyle(
                                                      fontFamily: "Montserrat",
                                                      fontSize: 14.sp,
                                                      color: AppConst.text,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        itemCount:
                                            state.regionalrankingmodel!.length,
                                        itemBuilder:
                                            (BuildContext context, int index) {
                                          return Stack(
                                            children: [
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: 15.w,
                                                    top: height * .038),
                                                child: Text(
                                                  (index + 1)
                                                      .toString()
                                                      .padLeft(2, '0'),
                                                  style: Theme.of(context)
                                                      .textTheme
                                                      .bodySmall
                                                      ?.copyWith(
                                                        fontSize: 19.sp,
                                                      ),
                                                ),
                                              ),
                                              Padding(
                                                padding: EdgeInsets.only(
                                                    left: width * .1,
                                                    right: width * .023),
                                                child: Container(
                                                  margin: const EdgeInsets
                                                      .symmetric(
                                                      vertical: 6,
                                                      horizontal: 8),
                                                  decoration: BoxDecoration(
                                                    color: Theme.of(context)
                                                                .brightness ==
                                                            Brightness.dark
                                                        ? const Color(
                                                                0xFF7C2ABD)
                                                            .withOpacity(0.21)
                                                        : const Color(
                                                                0xFF7C2ABD)
                                                            .withOpacity(0.21),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            38),
                                                  ),
                                                  child: Column(
                                                    children: [
                                                      ListTile(
                                                        leading: SizedBox(
                                                          height: height * .13,
                                                          width: width * .17,
                                                          child: Container(
                                                            decoration: BoxDecoration(
                                                                shape: BoxShape
                                                                    .circle,
                                                                border: Border.all(
                                                                    width: 2,
                                                                    color: AppConst
                                                                        .text)),
                                                            child: Padding(
                                                              padding:
                                                                  const EdgeInsets
                                                                      .all(1.0),
                                                              child:
                                                                  CircleAvatar(
                                                                radius: 29.r,
                                                                child:
                                                                    CachedNetworkImage(
                                                                  imageUrl:
                                                                      imageuser,
                                                                  placeholder:
                                                                      (context,
                                                                              url) =>
                                                                          Center(
                                                                    child: LoadingAnimationWidget
                                                                        .inkDrop(
                                                                      color: Theme.of(context).brightness ==
                                                                              Brightness
                                                                                  .dark
                                                                          ? Colors
                                                                              .white
                                                                          : AppConst
                                                                              .text,
                                                                      size: 35,
                                                                    ),
                                                                  ),
                                                                  errorWidget: (context,
                                                                          url,
                                                                          error) =>
                                                                      Image.asset(
                                                                          'assets/images/avatar_usmile.png'),
                                                                  imageBuilder:
                                                                      (context,
                                                                              imageProvider) =>
                                                                          Container(
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      image:
                                                                          DecorationImage(
                                                                        image:
                                                                            imageProvider,
                                                                        fit: BoxFit
                                                                            .cover,
                                                                      ),
                                                                    ),
                                                                  ),
                                                                ),
                                                              ),
                                                            ),
                                                          ),
                                                          // Container(
                                                          //   padding:
                                                          //       const EdgeInsets
                                                          //           .all(2),
                                                          //   decoration:
                                                          //       BoxDecoration(
                                                          //     color:
                                                          //         Colors.white,
                                                          //     shape: BoxShape
                                                          //         .circle,
                                                          //     border:
                                                          //         Border.all(
                                                          //       color: AppConst
                                                          //           .text,
                                                          //       width: 2,
                                                          //     ),
                                                          //   ),
                                                          //   child: CircleAvatar(
                                                          //     radius: 22,
                                                          //     backgroundColor:
                                                          //         Colors
                                                          //             .transparent,
                                                          //     child: Center(
                                                          //       child:
                                                          //           CachedNetworkImage(
                                                          //         imageUrl: state
                                                          //                 .regionalrankingmodel![
                                                          //                     index]
                                                          //                 .image ??
                                                          //             "",
                                                          //         placeholder: (context,
                                                          //                 url) =>
                                                          //             const CircularProgressIndicator(),
                                                          //         errorWidget: (context,
                                                          //                 url,
                                                          //                 error) =>
                                                          //             Image.asset(
                                                          //                 'assets/images/imageprofil.png'),
                                                          //       ),
                                                          //     ),
                                                          //   ),
                                                          // ),
                                                        ),
                                                        title: Text(
                                                          _translationController
                                                                          .translations[
                                                                      "pages"]
                                                                  ["dashboard"]
                                                              ["player_name"],
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        12.sp,
                                                                  ),
                                                        ),
                                                        subtitle: Text(
                                                          style:
                                                              Theme.of(context)
                                                                  .textTheme
                                                                  .bodyLarge
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        12.sp,
                                                                  ),
                                                          " ${state.regionalrankingmodel![index].firstName ?? ""}  ${state.regionalrankingmodel![index].lastName ?? ""}",
                                                        ),
                                                        trailing: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .spaceEvenly,
                                                          children: [
                                                            Text(
                                                              'Scrore',
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .titleSmall
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        14.sp,
                                                                  ),
                                                            ),
                                                            Text(
                                                              "  ${state.regionalrankingmodel![index].total ?? ""}  ",
                                                              style: Theme.of(
                                                                      context)
                                                                  .textTheme
                                                                  .titleSmall
                                                                  ?.copyWith(
                                                                    fontSize:
                                                                        14.sp,
                                                                  ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ],
                                          );
                                        },
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  );
                } else if (state is ErrorRankingRegionState) {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return FailureDialog(
                        failureMessage: state.errorMessage.toString(),
                      );
                    },
                  );
                }
                return Container();
              },
            ),
          ),
          // Padding(
          //   padding: EdgeInsets.only(
          //     top: height * .595,
          //   ),
          //   child: const MyMenu(
          //     img1: 'home.png',
          //     img2: 'quiz.png',
          //     img3: 'invit.png',
          //     img4: 'u_smile.png',
          //     img5: 'ranking_Select.svg',
          //   ),
          // ),
        ],
      ),
    );
  }
}

Widget Iconimage(BuildContext context, double size, String name,
    String imageuser, double radius) {
  var height = MediaQuery.of(context).size.height;
  return Column(
    children: [
      Container(
        decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(width: 2, color: AppConst.text)),
        child: Padding(
          padding: const EdgeInsets.all(1.0),
          child: CircleAvatar(
            radius: radius,
            child: CachedNetworkImage(
              fit: BoxFit.cover,
              imageUrl: imageuser,
              placeholder: (context, url) => Center(
                child: LoadingAnimationWidget.inkDrop(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : AppConst.text,
                  size: 35,
                ),
              ),
              errorWidget: (context, url, error) =>
                  Image.asset('assets/images/avatar_usmile.png'),
              imageBuilder: (context, imageProvider) => Container(
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: imageProvider,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      SizedBox(
        height: 5.h,
      ),
      Text(
        name,
        style: TextStyle(
            fontSize: height * .016,
            fontWeight: FontWeight.w600,
            color: Theme.of(context).colorScheme.tertiary),
      )
    ],
  );
}
