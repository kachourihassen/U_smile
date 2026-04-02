import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:usmile/core/colors/app_const.dart';

class RoundedCornerDialog extends StatefulWidget {
  // Constructor to initialize dialog content
  const RoundedCornerDialog({Key? key}) : super(key: key);

  @override
  _RoundedCornerDialogState createState() => _RoundedCornerDialogState();
}

class _RoundedCornerDialogState extends State<RoundedCornerDialog> {
  bool validatedSelected = false;
  bool nonValidatedSelected = false;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: const Color(0xffDFE1F5),
      // Apply rounded corners to the dialog
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22.r),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "Filtres",
                style: TextStyle(color: AppConst.text, fontSize: 14.sp),
              ),
              Container(
                height: 40.h,
                width: 40.w,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.white,
                ),
                child: IconButton(
                  icon: const Icon(
                    Icons.close,
                    size: 20,
                  ),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
              ),
            ],
          ),
          // Divider under the row
          const Divider(
            color: AppConst.text,
            thickness: 1,
          ),
          // Column for TextButtons with left alignment
          Align(
            alignment: Alignment.topLeft,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      validatedSelected = !validatedSelected;
                      nonValidatedSelected = false;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Validé",
                        style: TextStyle(
                          color: AppConst.text,
                          fontSize: 13.sp,
                        ),
                      ),
                      if (validatedSelected)
                        const Icon(Icons.check, color: AppConst.green),
                    ],
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      nonValidatedSelected = !nonValidatedSelected;
                      validatedSelected = false;
                    });
                  },
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Non validé",
                        style: TextStyle(
                          color: AppConst.text,
                          fontSize: 13.sp,
                        ),
                      ),
                      if (nonValidatedSelected)
                        const Icon(Icons.check, color: AppConst.green),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
