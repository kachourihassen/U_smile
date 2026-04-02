import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:glassmorphism_ui/glassmorphism_ui.dart';

class TutorialDescription extends StatefulWidget {
  final String? text;
  final String? skip;
  final String? next;
  final String? secondText;
  final void Function()? onSkip;
  final void Function()? onNext;
  final bool? check;

  const TutorialDescription({
    Key? key,
    this.text,
    this.skip,
    this.next,
    this.onSkip,
    this.onNext,
    this.secondText,
    this.check,
  }) : super(key: key);

  @override
  State<TutorialDescription> createState() => _TutorialDescriptionState();
}

class _TutorialDescriptionState extends State<TutorialDescription> {
  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      blur: 5,
      color: Colors.white.withOpacity(0.1),
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Colors.white.withOpacity(0.2),
          Colors.white.withOpacity(0.3),
        ],
      ),
      border: Border.all(
        color: Colors.white.withOpacity(0.3),
        width: 1,
        style: BorderStyle.solid,
      ),
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 20.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.text ?? '',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15.sp,
                ),
                textAlign: TextAlign.start),
            Visibility(
              visible: widget.check ?? false,
              child: Text(widget.secondText ?? '',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15.sp,
                  ),
                  textAlign: TextAlign.start),
            ),
            SizedBox(
              height: 10.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                GestureDetector(
                  onTap: widget.onSkip,
                  child: Text(
                    widget.skip ?? '',
                    style: TextStyle(color: Colors.orange, fontSize: 15.sp),
                  ),
                ),
                SizedBox(
                  width: 20,
                ),
                GestureDetector(
                  onTap: widget.onNext,
                  child: Text(
                    widget.next ?? '',
                    style: TextStyle(color: Colors.blueAccent, fontSize: 15.sp),
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
