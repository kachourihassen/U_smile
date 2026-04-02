import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/core/widgets/gradient_paint.dart';

class TransactionHistory extends StatelessWidget {
  final String partnerPic;
  final String partnerName;
  final String transactionAmount;
  final String transactionNature;
  final String transactionDate;
  final String transactionType;

  const TransactionHistory({
    Key? key,
    required this.partnerPic,
    required this.partnerName,
    required this.transactionAmount,
    required this.transactionNature,
    required this.transactionDate,
    required this.transactionType,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final String amountPrefix =
        transactionType == 'debit' || transactionType == 'TransactionType.DEBIT'
            ? '-'
            : '+';
    return Container(
      width: 335.w,
      decoration: BoxDecoration(
        color: AppConst.slidebtnleft.withOpacity(0.12),
        borderRadius: BorderRadius.all(Radius.circular(31.r)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(17),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    SizedBox(
                      height: 45.h,
                      width: 45.h,
                      child: CustomPaint(
                        painter: GradientBorderPainter(
                          gradient: LinearGradient(
                            colors: [
                              AppConst.gradientbottom.withOpacity(0.3),
                              AppConst.btn_parra.withOpacity(0.3),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.topRight,
                          ),
                          strokeWidth: 1,
                          radius: 10,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(5.r),
                            child: Image.network(
                              partnerPic,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: 10.w),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          partnerName,
                          style: TextStyle(
                            fontSize: 14.sp,
                            color: AppConst.text,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 5.h),
                        Text(
                          transactionNature,
                          style: TextStyle(
                            color: AppConst.text,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w100,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '$amountPrefix $transactionAmount.00',
                      style: TextStyle(
                        fontSize: 14.sp,
                        color: transactionType == 'debit' ||
                                transactionType == 'TransactionType.DEBIT'
                            ? Colors.red
                            : Colors.green,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 5.h),
                    Text(
                      transactionDate,
                      style: GoogleFonts.montserrat(
                        fontSize: 10.sp,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFFFF9D00),
                      ),
                    ),
                  ],
                ),
              ],
            ),
            //add
          ],
        ),
      ),
    );
  }
}
