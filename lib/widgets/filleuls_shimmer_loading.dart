import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:usmile/core/colors/app_const.dart';

class FilleulsLoadingShimmer extends StatelessWidget {
  const FilleulsLoadingShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100.0,
      height: 50.0,
      decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.background,
          borderRadius: BorderRadius.all(Radius.circular(31.r)),
          border: Border.all(
            width: 2,
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFF4E4E4E).withOpacity(0.28)
                : AppConst.slidebtnleft.withOpacity(0.2),
          )),
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Row(
          children: [
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                height: 50.h,
                width: 50.w,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Theme.of(context).brightness == Brightness.light
                      ? Theme.of(context).colorScheme.background
                      : Colors.grey[700]!,
                ),
              ),
            ),
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                width: 35.0,
                height: 15.0,
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.light
                      ? Theme.of(context).colorScheme.background
                      : Colors.grey[700]!,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}

class TransactionShimmerLoading extends StatelessWidget {
  const TransactionShimmerLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFFE3E3E3).withOpacity(0.2)
                : const Color(0xff511DE3).withOpacity(0.12),
          ),
          color: Theme.of(context).colorScheme.background,
          borderRadius: BorderRadius.circular(31.r),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
          child: Column(
            children: [
              ListTile(
                leading: Shimmer.fromColors(
                  baseColor: Theme.of(context).brightness == Brightness.light
                      ? Theme.of(context).colorScheme.background
                      : Colors.grey[700]!,
                  highlightColor:
                      Theme.of(context).brightness == Brightness.light
                          ? Colors.grey[350]!
                          : Colors.grey[600]!,
                  child: Container(
                    height: 50.h,
                    width: 50.w,
                    decoration: BoxDecoration(
                      color: Theme.of(context).brightness == Brightness.light
                          ? Theme.of(context).colorScheme.background
                          : Colors.grey[700]!,
                      borderRadius: BorderRadius.circular(12.r),
                      border: Border.all(
                        width: 2,
                        color: Theme.of(context).brightness == Brightness.light
                            ? Theme.of(context).colorScheme.background
                            : Colors.grey[700]!,
                      ),
                    ),
                  ),
                ),
                title: Shimmer.fromColors(
                  baseColor: Theme.of(context).brightness == Brightness.light
                      ? Theme.of(context).colorScheme.background
                      : Colors.grey[700]!,
                  highlightColor:
                      Theme.of(context).brightness == Brightness.light
                          ? Colors.grey[350]!
                          : Colors.grey[600]!,
                  child: Container(
                    height: 15.h,
                    width: 60.w,
                    color: Colors.grey[700]!,
                  ),
                ),
                subtitle: Shimmer.fromColors(
                  baseColor: Theme.of(context).brightness == Brightness.light
                      ? Theme.of(context).colorScheme.background
                      : Colors.grey[700]!,
                  highlightColor:
                      Theme.of(context).brightness == Brightness.light
                          ? Colors.grey[350]!
                          : Colors.grey[600]!,
                  child: Container(
                    height: 15.h,
                    width: 60.w,
                    color: Colors.grey[700]!,
                  ),
                ),
                trailing: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Shimmer.fromColors(
                      baseColor:
                          Theme.of(context).brightness == Brightness.light
                              ? Theme.of(context).colorScheme.background
                              : Colors.grey[700]!,
                      highlightColor:
                          Theme.of(context).brightness == Brightness.light
                              ? Colors.grey[350]!
                              : Colors.grey[600]!,
                      child: Container(
                        height: 15.h,
                        width: 60.w,
                        color: Colors.grey[700]!,
                      ),
                    ),
                    Shimmer.fromColors(
                      baseColor:
                          Theme.of(context).brightness == Brightness.light
                              ? Theme.of(context).colorScheme.background
                              : Colors.grey[700]!,
                      highlightColor:
                          Theme.of(context).brightness == Brightness.light
                              ? Colors.grey[350]!
                              : Colors.grey[600]!,
                      child: Container(
                        height: 15.h,
                        width: 60.w,
                        color: Colors.grey[700]!,
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class FilleulsShimmerLoading extends StatelessWidget {
  const FilleulsShimmerLoading({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Shimmer.fromColors(
          baseColor: Theme.of(context).brightness == Brightness.light
              ? Theme.of(context).colorScheme.background
              : Colors.grey[700]!,
          highlightColor: Theme.of(context).brightness == Brightness.light
              ? Colors.grey[350]!
              : Colors.grey[600]!,
          child: Container(
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
            width: 50.r,
            height: 50.r,
          ),
        ),
        SizedBox(
          width: 10.w,
        ),
        Column(
          children: [
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                height: 10.h,
                width: 60.w,
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: 5.h,
            ),
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                height: 10.h,
                width: 60.w,
                color: Colors.white,
              ),
            )
          ],
        ),
        const Spacer(),
        Column(
          children: [
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                height: 10.h,
                width: 60.w,
                color: Colors.white,
              ),
            ),
            SizedBox(
              height: 5.h,
            ),
            Shimmer.fromColors(
              baseColor: Theme.of(context).brightness == Brightness.light
                  ? Theme.of(context).colorScheme.background
                  : Colors.grey[700]!,
              highlightColor: Theme.of(context).brightness == Brightness.light
                  ? Colors.grey[350]!
                  : Colors.grey[600]!,
              child: Container(
                height: 10.h,
                width: 60.w,
                color: Colors.white,
              ),
            )
          ],
        )
      ],
    );
  }
}
