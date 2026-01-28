// import 'package:shared_preferences/shared_preferences.dart';

// class LocalStorage {
//   //! initial SharedPreferences
//   static Future<SharedPreferences> init() async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return prefs;
//   }

//   //! store data to local storage
//   static Future<void> storeData({String? key, dynamic value}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     if (value.runtimeType == String) {
//       await prefs.setString(key!, value);
//     } else if (value.runtimeType == int) {
//       await prefs.setInt(key!, value);
//     } else if (value.runtimeType == bool) {
//       await prefs.setBool(key!, value);
//     } else if (value.runtimeType == double) {
//       await prefs.setDouble(key!, value);
//     } else {
//       prefs.setStringList(key!, value);
//     }
//   }

//   //! function for get data from local storage
//   static Future<int> getIntValue({String? key}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return (prefs.getInt(key!) ?? 0);
//   }

//   static Future<String> getStringValue({String? key}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return (prefs.getString(key!) ?? "");
//   }

//   static Future<bool> getBooleanValue({String? key}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return (prefs.getBool(key!) ?? false);
//   }

//   static Future<double> getDoubleValue({String? key}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return (prefs.getDouble(key!) ?? 0.0);
//   }

//   //!remove
//   static Future removeStorage({String? key}) async {
//     final SharedPreferences prefs = await SharedPreferences.getInstance();
//     return (prefs.remove(key!));
//   }
// }
