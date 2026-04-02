import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:usmile/core/colors/app_const.dart';

class ClickableListTile extends StatelessWidget {
  final String title;
  final String startImagePath; // Path to the first SVG image
  final VoidCallback onTap;
  final double width;
  final double height;
  final bool isSwitch; // New property for switch
  final bool switchValue; // Value for the switch
  final ValueChanged<bool>? onChangedSwitch; // Callback for switch change

  const ClickableListTile({
    Key? key,
    required this.title,
    required this.startImagePath,
    required this.onTap,
    required this.width,
    required this.height,
    this.isSwitch = false,
    this.switchValue = false,
    this.onChangedSwitch,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ListTile(
        leading: SvgPicture.asset(
          startImagePath,
        ),
        title: Text(
          title,
          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                fontSize: 12.sp,
              ),
        ),
        trailing: isSwitch
            ? SizedBox(
                width: 30.w,
                height: 20.h,
                child: Transform.scale(
                  scale: 0.7,
                  child: CupertinoSwitch(
                    activeColor: Theme.of(context).brightness == Brightness.dark
                        ? Colors.orange
                        : AppConst.text,
                    value: switchValue,
                    onChanged: onChangedSwitch,
                  ),
                ),
              )
            : Icon(
                CupertinoIcons.forward,
                size: 15,
                color: Theme.of(context).brightness == Brightness.dark
                    ? Colors.white
                    : AppConst.text, // Adjust color as needed
              ),
      ),
    );
  }
}
