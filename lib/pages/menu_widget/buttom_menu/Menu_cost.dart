// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/bloc/bloc_dash/repo_dash.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/pages/Ranking_pages/tab_ranking.dart';
import 'package:usmile/pages/Dashboard/dashboard.dart';
import 'package:usmile/pages/faq_screen.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';
import 'package:usmile/pages/quiz/levels/levels.dart';

class MyMenu extends StatefulWidget {
  final String img1;
  final String img2;
  final String img3;
  final String img4;
  final String img5;

  const MyMenu({
    super.key,
    required this.img1,
    required this.img2,
    required this.img3,
    required this.img4,
    required this.img5,
  });

  @override
  State<MyMenu> createState() => _MyMenuState();
}

int lastSelectedIndex = 0;

class _MyMenuState extends State<MyMenu> {
  bool status = false;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return status
        ? GestureDetector(
            onTap: () {
              setState(() {
                status = !status;
              });
            },
            child: Align(
              alignment: Alignment.center,
              child: SvgPicture.asset("assets/images/menu_close_b.svg"),
            ),
          )
        : Align(
            alignment: Alignment.center,
            child: TweenAnimationBuilder(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 500),
              builder: (BuildContext context, double value, Widget? child) {
                return Opacity(
                  opacity: value,
                  child: child,
                );
              },
              child: Column(
                children: [
                  Container(
                    width: width * .74,
                    height: height * .087,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(40)),
                      color: Color(0xff707070).withOpacity(0.86),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        GestureDetector(
                          onTap: () => navigateToPage(Dashbord(), context, 0),
                          child: _buildMenuItem(widget.img1, height, width),
                        ),
                        GestureDetector(
                          onTap: () => navigateToPage(LevelsPage(), context, 1),
                          child: _buildMenuItem(widget.img2, height, width),
                        ),
                        GestureDetector(
                          onTap: () =>
                              navigateToPage(Parrinage_ios(), context, 2),
                          child: _buildMenuItem(widget.img3, height, width),
                        ),
                        GestureDetector(
                          onTap: () => navigateToPage(faq_screen(), context, 3),
                          child: _buildMenuItem(widget.img4, height, width),
                        ),
                        GestureDetector(
                          onTap: () =>
                              navigateToPage(tab_ranking_page(), context, 4),
                          child: _buildMenuItem(widget.img5, height, width),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        status = !status;
                      });
                    },
                    child: Padding(
                      padding: EdgeInsets.only(
                          bottom: height * .014, top: height * .014),
                      child: AnimatedContainer(
                        duration: Duration(
                            milliseconds: 300), // Duration of the animation
                        curve: Curves.easeInOut, // Animation curve
                        // Change the scale based on the status
                        transform: Matrix4.identity()
                          ..scale(status ? 1.1 : 1.0),
                        child: Opacity(
                          opacity: status
                              ? 1.0
                              : 0.7, // Change the opacity based on the status
                          child:
                              SvgPicture.asset("assets/images/menu_open_w.svg"),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
  }

  Widget _buildMenuItem(String imageName, double height, double width) {
    return imageName.endsWith("Select.svg")
        ? SvgPicture.asset("assets/images/$imageName")
        : Container(
            color: Colors.transparent,
            height: height * .12,
            width: width * .12,
            child: Padding(
              padding: EdgeInsets.all(15),
              child: Image.asset("assets/images/$imageName"),
            ),
          );
  }

  void navigateToPage(Widget page, BuildContext context, int newIndex) {
    bool slideFromRight = newIndex > lastSelectedIndex;

    setState(() {
      lastSelectedIndex = newIndex;
    });

    Navigator.of(context).push(
      PageRouteBuilder(
        pageBuilder: (context, animation, secondaryAnimation) =>
            MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => DashbordBloc(DashRepo())),
            BlocProvider(create: (context) => BalenceDashbordBloc(DashRepo())),
            BlocProvider(
              create: (context) => LeadfieulleBloc((DashRepo())),
            ),
            BlocProvider(create: (context) => UserBloc(UserService())),
          ],
          child: page,
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          var begin = slideFromRight ? Offset(1.0, 0.0) : Offset(-1.0, 0.0);
          var end = Offset.zero;
          var curve = Curves.easeInOut;

          var tween =
              Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
          var offsetAnimation = animation.drive(tween);

          return SlideTransition(position: offsetAnimation, child: child);
        },
        transitionDuration: Duration(milliseconds: 800),
      ),
    );
  }
}
