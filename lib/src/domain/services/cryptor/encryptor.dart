import 'package:encrypt/encrypt.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';

class Encryptor {
  final Encrypter _encrypter;
  final IV _iv;

  Encryptor({required String key, required int vectorValue})
      : _encrypter = Encrypter(AES(Key.fromUtf8(key))),
        _iv = IV.fromLength(vectorValue); // Инициализационный вектор (IV)

  IPasswordEntity encryptPasswordModel({
    required IPasswordEntity passwordModel,
  }) {
    /// Encrypts and returns encrypted pwModel
    final String encryptedLogin = _encryptElement(passwordModel.login ?? '');
    final String encryptedPassword = _encryptElement(passwordModel.password ?? '');

    return PasswordModel(
      id: _generateId(),
      createdAt: passwordModel.createdAt,
      login: encryptedLogin,
      password: encryptedPassword,
    );
  }

  String _encryptElement(String element) {
    /// Encrypts the element, using symmetrical encryption
    final encrypted = _encrypter.encrypt(element, iv: _iv);
    return encrypted.base64;
  }

  String _generateId() {
    /// Generates ID via datetime
    return DateTime.now().millisecondsSinceEpoch.toString();
  }
}
