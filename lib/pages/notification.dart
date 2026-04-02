import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
import 'package:lottie/lottie.dart';
import 'package:usmile/bloc/notifications/get_notifications_controller.dart';
import 'package:usmile/bloc/notifications/get_notifications_repo.dart';
import 'package:usmile/core/colors/app_const.dart';
import 'package:usmile/internationalization/translation_controller.dart';

class NotificationWidget extends StatefulWidget {
  const NotificationWidget({Key? key}) : super(key: key);

  @override
  State<NotificationWidget> createState() => _NotificationWidgetState();
}

class _NotificationWidgetState extends State<NotificationWidget> {
  final TranslationController _translationController = Get.find();
  final GetNotificationsController _getNotificationsController =
      Get.put(GetNotificationsController());
  MarkOneNotificationAsReadApiService markOneNotificationAsReadApiService =
      MarkOneNotificationAsReadApiService();

  @override
  void initState() {
    super.initState();

    _getNotificationsController.resetPagination();
    _getNotificationsController.fetchInitialNotifications();
  }

  @override
  Widget build(BuildContext context) {
    _getNotificationsController.fetchNotificationsCount();
    return RefreshIndicator(
      onRefresh: () async {
        _getNotificationsController.fetchNotificationsCount();
        _getNotificationsController.fetchInitialNotifications();
      },
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          // App bar with title and back button
          title: Obx(() => Text(
                _translationController.translations["pages"]["dashboard"]
                    ["notifications"],
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontSize: 16.sp,
                    ),
              )),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Theme.of(context).colorScheme.background,
          leading: GestureDetector(
            onTap: () {
              Navigator.of(context).pop();
            },
            child: Padding(
              padding: EdgeInsets.only(left: 7.w),
              child: SvgPicture.asset(
                Theme.of(context).brightness == Brightness.dark
                    ? "assets/images/backbtn_dark.svg" // SVG path for dark mode
                    : "assets/images/backbtn.svg", // SVG path for non-dark mode
              ),
            ),
          ),
        ),
        body: Column(
          children: [
            SizedBox(
              height: 15.h,
            ),
            Obx(() => Padding(
                  padding: EdgeInsets.only(left: 10.w),
                  child: Align(
                    alignment: Alignment.topLeft,
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                            text:
                                "${_translationController.translations["pages"]["dashboard"]["you_have"]} ",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          ),
                          TextSpan(
                            text:
                                "${_translationController.translations["pages"]["dashboard"]["unseen_count"].contains("{{value}}") ? _translationController.translations["pages"]["dashboard"]["unseen_count"].replaceAll("{{value}}", "${_getNotificationsController.notifCount.value.unseenCount}") : "0"} ",
                            style:
                                Theme.of(context).textTheme.bodySmall?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          ),
                          TextSpan(
                            text:
                                "${_translationController.translations["pages"]["dashboard"]["not_seen"]} ",
                            style:
                                Theme.of(context).textTheme.bodyLarge?.copyWith(
                                      fontSize: 14.sp,
                                    ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )),
            Align(
                alignment: Alignment.topRight,
                child: TextButton(
                    onPressed: () async {
                      // Call API to mark notification as read
                      await _getNotificationsController
                          .markAllNotificationAsReadApiService
                          .markAllNotificationAsRead(
                        _getNotificationsController.notifications,
                      );
                      await _getNotificationsController
                          .fetchNotificationsCount();

                      setState(() {});
                    },
                    child: Text(
                      _translationController.translations["pages"]["dashboard"]
                          ["read_all"],
                      style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            fontSize: 10.sp,
                          ),
                    ))),
            Expanded(
              child: Obx(
                () {
                  if (_getNotificationsController.isLoading.value) {
                    return Center(
                      child: LoadingAnimationWidget.inkDrop(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white
                            : AppConst.text,
                        size: 35,
                      ),
                    );
                  } else if (_getNotificationsController
                      .notifications.isEmpty) {
                    return Center(
                        child: Lottie.asset('assets/images/emptybox.json'));
                  } else {
                    return ListView.separated(
                      padding: EdgeInsets.zero,
                      separatorBuilder: (context, index) => SizedBox(
                        height: 10.h,
                      ),
                      physics: const BouncingScrollPhysics(),
                      itemCount:
                          _getNotificationsController.notifications.length + 1,
                      itemBuilder: (context, index) {
                        if (index <
                            _getNotificationsController.notifications.length) {
                          final notification =
                              _getNotificationsController.notifications[index];
                          final createdAt =
                              DateTime.parse(notification.createdAt.toString());
                          final formattedDate =
                              DateFormat('dd-MM-yyyy').format(createdAt);

                          // Check if the current transaction has the same date as the previous one
                          final isSameDateAsPrevious = index > 0 &&
                              formattedDate ==
                                  DateFormat('dd-MM-yyyy').format(
                                    DateTime.parse(
                                      _getNotificationsController
                                          .notifications[index - 1].createdAt
                                          .toString(),
                                    ),
                                  );

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              // Display the date if it's different from the previous transaction
                              if (!isSameDateAsPrevious)
                                Column(
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(left: 10.w),
                                      child: Align(
                                        alignment: Alignment.topLeft,
                                        child: Text(
                                          "${_translationController.translations["pages"]["exchange"]["date"]} : $formattedDate",
                                          style: Theme.of(context)
                                              .textTheme
                                              .bodyLarge
                                              ?.copyWith(
                                                fontSize: 14.sp,
                                              ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              Slidable(
                                startActionPane: ActionPane(
                                  motion: ScrollMotion(),
                                  children: [
                                    SlidableAction(
                                      flex: 2,
                                      onPressed: (context) async {
                                        // Call API to mark notification as read
                                        await _getNotificationsController
                                            .markOneNotificationAsReadApiService
                                            .markNotificationAsRead(
                                          notification.id!.toInt(),
                                          _getNotificationsController
                                              .notifications,
                                        );
                                        // Trigger a re-build to reflect changes in the UI
                                        setState(() {});

                                        print(
                                            'Notification marked as read successfully.${notification.id}');
                                      },
                                      padding: EdgeInsets.all(15),
                                      borderRadius: BorderRadius.circular(15.r),
                                      backgroundColor: Color(0xFF7BC043),
                                      foregroundColor: Colors.white,
                                      icon: Icons.archive,
                                      label: _translationController
                                              .translations["pages"]
                                          ["dashboard"]["read"],
                                    ),
                                  ],
                                ),
                                enabled: notification.seen ==
                                    0, // Disable if seen is 1
                                key: const ValueKey(0),
                                endActionPane: ActionPane(
                                  motion: ScrollMotion(),
                                  children: [
                                    SlidableAction(
                                      flex: 2,
                                      onPressed: (context) async {
                                        // Call API to mark notification as read
                                        await _getNotificationsController
                                            .markOneNotificationAsReadApiService
                                            .markNotificationAsRead(
                                          notification.id!.toInt(),
                                          _getNotificationsController
                                              .notifications,
                                        );
                                        // Trigger a re-build to reflect changes in the UI
                                        setState(() {});

                                        print(
                                            'Notification marked as read successfully.${notification.id}');
                                      },
                                      padding: EdgeInsets.all(15),
                                      borderRadius: BorderRadius.circular(15.r),
                                      backgroundColor: Color(0xFF7BC043),
                                      foregroundColor: Colors.white,
                                      icon: Icons.archive,
                                      label: _translationController
                                              .translations["pages"]
                                          ["dashboard"]["read"],
                                    ),
                                  ],
                                ),
                                child: GestureDetector(
                                  onTap: () async {
                                    //!! open the bottom sheet here
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10.w, vertical: 10.h),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: notification.seen == 0
                                            ? BorderRadius.circular(10.r)
                                            : null,
                                        color: notification.seen == 0
                                            ? Theme.of(context).brightness ==
                                                    Brightness.dark
                                                ? Colors.white.withOpacity(0.1)
                                                : AppConst.gradientbottom
                                                    .withOpacity(0.1)
                                            : Theme.of(context)
                                                .colorScheme
                                                .background,
                                      ),
                                      child: Row(
                                        children: [
                                          // Notification icon
                                          Padding(
                                              padding: EdgeInsets.symmetric(
                                                  vertical: 10.h,
                                                  horizontal: 10.w),
                                              child: Container(
                                                  height: 50.h,
                                                  width: 50.w,
                                                  decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              15.r),
                                                      color: Color(0xFF9BCC23)),
                                                  child: Padding(
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                            horizontal: 10.w,
                                                            vertical: 10.h),
                                                    child: notification.img !=
                                                            null
                                                        ? Image.network(
                                                            notification.img!,
                                                            height: 45.h,
                                                            width: 45.w,
                                                          )
                                                        : Image.asset(
                                                            'assets/images/Dash.png',
                                                            height: 45.h,
                                                            width: 45.w,
                                                          ),
                                                  ))),
                                          SizedBox(
                                            width: 10.w,
                                          ),
                                          Expanded(
                                            child: Padding(
                                              padding:
                                                  const EdgeInsets.all(8.0),
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  // Notification text
                                                  Text(
                                                    notification.title.toString() ==
                                                            "dashboard.active_balance_credit_success"
                                                        ? _translationController
                                                                .translations["pages"]
                                                                    ["dashboard"][
                                                                    "active_balance_credit_success"]
                                                                .contains(
                                                                    "{{value}}")
                                                            ? _translationController
                                                                .translations["pages"]
                                                                    ["dashboard"][
                                                                    "active_balance_credit_success"]
                                                                .replaceAll(
                                                                    "{{value}}", "${notification.data!.amount}")
                                                            : _translationController.translations["pages"]
                                                                    ["dashboard"]
                                                                ["active_balance_credit_success"]
                                                        : notification.title.toString() == "dashboard.lead_optin"
                                                            ? _translationController.translations["pages"]["dashboard"]["lead_optin"]
                                                            : notification.title.toString() == "profile_completed"
                                                                ? _translationController.translations["pages"]["dashboard"]["profile_completed"]
                                                                : notification.title.toString() == "dashboard.quest_finished"
                                                                    ? _translationController.translations["pages"]["dashboard"]["quest_finished"]
                                                                    : notification.title.toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                          fontSize: 14.sp,
                                                        ),
                                                  ),

                                                  Text(
                                                    notification.body.toString() ==
                                                            "dashboard.active_balance_credit_success_desc"
                                                        ? _translationController
                                                                    .translations["pages"]
                                                                ["dashboard"][
                                                            "active_balance_credit_success_desc"]
                                                        : notification.body
                                                                    .toString() ==
                                                                "dashboard.lead_optin_desc"
                                                            ? _translationController
                                                                        .translations["pages"]
                                                                    ["dashboard"]
                                                                [
                                                                "lead_optin_desc"]
                                                            : notification.body
                                                                        .toString() ==
                                                                    "profile_completed_desc"
                                                                ? _translationController
                                                                            .translations["pages"]
                                                                        ["dashboard"]
                                                                    ["profile_completed_desc"]
                                                                : notification.body.toString() == "dashboard.quest_finished_desc"
                                                                    ? _translationController.translations["pages"]["dashboard"]["quest_finished_desc"]
                                                                    : notification.body.toString(),
                                                    style: Theme.of(context)
                                                        .textTheme
                                                        .bodyLarge
                                                        ?.copyWith(
                                                          fontSize: 12.sp,
                                                        ),
                                                  ),
                                                  Align(
                                                    alignment:
                                                        Alignment.bottomRight,
                                                    child: Text(
                                                      _formatDateTime(notification
                                                              .createdAt ??
                                                          DateTime
                                                              .now()), // Ensure non-null DateTime
                                                      style: Theme.of(context)
                                                          .textTheme
                                                          .bodyLarge
                                                          ?.copyWith(
                                                            fontSize: 10.sp,
                                                          ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        } else if (_getNotificationsController
                            .hasMoreNotifications) {
                          return TextButton(
                            onPressed: () {
                              _getNotificationsController
                                  .fetchAdditionalNotifications();
                            },
                            child: Text(
                              _translationController.translations["pages"]
                                  ["exchange"]["load_more"],
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                    fontSize: 14.sp,
                                  ),
                            ),
                          );
                        } else {
                          return SizedBox(
                            height: 20.h,
                          );
                        }
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDateTime(DateTime dateTime) {
    final formatter = DateFormat('dd-MM-yyyy HH:mm');
    return formatter.format(dateTime);
  }
}
