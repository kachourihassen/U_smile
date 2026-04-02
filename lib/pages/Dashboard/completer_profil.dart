import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:usmile/bloc/bloc_user/repo_user.dart';
import 'package:usmile/bloc/bloc_user/user_bloc.dart';
import 'package:usmile/pages/Profile/profile_menu.dart';

import '../../internationalization/translation_controller.dart';

class CompleterProfil extends StatelessWidget {
  const CompleterProfil({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final TranslationController _translationController = Get.find();

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                MultiBlocProvider(providers: [
              BlocProvider(
                create: (context) => UserBloc((UserService())),
              ),
            ], child: const ProfileMenu()),
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            width: 1,
            color: Theme.of(context).brightness == Brightness.dark
                ? const Color(0xFFE3E3E3).withOpacity(0.2)
                : const Color(0xff511DE3).withOpacity(0.12),
          ),
          color: Theme.of(context).brightness == Brightness.dark
              ? const Color(0xFF4E4E4E).withOpacity(0.2)
              : const Color(0xff511DE3).withOpacity(0.12),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 15.h),
          child: Row(
            children: [
              SvgPicture.asset("assets/images/profile_dark.svg"),
              SizedBox(width: 10.w),
              Text(
                _translationController.translations["pages"]["dashboard"]
                        ['complete_profil'] ??
                    "nécessite votre attention",
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 14.sp,
                    ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
