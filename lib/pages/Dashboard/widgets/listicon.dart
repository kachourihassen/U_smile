import 'package:flutter/material.dart';
import 'package:usmile/pages/get%20starter/onboarding_screen.dart';
import 'package:usmile/pages/parrinage/invite_user_app.dart';

class listicons extends StatefulWidget {
  const listicons({super.key});

  @override
  State<listicons> createState() => _listiconsState();
}

class _listiconsState extends State<listicons> {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
      shape: RoundedRectangleBorder(
          borderRadius:
              BorderRadius.circular(20).copyWith(topRight: Radius.circular(0))),
      padding: EdgeInsets.all(1),
      elevation: 10,
      color: Colors.grey.shade100,
      child: Container(
        alignment: Alignment.center,
        height: 40,
        width: 40,
        //margin: EdgeInsets.all(20),
        decoration: BoxDecoration(
            boxShadow: [BoxShadow(blurRadius: 4, color: Colors.black45)],
            color: Colors.white,
            shape: BoxShape.circle),
        child: Icon(
          Icons.more_vert,
          color: Colors.grey,
        ),
      ),
      onSelected: (value) {
        value == 'Onboarding'
            ? Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => OnboardingScreen()),
              )
            : Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => Invite_user_app()),
              );
      },
      itemBuilder: (context) {
        return [
          PopupMenuItem(
              value: 'Onboarding',
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.home,
                        size: 20,
                        color: Colors.black45,
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        'Onboarding',
                        style: TextStyle(
                            color: Colors.black54,
                            fontSize: 13,
                            fontWeight: FontWeight.w500),
                      ),
                    ],
                  ),
                  Divider()
                ],
              )),
          PopupMenuItem(
            value: 'Invite_user_app',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.chat,
                      size: 20,
                      color: Colors.black45,
                    ),
                    SizedBox(
                      width: 5,
                    ),
                    Text(
                      'Invite user',
                      style: TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                          fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ];
      },
    );
  }
}
