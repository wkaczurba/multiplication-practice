import 'package:shared_preferences/shared_preferences.dart';

import '../constants.dart';

Future<int> loadLastQuestionCount() async {
  final prefs = await SharedPreferences.getInstance();
  return prefs.getInt(kQuestionCountPrefKey) ?? kDefaultQuestionCount;
}

Future<void> saveLastQuestionCount(int count) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt(kQuestionCountPrefKey, count);
}
