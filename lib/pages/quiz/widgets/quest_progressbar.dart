import 'package:flutter/material.dart';

class CustomProgressBart extends StatelessWidget {
  final double width;
  final double height;
  final double progress;

  final String questTitle;

  CustomProgressBart({
    required this.width,
    required this.height,
    required this.progress,
    required this.questTitle,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(height / 2),
        border: Border.all(
          color: Color(0xffE204C8),
          width: 1.0,
        ),
      ),
      child: Stack(
        children: [
          Container(
            width: width * progress,
            height: height,
            decoration: BoxDecoration(
              color: Color(0xFFC3D1FF),
              borderRadius: BorderRadius.circular(height / 2),
            ),
          ),
          Center(
            child: Text(
              questTitle.toUpperCase(),
              style: TextStyle(
                fontFamily: "KingGaming",
                color: Color(0Xff001C79),
                fontSize: height * 0.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
