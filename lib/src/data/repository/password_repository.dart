import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';
import 'package:password_manager/src/domain/services/cryptor/cryptor_service.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';

class PasswordRepository {
  PasswordRepository({required this.localDb, required this.cryptor});

  final ILocalDataBase<Object> localDb;
  final CryptorService cryptor;

  Future<void> addCredential(IPasswordEntity model) async {
    // Encrypt model before saving
    final encrypted = cryptor.encryptor.encryptPasswordModel(passwordModel: model);
    await localDb.create(key: '', value: encrypted);
  }

  Future<List<IPasswordEntity>> getAllCredentials() async {
    final list = await localDb.readAll();
    // decrypt if necessary
    final List<IPasswordEntity> result = [];
    for (var item in list) {
      if (item is IPasswordEntity) {
        try {
          final decrypted = cryptor.decryptor.decrypt(passwordModel: item);
          result.add(decrypted);
        } catch (_) {
          // If decrypt fails, assume it's stored plain
          result.add(item);
        }
      }
    }
    return result;
  }

  Future<void> deleteAt(int index) async {
    await localDb.delete(key: index.toString());
  }

  Future<void> updateAt(int index, IPasswordEntity model) async {
    // Encrypt
    final encrypted = cryptor.encryptor.encryptPasswordModel(passwordModel: model);
    await localDb.update(key: index.toString(), value: encrypted);
  }

  Future<IPasswordEntity?> getLoginPassword() async {
    final res = await localDb.read(key: loginKeyName);
    if (res is IPasswordEntity) {
      try {
        return cryptor.decryptor.decrypt(passwordModel: res);
      } catch (_) {
        return res;
      }
    }
    return null;
  }

  Future<void> setLoginPassword(String newPassword) async {
    final IPasswordEntity passwordModel = PasswordModel(
      createdAt: DateTime.now().toIso8601String(),
      password: newPassword,
    );
    final encrypted = cryptor.encryptor.encryptPasswordModel(passwordModel: passwordModel);
    await localDb.update(key: loginKeyName, value: encrypted);
  }
}
