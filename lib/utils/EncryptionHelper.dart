import 'package:flutter/services.dart';

class EncryptionHelper {
  static const MethodChannel _channel =
      MethodChannel('aadhaar.encryption.channel');

  static Future<String> encryptPidJson(String json) async {
    final encrypted = await _channel.invokeMethod('encryptPid', {'json': json});
    return encrypted;
  }
}
