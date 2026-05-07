import 'package:shared_preferences/shared_preferences.dart';

Future<void> saveUserSession(String email) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString('user_email', email);
}

Future<String?> getUserSession() async {
  final prefs = await SharedPreferences.getInstance();

  var pr = prefs.getString('user_email');
  print("Usuario : $pr");
  return pr;
}

Future<void> clearUserSession() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('user_email');
}
