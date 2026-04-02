import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/bloc_auth_email_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginEmail/repo_auth_email.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/bloc_auth_gsm_bloc.dart';
import 'package:usmile/bloc/bloc_auth/loginGsm/repo_auth_gsm.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_page_gsm.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/login_page_mail.dart';

class login_Page extends StatefulWidget {
  @override
  _login_PageState createState() => _login_PageState();
}

class _login_PageState extends State<login_Page>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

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
    //   debugPrint(
    //       "Background color in login_Page : ${Theme.of(context).colorScheme.background}");
    var height = MediaQuery.of(context).size.height;
    //var width = MediaQuery.of(context).size.width;
    final List<String> textContentPage1 = [
      "Se connecter",
      "En utilisant l’adresse E-mail",
    ];

    final List<String> textContentPage2 = [
      "Se connecter",
      "En utilisant le GSM",
    ];
    return new WillPopScope(
      onWillPop: () async => false,
      child: Scaffold(
        backgroundColor:
            Theme.of(context).colorScheme.background.withOpacity(1),
        appBar: AppBar(
          elevation: 0,
          backgroundColor:
              Theme.of(context).colorScheme.background.withOpacity(1),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _selectedTabIndex == 0
                  ? textContentPage1[0]
                  : textContentPage2[0],
              style: TextStyle(
                  fontSize: height * .03, fontWeight: FontWeight.w900),
            ),
            SizedBox(
              height: height * .02,
            ),
            Text(
              _selectedTabIndex == 0
                  ? textContentPage1[1]
                  : textContentPage2[1],
              style: TextStyle(
                  fontSize: height * .018, fontWeight: FontWeight.w900),
            ),
            SizedBox(
              height: height * .02,
            ),
            Padding(
              padding: const EdgeInsets.only(bottom: 46, left: 46, right: 46),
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
                  tabs: const [
                    Tab(
                      text: 'Par Mail',
                    ),
                    Tab(
                      text: 'Par GSM',
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  MultiBlocProvider(providers: [
                    BlocProvider(create: (context) => BlocAuthBloc(AuthRepo()))
                  ], child: LoginMailPage()),
                  MultiBlocProvider(
                    providers: [
                      BlocProvider(
                          create: (context) => BlocAuthgsmBloc(AuthRepoGsm()))
                    ],
                    child: LoginGsmPage(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
