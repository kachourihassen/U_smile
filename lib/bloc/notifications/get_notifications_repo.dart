import 'dart:convert';

import 'package:usmile/bloc/constant.dart';
import 'package:usmile/models/notifications_model.dart';
import 'package:http/http.dart' as http;
import 'package:usmile/widgets/tokenmanager.dart';

class NotificationsApiService {
  Future<NotificationsModel> fetchNotifications(int page) async {
    String token = TokenManager().token;
    final url = '${apiUrlconst}user-notifications?page=$page';

    final response = await http.get(
      Uri.parse(url),
      headers: {
        'Authorization': 'Bearer $token',
        'Content-Type': 'application/json',
      },
    );

    if (response.statusCode == 200) {
      final jsonData = json.decode(response.body);

      return NotificationsModel.fromJson(jsonData);
    } else {
      print(response.body);
      throw Exception('Failed to fetch notifications');
    }
  }
}

class GetNofiticationsCount {
  // Function to get user notifications count
  Future<NotifCount?> getUserNotificationsCount() async {
    final url = Uri.parse('${apiUrlconst}user-notifications-count');
    String token = TokenManager().token;
    try {
      final response = await http.get(
        url,
        headers: {
          'Authorization': 'Bearer $token', // Include Bearer token in headers
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Successful response
        final jsonResponse = json.decode(response.body);

        return NotifCount.fromJson(
            jsonResponse); // Deserialize JSON to NotifCount
      } else {
        // Handle error response
        print('Error: ${response.statusCode}');
        print(response.body);
        return null;
      }
    } catch (e) {
      // Handle any exceptions during the request
      print('Exception: $e');
      return null;
    }
  }
}

class MarkOneNotificationAsReadApiService {
  Future<void> markNotificationAsRead(
      int notificationId, List<Datum> notifications) async {
    String token = TokenManager().token;
    try {
      final response = await http.patch(
        Uri.parse('${apiUrlconst}users-notifications/$notificationId'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Find the corresponding notification in the list
        Datum? updatedNotification;

        for (var notification in notifications) {
          if (notification.id == notificationId) {
            updatedNotification = notification;
            break;
          }
        }

        // Update the 'seen' property if the notification is found
        if (updatedNotification != null) {
          updatedNotification.seen = 1;
        }

        print('Notification marked as read successfully.');

        // Call the function to get updated notifications count
        await _refreshNotificationsCount();
      } else {
        print(
            'Failed to mark notification as read. Error: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error occurred: $e');
    }
  }

  // Function to get updated notifications count
  Future<void> _refreshNotificationsCount() async {
    final notificationsCountService = GetNofiticationsCount();
    await notificationsCountService.getUserNotificationsCount();
  }
}

class MarkAllNotificationAsReadApiService {
  Future<void> markAllNotificationAsRead(List<Datum> notifications) async {
    String token = TokenManager().token;
    try {
      final response = await http.patch(
        Uri.parse('${apiUrlconst}users-notifications'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        // Find the corresponding notification in the list
        Datum? updatedNotification;

        for (var notification in notifications) {
          updatedNotification = notification;
          break;
        }

        // Update the 'seen' property if the notification is found
        if (updatedNotification != null) {
          updatedNotification.seen = 1;
        }

        print('Notification marked as read successfully.');
        // Call the function to get updated notifications count
        await _refreshNotificationsCount();
      } else {
        print(
            'Failed to mark notification as read. Error: ${response.reasonPhrase}');
      }
    } catch (e) {
      print('Error occurred: $e');
    }
  }

  // Function to get updated notifications count
  Future<void> _refreshNotificationsCount() async {
    final notificationsCountService = GetNofiticationsCount();
    await notificationsCountService.getUserNotificationsCount();
  }
}
