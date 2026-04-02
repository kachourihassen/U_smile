// import 'dart:developer';
// import 'package:animated_notch_bottom_bar/animated_notch_bottom_bar/animated_notch_bottom_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:usmile/pages/menu_widget/side_menu/button_widget.dart';
// import 'package:usmile/pages/menu_widget/side_menu/navigation_drawer_widget.dart';

// class Menu extends StatefulWidget {
//   const Menu({Key? key}) : super(key: key);

//   @override
//   State<Menu> createState() => _MenuState();
// }

// class _MenuState extends State<Menu> {
//   /// Controller to handle PageView and also handles initial page
//   final _pageController = PageController(initialPage: 0);

//   /// Controller to handle bottom nav bar and also handles initial page
//   final _controller = NotchBottomBarController(index: 0);

//   int maxCount = 5;

//   @override
//   void dispose() {
//     _pageController.dispose();
//     super.dispose();
//   }

//   late List<Widget> bottomBarPages;

//   /// widget list
//   void initState() {
//     super.initState();
//     bottomBarPages = [
//       Page1(onOpenDrawer: openDrawer),
//       Page3(),
//       Page4(),
//       Page5(),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       drawer: NavigationDrawerWidget(),
//       body: PageView(
//         controller: _pageController,
//         physics: const NeverScrollableScrollPhysics(),
//         children: bottomBarPages,
//       ),
//       extendBody: true,
//       bottomNavigationBar: (bottomBarPages.length <= maxCount)
//           ? AnimatedNotchBottomBar(
//             kIconSize: 12,
//             kBottomRadius: 30,
//               /// Provide NotchBottomBarController
//               notchBottomBarController: _controller,
//               color: Colors.white,
//               showLabel: false,
//               notchColor: Colors.black87,
    
//               /// restart app if you change removeMargins
//               removeMargins: false,
//               bottomBarWidth: 500,
//               durationInMilliSeconds: 300,
//               bottomBarItems: const [
//                 BottomBarItem(
//                   inActiveItem: Icon(
//                     Icons.home_filled,
//                     color: Colors.blueGrey,
//                   ),
//                   activeItem: Icon(
//                     Icons.home_filled,
//                     color: Colors.blueAccent,
//                   ),
//                   itemLabel: 'Page 1',
//                 ),
//                 BottomBarItem(
//                   inActiveItem: Icon(
//                     Icons.star,
//                     color: Colors.blueGrey,
//                   ),
//                   activeItem: Icon(
//                     Icons.star,
//                     color: Colors.blueAccent,
//                   ),
//                   itemLabel: 'Page 2',
//                 ),
    
//                 ///svg example
//                 BottomBarItem(
//                   inActiveItem: Icon(
//                     Icons.add,
//                     color: Colors.blueGrey,
//                   ),
//                   activeItem: Icon(
//                     Icons.add,
//                     color: Colors.white,
//                   ),
//                   itemLabel: 'Page 3',
//                 ),
//                 // BottomBarItem(
//                 //   inActiveItem: SvgPicture.asset(
//                 //     'assets/search_icon.svg',
//                 //     color: Colors.blueGrey,
//                 //   ),
//                 //   activeItem: SvgPicture.asset(
//                 //     'assets/search_icon.svg',
//                 //     color: Colors.white,
//                 //   ),
//                 //   itemLabel: 'Page 3',
//                 // ),
//                 BottomBarItem(
//                   inActiveItem: Icon(
//                     Icons.settings,
//                     color: Colors.blueGrey,
//                   ),
//                   activeItem: Icon(
//                     Icons.settings,
//                     color: Colors.pink,
//                   ),
//                   itemLabel: 'Page 4',
//                 ),
//                 BottomBarItem(
//                   inActiveItem: Icon(
//                     Icons.person,
//                     color: Colors.blueGrey,
//                   ),
//                   activeItem: Icon(
//                     Icons.person,
//                     color: Colors.yellow,
//                   ),
//                   itemLabel: 'Page 5',
//                 ),
//               ],
//               onTap: (index) {
//                 /// perform action on tab change and to update pages you can update pages without pages
//                 log('current selected index $index');
//                 _pageController.jumpToPage(index);
//               },
//             )
//           : null,
//     );
//   }

//   void openDrawer() {
//     setState(() {
//       Scaffold.of(context).openDrawer();
//     });
//   }
// }

// class Page1 extends StatelessWidget {
//   final VoidCallback onOpenDrawer;

//   const Page1({Key? key, required this.onOpenDrawer}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Builder(
//         builder: (context) => Container(
//           alignment: Alignment.center,
//           padding: EdgeInsets.symmetric(horizontal: 2),
//           child: ButtonWidget(
//             icon: Icons.open_in_new,
//             text: 'Open Drawer',
//             onClicked: () {
//               onOpenDrawer();
//             },
//           ),
//         ),
//       ),
//     );
//   }
// }

// class Page2 extends StatelessWidget {
//   const Page2({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.yellow,
//       child: Column(
//         children: [
//           Container(
//               color: Colors.green, child: const Center(child: Text('Page 2'))),
//         ],
//       ),
//     );
//   }
// }

// class Page3 extends StatelessWidget {
//   const Page3({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.yellow,
//       child: Column(
//         children: [
//           Container(
//               color: Colors.red, child: const Center(child: Text('Page 3'))),
//         ],
//       ),
//     );
//   }
// }

// class Page4 extends StatelessWidget {
//   const Page4({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.yellow,
//       child: Column(
//         children: [
//           Container(
//               color: Colors.blue, child: const Center(child: Text('Page 4'))),
//         ],
//       ),
//     );
//   }
// }

// class Page5 extends StatelessWidget {
//   const Page5({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       color: Colors.yellow,
//       child: Column(
//         children: [
//           Container(
//               color: Colors.lightGreenAccent,
//               child: const Center(child: Text('Page 5'))),
//         ],
//       ),
//     );
//   }
// }
