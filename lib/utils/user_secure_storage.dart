import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class UserSecureStorage {
  static final _storage = FlutterSecureStorage();

  static const _keyUsername = 'username';
  static const _keyPassname = 'Passname';
  static const _keyTokenvalue = 'Token';
  static const _keyChecklogin = 'IfLoggedin';
  static const _keyUserRole = 'UserRole';
  static const _keyAppVersionval = 'appversionnum';

  static Future setUsername(String username) async =>
      await _storage.write(key: _keyUsername, value: username);

  static Future<String?> getUsername() async =>
      await _storage.read(key: _keyUsername);

  static Future setPassname(String username) async =>
      await _storage.write(key: _keyPassname, value: username);

  static Future<String?> getPassname() async =>
      await _storage.read(key: _keyPassname);

  static Future setTokenvalue(String Token) async =>
      await _storage.write(key: _keyTokenvalue, value: Token);

  static Future<String?> getTokenvalue() async =>
      await _storage.read(key: _keyTokenvalue);

  static Future setIfLogged(String IfLoggedin) async =>
      await _storage.write(key: _keyChecklogin, value: IfLoggedin);

  static Future<String?> getIfLogged() async =>
      await _storage.read(key: _keyChecklogin);

  static Future setUserRole(String UserRole) async =>
      await _storage.write(key: _keyUserRole, value: UserRole);

  static Future<String?> getUserRole() async =>
      await _storage.read(key: _keyUserRole);


  static Future setAppVersionval(String userversionval) async =>
      await _storage.write(key: _keyAppVersionval, value: userversionval);

  static Future<String?> getAppVersionval() async =>
      await _storage.read(key: _keyAppVersionval);




}
