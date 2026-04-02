import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/pages/menu_widget/buttom_menu/Menu_cost.dart';

class NotificationsConstruc extends StatelessWidget {
  final TranslationController _translationController = Get.find();
  NotificationsConstruc({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: Stack(
        children: [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Lottie.asset('assets/images/construc.json'),
                Text(
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontSize: 30.sp,
                        ),
                    textAlign: TextAlign.center,
                    "${_translationController.translations["pages"]["dashboard"]["in_construction"]}")
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
            top: height * .8,
            ),
            child: const MyMenu(
              img1: 'home.png',
              img2: 'quiz_Select.svg',
              img3: 'invit.png',
              img4: 'u_smile.png',
              img5: 'ranking.png',
            ),
          ),
        ],
      ),
    );
  }
}
