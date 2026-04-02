import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:usmile/bloc/bloc_dash/dashbord_bloc.dart';
import 'package:usmile/firebase_options.dart';
import 'package:usmile/models/balance.dart';

class NotificationService {
  static final FirebaseMessaging messaging = FirebaseMessaging.instance;
  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const String channelId = "com.usmile.notifications";
  static const String channelName = "USMILE Notifications";
  static const String channelDescription =
      "Notifications about updates, alerts, and more from Your App.";

  static Future<void> initializeFirebase() async {
    try {
      await Firebase.initializeApp(
          options: DefaultFirebaseOptions.currentPlatform);
      print('Firebase initialization successful');
    } catch (e) {
      print('Firebase initialization failed: $e');
    }
  }

  static Future<void> requestPermissions() async {
    final NotificationSettings settings = await messaging.requestPermission(
      alert: true,
      badge: true,
      sound: true,
    );
    print('User granted permission: ${settings.authorizationStatus}');
  }

  static Future<String?> getDeviceToken() async {
    return await messaging.getToken();
  }

  void configureFirebaseMessaging(BuildContext context) {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      String title = message.notification!.title ?? 'Default Title';
      final String body = message.notification!.body ?? 'Default Body';
      showLocalNotification(title, body);

      message.data.forEach((key, value) {
        print('$key: $value');
      });

      if (message.data.containsKey('data')) {
        final jsonData = json.decode(message.data['data']);
        if (jsonData.containsKey('active_balance') &&
            jsonData.containsKey('pending_balance')) {
          final activeBalance = jsonData['active_balance'];
          final pendingBalance = jsonData['pending_balance'];

          print('Active Balance: $activeBalance');
          print('Pending Balance: $pendingBalance');

          final newBalance = Balance(
            activeBalance: activeBalance,
            pendingBalance: pendingBalance,
          );

          context
              .read<BalenceDashbordBloc>()
              .add(UpdateBalanceFromNotificationEvent(newBalance));

          context.read<DashbordBloc>().add(DoFetchdashEvent());
        }
      }
    });
  }

  static final GlobalKey<NavigatorState> navigatorKey =
      GlobalKey<NavigatorState>();

  static Future<void> configureBackgroundHandler() async {
    FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
  }

  static Future<void> _firebaseMessagingBackgroundHandler(
      RemoteMessage message) async {
    String title = message.notification!.title ?? 'Default Title';
    String body = message.notification!.body ?? 'Default Body';

    showLocalNotification(title, body);

    if (message.data.containsKey('data')) {
      final jsonData = json.decode(message.data['data']);
      if (jsonData.containsKey('active_balance') &&
          jsonData.containsKey('pending_balance')) {
        final activeBalance = jsonData['active_balance'];
        final pendingBalance = jsonData['pending_balance'];

        print('Active Balance: $activeBalance');
        print('Pending Balance: $pendingBalance');

        final newBalance = Balance(
          activeBalance: activeBalance,
          pendingBalance: pendingBalance,
        );

        navigatorKey.currentState?.context
            .read<BalenceDashbordBloc>()
            .add(UpdateBalanceFromNotificationEvent(newBalance));

        navigatorKey.currentState?.context
            .read<DashbordBloc>()
            .add(DoFetchdashEvent());
      }
    }
  }

  static Future<void> showLocalNotification(String title, String body) async {
    final AndroidNotificationDetails androidDetails =
        AndroidNotificationDetails(
      channelId,
      channelName,
      channelDescription: channelDescription,
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
    );

    final DarwinNotificationDetails iosDetails = DarwinNotificationDetails();
    final NotificationDetails generalDetails =
        NotificationDetails(android: androidDetails, iOS: iosDetails);

    await flutterLocalNotificationsPlugin.show(
      0,
      title,
      body,
      generalDetails,
    );
  }
}
