import 'package:get/get.dart';
import 'package:usmile/models/notifications_model.dart';
import 'get_notifications_repo.dart';

class GetNotificationsController extends GetxController {
  // Rx variable to hold the notification count
  var notifCount = NotifCount(unseenCount: 0).obs;
  final GetNofiticationsCount _getNofiticationsCount = GetNofiticationsCount();
  MarkOneNotificationAsReadApiService markOneNotificationAsReadApiService =
      MarkOneNotificationAsReadApiService();
  MarkAllNotificationAsReadApiService markAllNotificationAsReadApiService =
      MarkAllNotificationAsReadApiService();
  bool get hasMoreNotifications => currentPage.value < lastPage.value;
  final _apiService = NotificationsApiService();
  final initialNotifications = <Datum>[].obs;
  final additionalNotifications = <Datum>[].obs;
  final isLoading = true.obs;
  final page = 1.obs; // Observable page number
  final currentPage = 1.obs; // Observable current page number
  final lastPage = 1.obs; // Observable last page number

  List<Datum> get notifications =>
      [...initialNotifications, ...additionalNotifications];

  @override
  void onReady() {
    super.onReady();
    fetchInitialNotifications(); // Fetch initial notifications on controller initialization
  }

  @override
  void onInit() {
    super.onInit();
    fetchInitialNotifications(); // Fetch initial notifications on controller initialization
    ();
  }

  Future<void> fetchInitialNotifications() async {
    try {
      isLoading.value = true;

      final result = await _apiService.fetchNotifications(page.value);

      additionalNotifications.clear();
      initialNotifications.assignAll(result.notifications?.data ?? []);

      currentPage.value = result.notifications?.currentPage ?? 1;
      lastPage.value = result.notifications?.lastPage ?? 1;
    } catch (e) {
      // Handle error
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAdditionalNotifications() async {
    try {
      isLoading.value = true;

      if (hasMoreNotifications) {
        final nextPage = currentPage.value + 1; // Get the next page number
        final result = await _apiService.fetchNotifications(nextPage);
        additionalNotifications.addAll(result.notifications!.data ?? []);
        currentPage.value = result.notifications!.currentPage ?? 1;
        lastPage.value = result.notifications!.lastPage ?? 1;
      }
    } catch (e) {
      // Handle error
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  // Function to fetch user notifications count
  Future<void> fetchNotificationsCount() async {
    final result = await _getNofiticationsCount.getUserNotificationsCount();

    if (result != null) {
      notifCount(result);
    } else {
      print("error getting the notifications count");
    }
  }

  void resetPagination() {
    additionalNotifications.clear();
    page.value = 1;
    currentPage.value = 1;
    lastPage.value = 1;
  }

  @override
  void onClose() {
    super.onClose();
    resetPagination();
  }
}
