import 'package:beltei_is_app/configs/secure_local_storage.dart';
import 'package:flutter/foundation.dart';

class GlobalConfig {
  static String? accessToken;
  static String? refreshToken;

  /// Initialize all app configurations
  static Future<void> initConfig() async {
    await SecureLocalStorage.instance.ensureInit(); //init storage before use
    await SecureLocalStorage.instance.rotateTokensIfNeeded();
    await GetToken();
    // await RemoteConfigHelper.instance.fetchAndStoreKeys([
    //   AppKeys.API_BASE_URL,
    //   AppKeys.BELTEI_IS_BASE_URL,
    //   AppKeys.API_BASE_URL_DEV,
    //   AppKeys.BELTEI_IS_BASE_URL_DEV,
    // ]);
  }

  /// Get tokens at app startup
  static Future<void> GetToken() async {
    try {
      accessToken = await SecureLocalStorage.instance.read("access_token");
      refreshToken = await SecureLocalStorage.instance.read("refresh_token");
      if (accessToken == null || refreshToken == null) {
        accessToken = null;
        refreshToken = null;
      }
    } catch (e, st) {
      accessToken = null;
      refreshToken = null;
      debugPrint("GetToken catch: $e\n$st");
    }
  }

  /// Save tokens
  static Future<void> saveTokens({
    required String valueAccess,
    required String valueRefresh,
  }) async {
    accessToken = valueAccess;
    refreshToken = valueRefresh;
    await SecureLocalStorage.instance.write("access_token", valueAccess);
    await SecureLocalStorage.instance.write("refresh_token", valueRefresh);
  }

  /// Clear tokens
  static Future<void> clearTokens() async {
    await SecureLocalStorage.instance.delete("access_token");
    await SecureLocalStorage.instance.delete("refresh_token");
    accessToken = null;
    refreshToken = null;
  }
}
