import 'dart:convert';
import 'package:encrypt/encrypt.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';

class Decryptor {
  final Encrypter _encrypter;
  final IV _iv;

  Decryptor({required String key, required int vectorValue})
    : _encrypter = Encrypter(AES(Key.fromUtf8(key))),
      _iv = IV.fromLength(vectorValue); // Используем тот же IV для дешифрования

  IPasswordEntity decrypt({required IPasswordEntity passwordModel}) {
    /// Decrypt password model login and password 
    final login = _decryptElement(encryptedData: passwordModel.login ?? '');
    final password = _decryptElement(
      encryptedData: passwordModel.password ?? '',
    );
    return PasswordModel(
      createdAt: passwordModel.createdAt,
      id: passwordModel.id,
      login: login,
      password: password,
    );
  }

  String _decryptElement({required String encryptedData}) {
    /// Decrypts String data via key
    final encrypted = Encrypted(base64.decode(encryptedData));
    return _encrypter.decrypt(encrypted, iv: _iv); // Дешифруем данные
  }
}
