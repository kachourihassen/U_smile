import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class TransparentRoundedButton extends StatelessWidget {
  final String buttonText;
  final VoidCallback onPressed;
  final Color textColor;
  final Color borderColor;
  final double borderRadius;

  const TransparentRoundedButton({
    Key? key,
    required this.buttonText,
    required this.onPressed,
    this.textColor = Colors.black,
    this.borderColor = Colors.black,
    this.borderRadius = 10.0,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 33.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(17.r),
        border: Border.all(color: const Color(0xFFB278FF)),
        color: Colors.transparent,
      ),
      child: MaterialButton(
        //  splashColor: Colors.transparent, // Remove splash effect
        // highlightColor: Colors.transparent, // Remove highlight effect
        onPressed: onPressed,
        child: Text(
          buttonText,
          style: TextStyle(
            fontFamily: "Montserrat",
            color: Colors.white,
            fontSize: 14.sp,
          ),
        ),
      ),
    );
  }
}
