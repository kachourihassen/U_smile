import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/pages/login_reg_forgpass/login_pages/widgets/button_swipe_parrainage.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';
import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';
import 'package:usmile/pages/parrinage/parrinage_email_gsm.dart';
import 'package:usmile/pages/parrinage/parrinage_ios.dart';

class Parrinage extends StatefulWidget {
  const Parrinage({super.key});

  @override
  State<Parrinage> createState() => _ParrinageState();
}

class _ParrinageState extends State<Parrinage> {
  final PageController _pageController =
      PageController(initialPage: 0, viewportFraction: 1);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        physics: NeverScrollableScrollPhysics(),
        children: const [
          PageOne(),
          Parrinage_email_gsm(),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}

class PageOne extends StatelessWidget {
  const PageOne({Key? key}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      drawer: NavigationDrawerWidget(),
      body: Stack(
        children: [  
          SingleChildScrollView(
            child: Container(
              child: Stack(
                children: [
                  Image.asset(
                    Theme.of(context).brightness == Brightness.dark
                        ? "assets/images/parrinage_dark.png"
                        : "assets/images/parrinage.png",
                    fit: BoxFit.fill,
                    width: width,
                  ),
                  Positioned(
                      right: 0.w,
                      left: 0.w,
                      top: 100.h,
                      child: Lottie.asset("assets/images/animation_dash.json",
                          height: 500.h, width: 500.w)),
                  Positioned(
                      right: 225.w,
                      left: 0.w,
                      top: 280.h,
                      child: Image.asset(
                        "assets/images/u_c.png",
                        height: 55.h,
                        width: 55.w,
                      )),
                  Positioned(
                    right: 0.w,
                    left: 0.w,
                    top: 520.h,
                    child: Text(
                      "${translationController.translations["pages"]["referral"]["refer_friend"]} \n ${translationController.translations["pages"]["referral"]["win_coins"]}",
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 20.sp,
                          ),
                    ),
                  ),
                  Padding(
                    padding:
                        EdgeInsets.only(top: 600.h, left: 20.w, right: 20.w),
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: SizedBox(
                        width: 275.w,
                        child: ButtonSwipeParrainage(
                            title: translationController.translations["pages"]
                                ["exchange"]['next_step'],
                            action: () {
                              Navigator.of(context).pushReplacement(
                                MaterialPageRoute(
                                  builder: (context) => Parrinage_ios(),
                                ),
                              );
                              // if (Platform.isIOS) {
                              //   Navigator.of(context).push(
                              //     MaterialPageRoute(
                              //       builder: (context) => Parrinage_ios(),
                              //     ),
                              //   );
                              // } else {
                              //   Navigator.of(context).push(
                              //     MaterialPageRoute(
                              //       builder: (context) => Parrinage_email_gsm(),
                              //     ),
                              //   );
                              // }
                            }),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: height * .8,
            ),
            child: const MyMenu(
              img1: 'home.png',
              img2: 'quiz.png',
              img3: 'invit_Select.svg',
              img4: 'u_smile.png',
              img5: 'ranking.png',
            ),
          ),
        ],
      ),
    );
  }
}
