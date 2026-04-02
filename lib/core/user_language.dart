import 'package:shared_preferences/shared_preferences.dart';

void setCurrentLocal(int value) async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  prefs.setInt('currentLocal', value);

  int currentLocal = prefs.getInt('currentLocal') ?? 0;
  print('Saved Current Local Value: $currentLocal');
}

Future<int> getCurrentLocal() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  int currentLocal = prefs.getInt('currentLocal') ?? 0;

  return currentLocal;
}

// Function to load the current local value
Future<int> loadCurrentLocal() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();

  int currentLocal = prefs.getInt('currentLocal') ?? 0;

  return currentLocal;
}
