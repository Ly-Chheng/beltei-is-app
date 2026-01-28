// import 'package:flutter/foundation.dart';
// import 'package:beltei_is_app/configs/app_key.dart';
// import 'secure_local_storage.dart';
// import 'package:firebase_remote_config/firebase_remote_config.dart';

// class RemoteConfigHelper {
//   static final RemoteConfigHelper instance = RemoteConfigHelper._internal();
//   factory RemoteConfigHelper() => instance;
//   RemoteConfigHelper._internal();

//   final FirebaseRemoteConfig _remoteConfig = FirebaseRemoteConfig.instance;
//   bool _initialized = false;

//   Future<void> init() async {
//     if (_initialized) return;
//     await _remoteConfig.setConfigSettings(
//       RemoteConfigSettings(
//         fetchTimeout: const Duration(seconds: 10),
//         minimumFetchInterval: const Duration(seconds: 3), // for dev, increase in prod
//       ),
//     );
//     try {
//       await _remoteConfig.fetchAndActivate();
//       _initialized = true;
//     } catch (e) {
//       _initialized = false;
//     }
//   }

//   Future<void> fetchAndStoreKeys(List<String> list) async {
//     try {
//       await init();
//       final storage = SecureLocalStorage.instance;

//       // Pick correct keys depending on environment
//       final apiBaseKey = kReleaseMode ? AppKeys.API_BASE_URL : AppKeys.API_BASE_URL_DEV;
//       final belteiBaseKey = kReleaseMode ? AppKeys.BELTEI_IS_BASE_URL : AppKeys.BELTEI_IS_BASE_URL_DEV;
//       final oneSignalAppId = AppKeys.ONE_SIGNAL_APPID;

//       // Store values from Remote Config
//       final apiValue = _remoteConfig.getString(apiBaseKey);
//       final belteiValue = _remoteConfig.getString(belteiBaseKey);
//       final oneSignalAppIdValue = _remoteConfig.getString(oneSignalAppId);

//       if (apiValue.isNotEmpty) {
//         try {
//           storage.write(AppKeys.API_BASE_URL, apiValue);
//         } catch (e) {
//           debugPrint("--------------- Error saving API_BASE_URL: $e");
//         }
//       }
//       if (belteiValue.isNotEmpty) {
//         await storage.write(AppKeys.BELTEI_IS_BASE_URL, belteiValue);
//       }
//       if (oneSignalAppIdValue.isNotEmpty) {
//         await storage.write(AppKeys.ONE_SIGNAL_APPID, oneSignalAppIdValue);
//       }
//     } catch (e) {
//       debugPrint("--------------- Error fetching keys: $e");
//       return;
//     }
//   }

//   // Getters
//   Future<String?> get apiBaseUrl async => await SecureLocalStorage.instance.read(AppKeys.API_BASE_URL);
//   Future<String?> get belteiIsBaseUrl async => await SecureLocalStorage.instance.read(AppKeys.BELTEI_IS_BASE_URL);
//   Future<String?> get oneSignalAppId async => await SecureLocalStorage.instance.read(AppKeys.ONE_SIGNAL_APPID);
// }
