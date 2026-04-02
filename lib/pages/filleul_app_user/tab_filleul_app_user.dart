// ignore_for_file: unused_field, unused_local_variable

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/filleul_app_user/app_user_screen.dart';
import 'package:usmile/pages/filleul_app_user/mes_filleuls_screen.dart';

import '../../bloc/bloc_user/repo_user.dart';
import '../../bloc/bloc_user/user_bloc.dart';

class tab_filleul_app_user extends StatefulWidget {
  @override
  _tab_filleul_app_userState createState() => _tab_filleul_app_userState();
}

class _tab_filleul_app_userState extends State<tab_filleul_app_user>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  final TranslationController translationController = Get.find();

  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);

    _tabController.addListener(() {
      setState(() {
        _selectedTabIndex = _tabController.index;
      });
    });
  }

  @override
  void dispose() {
    super.dispose();
    _tabController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;

    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          title: Text(
            translationController.translations["pages"]["dashboard"]
                ['sponsor_list'],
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
                MaterialPageRoute(
                  builder: (context) => MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => DashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => BalenceDashbordBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => LeadfieulleBloc((DashRepo())),
                      ),
                      BlocProvider(
                        create: (context) => UserBloc((UserService())),
                      ),
                    ],
                    child: Dashbord(),
                  ),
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
            ),
          ),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 10.h,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 06, left: 46, right: 46),
              child: Container(
                height: height * .063,
                decoration: BoxDecoration(
                  color: Color(0x40d3cafb),
                  borderRadius: BorderRadius.circular(25.0),
                  border: Border.all(
                    color: Color(0xB3d3caf),
                    width: 2.6,
                  ),
                ),
                child: TabBar(
                  controller: _tabController,
                  dividerHeight: 0,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(
                      25.0,
                    ),
                    color: Color(0xD90E0867),
                  ),
                  indicatorSize: TabBarIndicatorSize.tab,
                  labelColor: Colors.white,
                  unselectedLabelColor: Colors.black,
                  tabs: [
                    Tab(
                      text:
                          "${translationController.translations["pages"]["referral"]['my_leads']}",
                    ),
                    Tab(
                      text:
                          "${translationController.translations["pages"]["referral"]['my_app_users']}",
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  MultiBlocProvider(
                    providers: [
                      BlocProvider(
                        create: (context) => LeadfieulleBloc((DashRepo())),
                      ),
                    ],
                    child: const MesFilleuls(),
                  ),
                  App_user(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
