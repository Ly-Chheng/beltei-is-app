import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoModel {
  final String platform;
  final String? deviceId;
  final String? model;
  final String? systemVersion;
  final int? sdk;

  DeviceInfoModel({
    required this.platform,
    this.deviceId,
    this.model,
    this.systemVersion,
    this.sdk,
  });
}

class DeviceInfo {
  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  static Future<DeviceInfoModel> getInfo() async {
    if (Platform.isAndroid) {
      final android = await _deviceInfo.androidInfo;

      return DeviceInfoModel(
        platform: 'android',
        deviceId: android.id,
        model: android.model,
        sdk: android.version.sdkInt,
      );
    }

    if (Platform.isIOS) {
      final ios = await _deviceInfo.iosInfo;

      return DeviceInfoModel(
        platform: 'ios',
        deviceId: ios.identifierForVendor,
        model: ios.model,
        systemVersion: ios.systemVersion,
      );
    }

    return DeviceInfoModel(platform: 'unknown');
  }
}
