import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/app_user/app_user_controller.dart';
import 'package:usmile/internationalization/translation_controller.dart';
import 'package:usmile/widgets/filleuls_shimmer_loading.dart';

import '../../models/Appuser_model.dart';

class App_user extends StatefulWidget {
  const App_user({Key? key}) : super(key: key);

  @override
  State<App_user> createState() => _App_userState();
}

class _App_userState extends State<App_user> {
  final GetAppuserController _getAppuserController =
      Get.put(GetAppuserController());
  final TranslationController translationController =
      Get.put(TranslationController());
  TextEditingController search = TextEditingController();
  List<Datum>? _filteredappuser;
  @override
  void initState() {
    super.initState();
    _getAppuserController.resetPagination();
    _getAppuserController.fetchInitialAppuser();
    _filteredappuser = _getAppuserController.appusers;
  }

  void onSearchTextChanged(String text) {
    setState(() {
      if (text.isEmpty) {
        _filteredappuser = _getAppuserController.appusers;
      } else {
        _filteredappuser = _getAppuserController.appusers
            .where((appuser) =>
                appuser.account!.profile!.firstName!
                    .toLowerCase()
                    .contains(text.toLowerCase()) ||
                appuser.account!.profile!.lastName!
                    .toLowerCase()
                    .contains(text.toLowerCase()) ||
                appuser.createdAt!.toLowerCase().contains(text.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        _getAppuserController.fetchInitialAppuser();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 7.h),
          child: Column(
            children: [
              SizedBox(height: 15.h),
              TextField(
                controller: search,
                onChanged: onSearchTextChanged,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.transparent,
                  hintText: translationController.translations["pages"]
                      ["referral"]['search'],
                  prefixIcon: const Icon(Icons.search),
                  contentPadding: const EdgeInsets.all(10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(31.r),
                    borderSide: const BorderSide(
                      color: Color(0xff511DE3),
                      width: 2,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(31.r),
                    borderSide: const BorderSide(
                      color: Color(0xff511DE3),
                      width: 2,
                    ),
                  ),
                ),
              ),
              SizedBox(
                height: 30.h,
              ),
              Expanded(
                child: Obx(
                  () {
                    if (_getAppuserController.isLoading.value) {
                      return _buildLoadingShimmer();
                    } else if (_getAppuserController.appusers.isEmpty) {
                      return Center(
                          child: Lottie.asset('assets/images/emptybox.json'));
                    } else {
                      return Container(
                        decoration: BoxDecoration(
                          color: Theme.of(context).colorScheme.background,
                          borderRadius: BorderRadius.circular(35.r),
                          border: Border.all(
                            color: const Color(0xff511DE3),
                            width: 2,
                          ),
                        ),
                        child: ListView.builder(
                          padding: EdgeInsets.zero,
                          physics: BouncingScrollPhysics(),
                          itemCount: _filteredappuser?.length ?? 0,
                          itemBuilder: (context, index) {
                            final appuser = _filteredappuser![index];
                            //final appuser = _getAppuserController.appusers[index];
                            return Column(
                              children: [
                                SizedBox(
                                  height: 20.h,
                                ),
                                ListTile(
                                  leading: Container(
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: const Color(0xff758ED5),
                                        width: 2,
                                      ),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(2.0),
                                      child: Container(
                                        width: 50.r,
                                        height: 50.r,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: Color(0xff758ED5),
                                        ),
                                        child: Center(
                                          child: Text(
                                            appuser.account!.profile!
                                                .firstName![0],
                                            style: TextStyle(
                                              fontFamily: "Montserrat",
                                              color: Colors.white,
                                              fontSize: 20.sp,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  title: Row(
                                    children: [
                                      if (appuser.account!.isAppInstalled == 1)
                                        SvgPicture.asset(
                                          Theme.of(context).brightness ==
                                                  Brightness.dark
                                              ? "assets/images/phone_dark.svg"
                                              : "assets/images/phone_light.svg",
                                          height: 20.h,
                                          width: 2.w,
                                        ),
                                      if (appuser.account!.isAppInstalled == 1)
                                        SizedBox(width: 7.w),
                                      Text(
                                        " ${appuser.account!.profile!.firstName ?? "".substring(1)}  ",
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyLarge
                                            ?.copyWith(
                                              fontSize: 12.sp,
                                            ),
                                      ),
                                    ],
                                  ),
                                  subtitle: Padding(
                                    padding:
                                        EdgeInsets.only(top: 10.h, left: 0.w),
                                    child: Text(
                                      "   ${appuser.account!.profile!.lastName ?? "".substring(1)}",
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyLarge
                                          ?.copyWith(
                                            fontSize: 12.sp,
                                          ),
                                    ),
                                  ),
                                  trailing: Padding(
                                    padding: EdgeInsets.only(top: 15.h),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          translationController
                                                  .translations["pages"]
                                              ["exchange"]['date'],
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                fontSize: 11.sp,
                                              ),
                                        ),
                                        SizedBox(
                                          height: 5.h,
                                        ),
                                        Text(
                                          DateFormat('dd/MM/yyyy').format(
                                              DateTime.parse(
                                                  appuser.createdAt!)),
                                          style: Theme.of(context)
                                              .textTheme
                                              .displaySmall
                                              ?.copyWith(
                                                fontSize: 11.sp,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        ),
                      );
                    }
                  },
                ),
              ),
              SizedBox(
                height: 15.h,
              )
            ],
          ),
        ),
      ),
    );
  }
}

Widget _buildLoadingShimmer() {
  return SingleChildScrollView(
    child: Column(
      children: [
        Padding(
          padding: EdgeInsets.all(10.0),
          child: Column(
            children: [
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
              FilleulsShimmerLoading(),
              SizedBox(height: 10.h),
            ],
          ),
        ),
      ],
    ),
  );
}
