import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:usmile/pages/get%20starter/widgets/animatedprogressbar.dart';

class LevelWidget extends StatelessWidget {
  final String text;
  final String imgPath;
  final Color textColor;
  final double currentValue;
  final double targetValue;
  final Duration startDelay;
  LevelWidget({
    super.key,
    required this.text,
    required this.imgPath,
    required this.textColor,
    required this.currentValue,
    required this.targetValue,
    required this.startDelay,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 17.w),
      child: Column(
        children: [
          Material(
            color: Colors.transparent,
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10),
                gradient: LinearGradient(
                  begin: Theme.of(context).brightness == Brightness.dark
                      ? Alignment.topCenter
                      : Alignment.centerLeft,
                  end: Theme.of(context).brightness == Brightness.dark
                      ? Alignment.bottomCenter
                      : Alignment.centerRight,
                  colors: Theme.of(context).brightness == Brightness.dark
                      ? [Color(0xff302B79), Color(0xFF162034)]
                      : [Color(0xff9E7DFF), Color(0xff8055FA)],
                ),
              ),
              child: ListTile(
                leading: Image.asset(
                  imgPath,
                  height: 36.h,
                  width: 36.w,
                ),
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      text,
                      style: TextStyle(
                        fontFamily: "Montserrat",
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: textColor,
                      ),
                    ),
                    SizedBox(height: 5),
                    AnimatedProgressBar(
                      targetValue: targetValue,
                      startDelay: startDelay,
                      height: 10,
                      width: width,
                    )
                  ],
                ),
                trailing: Padding(
                  padding: EdgeInsets.only(bottom: 30),
                  child: Image.asset(
                    "assets/images/crown.png",
                    width: 24,
                    height: 17,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(
            height: 20.h,
          ),
        ],
      ),
    );
  }
}
