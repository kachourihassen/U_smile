import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveAppTourTermination(int value) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('appTourTerminated', value);

    int savedValue = prefs.getInt('appTourTerminated') ?? 1;
    print('Saved appTourTerminated value: $savedValue');
  } catch (e) {
    print('Error saving appTourTerminated: $e');
  }
}

Future<void> updateAppTourTermination(int newValue) async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('appTourTerminated', newValue);

    int savedValue = prefs.getInt('appTourTerminated') ?? 1;
    print('Updated appTourTerminated value: $savedValue');
  } catch (e) {
    print('Error updating appTourTerminated: $e');
  }
}

Future<int> getAppTourTermination() async {
  try {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    return prefs.getInt('appTourTerminated') ?? 1;
  } catch (e) {
    print('Error getting appTourTerminated: $e');
    return 0;
  }
}

Future<void> saveLaunchAppTour(bool value) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? existingValue = prefs.getBool('launchAppTour');
  if (existingValue == null) {
    await prefs.setBool('launchAppTour', false);
    existingValue = false;
  } else {
    await prefs.setBool('launchAppTour', value);
  }
}

Future<void> updateLaunchAppTour(bool newValue) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.setBool('launchAppTour', newValue);
}

Future<bool> getLaunchAppTour() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  bool? existingValue = prefs.getBool('launchAppTour');
  return existingValue ?? false;
}


// Future<bool?> getLaunchAppTour() async {
//   SharedPreferences prefs = await SharedPreferences.getInstance();
//   return prefs.getBool('launchAppTour');
// }
