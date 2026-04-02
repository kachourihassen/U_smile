import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

import '../../internationalization/translation_controller.dart';

class LanguageBottomSheet extends StatelessWidget {
  final TranslationController _translationController = Get.find();

  LanguageBottomSheet({
    Key? key,
    required this.onTapFr,
    required this.onTapNl,
    required this.onTapEn,
  }) : super(key: key);

  final void Function()? onTapFr;
  final void Function()? onTapNl;
  final void Function()? onTapEn;

  @override
  Widget build(BuildContext context) {
    // Function to handle tile tap and print the language code
    void handleTileTap(String languageCode) {
      print(languageCode);
    }

    // Get the screen height
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight *
          0.26, // Set the height to a fraction of the screen height
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(30.0.r),
          topRight: Radius.circular(30.0.r),
        ),
        color: Theme.of(context).colorScheme.background,
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              height: 5,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.grey,
                borderRadius: BorderRadius.circular(2.5),
              ),
            ),
            SizedBox(height: 10.h),
            Obx(() => ListTile(
                  leading: SvgPicture.asset(
                    "assets/images/france_flag.svg",
                    height: 20.h,
                    width: 20.h,
                  ),
                  title: Text(
                    _translationController.translations["pages"]["translations"]
                        ["french"],
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontSize: 14.sp),
                  ),
                  onTap: () {
                    handleTileTap('fr');
                    onTapFr?.call();
                    Navigator.pop(context);
                  },
                )),
            Obx(() => ListTile(
                  leading: SvgPicture.asset(
                    "assets/images/belgium_flag.svg",
                    height: 20.h,
                    width: 20.h,
                  ),
                  title: Text(
                    _translationController.translations["pages"]["translations"]
                        ["dutch"],
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontSize: 14.sp),
                  ),
                  onTap: () {
                    handleTileTap('nl');
                    onTapNl?.call();
                    Navigator.pop(context);
                  },
                )),
            Obx(() => ListTile(
                  leading: SvgPicture.asset(
                    "assets/images/united_states_flag.svg",
                    height: 20.h,
                    width: 20.h,
                  ),
                  title: Text(
                    _translationController.translations["pages"]["translations"]
                        ["english"],
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(fontSize: 14.sp),
                  ),
                  onTap: () {
                    handleTileTap('en');
                    onTapEn?.call();
                    Navigator.pop(context);
                  },
                )),
          ],
        ),
      ),
    );
  }
}
