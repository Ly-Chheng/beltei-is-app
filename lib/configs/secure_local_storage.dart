import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';
import 'package:beltei_is_app/configs/app_key.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:crypto/crypto.dart';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:package_info_plus/package_info_plus.dart';

class SecureLocalStorage {
  static final SecureLocalStorage instance = SecureLocalStorage._internal();
  factory SecureLocalStorage() => instance;
  SecureLocalStorage._internal();

  final FlutterSecureStorage storage = const FlutterSecureStorage();
  bool _initialized = false;
  String? _deviceIdCache;
  String version = '1';
  late EncryptionHelper crypto;

  /// Ensure initialization before any read/write
  Future<void> ensureInit() async {
    if (_initialized) return;

    // Get app version automatically
    final packageInfo = await PackageInfo.fromPlatform();
    version = packageInfo.version;

    final appSecret = await _getOrCreateAppSecret();
    final derivedKey = await _deriveKey(appSecret, version);
    crypto = EncryptionHelper(derivedKey);

    _initialized = true;
  }

  /// Write encrypted value
  Future<void> write(String key, String value) async {
    await ensureInit();
    final encrypted = crypto.encryptText(value);
    await storage.write(
      key: key,
      value: encrypted,
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
  }

  /// Read encrypted value
  Future<String?> read(String key) async {
    await ensureInit();
    final encrypted = await storage.read(
      key: key,
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
    if (encrypted == null) return null;
    try {
      return crypto.decryptText(encrypted);
    } catch (e) {
      return null;
    }
  }

  /// Delete a key
  Future<void> delete(String key) async {
    await ensureInit();
    await storage.delete(
      key: key,
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
  }

  /// Delete all
  Future<void> deleteAll() async {
    await ensureInit();
    await storage.deleteAll(
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
  }

  /// Rotate all keys when version changes
  Future<void> rotateKeys(String newVersion, List<String> keys) async {
    await ensureInit();

    version = newVersion;
    final appSecret = await _getOrCreateAppSecret();
    final newDerivedKey = await _deriveKey(appSecret, newVersion);
    final newCrypto = EncryptionHelper(newDerivedKey);

    for (final key in keys) {
      final oldValue = await read(key);
      if (oldValue != null) {
        final newEncrypted = newCrypto.encryptText(oldValue);
        await storage.write(
          key: key,
          value: newEncrypted,
          aOptions: _getAndroidOptions(),
          iOptions: _getIOSOptions(),
        );
      }
    }

    crypto = newCrypto;
  }

  /// Generate or fetch device-specific secret
  Future<String> _getOrCreateAppSecret() async {
    const key = AppKeys.APP_SECRET;
    final stored = await storage.read(
      key: key,
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
    if (stored != null) return stored;

    final bytes = encrypt.SecureRandom(32).bytes;
    final secret = base64Encode(bytes);
    await storage.write(
      key: key,
      value: secret,
      aOptions: _getAndroidOptions(),
      iOptions: _getIOSOptions(),
    );
    return secret;
  }

  /// Derive AES key from deviceId + appSecret + version
  Future<Uint8List> _deriveKey(String appSecret, String version) async {
    _deviceIdCache ??= await _getDeviceId();
    final raw = "${_deviceIdCache ?? ''}|$appSecret|$version";
    final digest = sha256.convert(utf8.encode(raw));
    return Uint8List.fromList(digest.bytes);
  }

  Future<String> _getDeviceId() async {
    final deviceInfo = DeviceInfoPlugin();
    try {
      final info = await deviceInfo.deviceInfo;
      if (info is AndroidDeviceInfo) return info.id;
      if (info is IosDeviceInfo) return info.identifierForVendor ?? '';
    } catch (e) {
      debugPrint('DeviceId error: $e');
    }
    return 'unknown_device';
  }

  AndroidOptions _getAndroidOptions() => const AndroidOptions(
        encryptedSharedPreferences: true,
      );

  IOSOptions _getIOSOptions() => const IOSOptions(
        accessibility: KeychainAccessibility.first_unlock,
      );

  Future<void> rotateTokensIfNeeded() async {
    await ensureInit();

    final storedVersion = await read(AppKeys.KEY_ROTATION_VERSION);
    if (storedVersion != AppKeys.KEY_ROTATION_VERSION) {
      // Delete old tokens
      await delete('access_token');
      await delete('refresh_token');

      // Update stored version
      await write(AppKeys.KEY_ROTATION_VERSION, AppKeys.KEY_ROTATION_VERSION);
    }
  }
}

/// AES Encryption Helper with random IV
class EncryptionHelper {
  final encrypt.Key key;
  final Random _secureRandom = Random.secure();

  EncryptionHelper(Uint8List keyBytes) : key = encrypt.Key(keyBytes);

  String encryptText(String plainText) {
    final ivBytes = List<int>.generate(16, (_) => _secureRandom.nextInt(256));
    final iv = encrypt.IV(Uint8List.fromList(ivBytes));
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));
    final encrypted = encrypter.encrypt(plainText, iv: iv);

    return jsonEncode({'iv': iv.base64, 'data': encrypted.base64});
  }

  String decryptText(String payload) {
    final decoded = jsonDecode(payload);
    final iv = encrypt.IV.fromBase64(decoded['iv']);
    final data = decoded['data'];
    final encrypter = encrypt.Encrypter(encrypt.AES(key, mode: encrypt.AESMode.cbc));
    return encrypter.decrypt64(data, iv: iv);
  }
}
