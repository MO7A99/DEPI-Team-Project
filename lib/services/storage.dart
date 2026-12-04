import 'dart:convert';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:hive_flutter/hive_flutter.dart';

class Storage {
  static const secure = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );
  late final Box box;
  Future<void> init() async {
    await Hive.initFlutter();
    var key = await secure.read(key: 'velora_hive_key');
    if (key == null) {
      if (await Hive.boxExists('velora')) {
        throw StateError('Encryption key missing. Restore device data or clear app storage.');
      }
      key = base64UrlEncode(Hive.generateSecureKey());
      await secure.write(key: 'velora_hive_key', value: key);
    }
    box = await Hive.openBox('velora', encryptionCipher: HiveAesCipher(base64Url.decode(key)));
  }
  dynamic get(String key, dynamic fallback) => box.get(key, defaultValue: fallback);
  Future<void> put(String key, dynamic value) => box.put(key, value);
}
