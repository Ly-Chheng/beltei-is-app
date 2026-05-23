import 'package:beltei_is_app/configs/secure_local_storage.dart';
import 'package:flutter/foundation.dart';

class GlobalConfig {
  static String? accessToken;
  static String? refreshToken;
  static String? fcmToken;
  static String? smsRefreshToken;

  /// Initialize all app configurations
  static Future<void> initConfig() async {
    await SecureLocalStorage.instance.ensureInit();
    await SecureLocalStorage.instance.rotateTokensIfNeeded();
    await GetToken();
  }

  /// Get tokens at app startup
  static Future<void> GetToken() async {
    try {
      accessToken = await SecureLocalStorage.instance.read('access_token');
      refreshToken = await SecureLocalStorage.instance.read('refresh_token');
      fcmToken = await SecureLocalStorage.instance.read('fcm_token');
      smsRefreshToken = await SecureLocalStorage.instance.read('sms_refresh_token');
    } catch (e, st) {
      debugPrint('GetToken catch: $e\n$st');
    }
  }

  /// Save tokens
  /// Save tokens - Update only provided values, keep existing ones
  static Future<void> saveTokens({
    String? valueAccess,
    String? valueRefresh,
    String? valueFcm,
    String? valueSmsRefresh,
  }) async {
    if (valueAccess != null && valueAccess.isNotEmpty) {
      accessToken = valueAccess;
      await SecureLocalStorage.instance.write('access_token', valueAccess);
    }

    if (valueRefresh != null && valueRefresh.isNotEmpty) {
      refreshToken = valueRefresh;
      await SecureLocalStorage.instance.write('refresh_token', valueRefresh);
    }

    if (valueFcm != null && valueFcm.isNotEmpty) {
      fcmToken = valueFcm;
      await SecureLocalStorage.instance.write('fcm_token', valueFcm);
    }

    if (valueSmsRefresh != null && valueSmsRefresh.isNotEmpty) {
      smsRefreshToken = valueSmsRefresh;
      await SecureLocalStorage.instance.write('sms_refresh_token', valueSmsRefresh);
    }
  }

  /// Clear tokens
  static Future<void> clearTokens() async {
    await SecureLocalStorage.instance.delete('access_token');
    await SecureLocalStorage.instance.delete('refresh_token');
    await SecureLocalStorage.instance.delete('fcm_token');
    await SecureLocalStorage.instance.delete('sms_refresh_token');
    accessToken = null;
    refreshToken = null;
    fcmToken = null;
    smsRefreshToken = null;
  }
}
