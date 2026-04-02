import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RoundedContainer extends StatelessWidget {
  const RoundedContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.circle, // Outer circle
        color: Theme.of(context).brightness == Brightness.dark
            ? const Color(0xFF4E4E4E).withOpacity(0.28)
            : const Color(0xFF511DE3).withOpacity(0.28),
      ),
      child: Center(
        child: Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
              shape: BoxShape.circle, // Inner circle
              color: Colors.transparent,
              border: Border.all(color: Colors.white)),
          // Add your content inside the inner circle container
          child: Center(
            child: Text(
              '+',
              style: TextStyle(color: Colors.white, fontSize: 12.sp),
            ),
          ),
        ),
      ),
    );
  }
}
