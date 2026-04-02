import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_ranking/ranking_bloc.dart';
import 'package:usmile/bloc/bloc_ranking/repo_ranking.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Ranking_pages/ranking_global.dart';
import 'package:usmile/pages/Ranking_pages/ranking_regional.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:usmile/theme/dark_mode.dart';
import 'package:usmile/theme/light_mode.dart';

class tab_ranking_page extends StatefulWidget {
  @override
  _tab_ranking_pageState createState() => _tab_ranking_pageState();
}

class _tab_ranking_pageState extends State<tab_ranking_page>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TranslationController _translationController = Get.find();
  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      setState(() {});
    });
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    //   debugPrint(
    //       "Background color in tab_ranking_page : ${Theme.of(context).colorScheme.background}");
    var height = MediaQuery.of(context).size.height;
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor:
            Theme.of(context).colorScheme.background.withOpacity(1),
        drawer: NavigationDrawerWidget(),
        body: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 67.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.only(bottom: 46, left: 46, right: 46),
                    child: Container(
                      decoration:
                          Theme.of(context).brightness == Brightness.light
                              ? tabbarContainerLight
                              : tabbarContainerDark,
                      child: TabBar(
                        controller: _tabController,
                        dividerHeight: 0,
                        indicator: Theme.of(context).tabBarTheme.indicator,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: Theme.of(context).tabBarTheme.labelColor,
                        unselectedLabelColor:
                            Theme.of(context).tabBarTheme.unselectedLabelColor,
                        tabs: [
                          Tab(
                            text: _translationController.translations["pages"]
                                ["ranking"]["global"],
                          ),
                          Tab(
                            text: _translationController.translations["pages"]
                                ["ranking"]["region"],
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Expanded(
                  //   child: TabBarView(
                  //     controller: _tabController,
                  //     children: [
                  //       // Contents of Tab 1
                  //       Center(child: Ranking_global()),

                  //       // Contents of Tab 2
                  //       Center(child: Ranking_regional()),
                  //     ],
                  //   ),
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        MultiBlocProvider(providers: [
                          BlocProvider(
                            create: (context) =>
                                RankingGlobalBloc(RankingApiService()),
                          ),
                        ], child: Ranking_global()),
                        MultiBlocProvider(
                          providers: [
                            BlocProvider(
                              create: (context) =>
                                  RankingRegionBloc(RankingApiService()),
                            ),
                          ],
                          child: Ranking_regional(),
                        ),
                      ],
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
                img2: 'quiz.png',
                img3: 'invit.png',
                img4: 'u_smile.png',
                img5: 'ranking_Select.svg',
              ),
            ),
          ],
        ),
      ),
    );
  }
}
