import 'dart:io';

import 'package:beltei_is_app/app_binding.dart';
import 'package:beltei_is_app/configs/globle_config.dart';
import 'package:beltei_is_app/services/notification_service.dart';
import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:beltei_is_app/services/themes_services.dart';
import 'package:beltei_is_app/utils/app_language.dart';
import 'package:beltei_is_app/route.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest.dart' as tz;

String? pendingScreen;
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  await dotenv.load(fileName: ".env");
  await Firebase.initializeApp();
  // firebase initailize
  await FirebaseAppCheck.instance.activate(
    // For Android
    androidProvider: AndroidProvider.playIntegrity,
    // For iOS
    appleProvider: AppleProvider.appAttest,
  );
  await FirebaseAppCheck.instance.setTokenAutoRefreshEnabled(true);
  // When developing locally, you can enable debug mode
  await FirebaseAppCheck.instance.activate(
    androidProvider: AndroidProvider.debug,
    appleProvider: AppleProvider.debug,
  );

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]); // set orientation
  await GetStorage.init();
  // initailize notification service
  tz.initializeTimeZones();
  final notiService = NotiService();
  await notiService.initNotification();

  await GlobalConfig.initConfig();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isTablet = context.isTablet;

    if (isTablet) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
        DeviceOrientation.portraitUp,
      ]);
    }

    final storage = GetStorage();

    return GetMaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: ThemeService().lightTheme,
        darkTheme: ThemeService().darkTheme,
        themeMode: ThemeService().getThemeMode(),
        initialRoute: '/',
        initialBinding: AppBinding(),
        getPages: appRoute,
        translations: AppTranslations(),
        defaultTransition: Platform.isAndroid ? Transition.cupertino : null,
        transitionDuration: Platform.isAndroid ? const Duration(milliseconds: 300) : null,
        fallbackLocale: AppTranslations().fallbackLocale,
        locale: storage.read('langCode') != null ? Locale(storage.read('langCode'), storage.read('countryCode')) : const Locale('km', 'KM'),
        builder: (context, child) {
          return MediaQuery(
            data: MediaQuery.of(context).copyWith(textScaleFactor: 1.1),
            child: child!,
          );
        });
  }
}

void _handleNotification(Map<String, dynamic>? data) {
  if (data == null) return;

  final screen = data["screen"];

  if (screen == "news_detail") {
    Future.delayed(const Duration(milliseconds: 300), () {
      Get.toNamed(
        "/news_detail",
        arguments: {
          "newsId": int.parse(data["id"].toString()),
          "language": "km",
        },
      );
    });
  }
}
