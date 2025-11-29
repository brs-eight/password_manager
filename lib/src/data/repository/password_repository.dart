import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';

class PasswordRepository {
  PasswordRepository({required this.localDb});

  final ILocalDataBase<Object> localDb;

  Future<void> addCredential(IPasswordEntity model) async {
    await localDb.create(
      key: model.id ?? '',
      value: model,
      boxName: passwordsKeyName,
    );
  }

  Future<List<IPasswordEntity>> getAllCredentials() async {
    final list = await localDb.readAll(boxName: passwordsKeyName);
    final List<IPasswordEntity> result = [];
    for (var item in list) {
      try {
        if (item is Map) {
          // Expect stored map with encrypted strings
          final map = item.cast<String, dynamic>();
          final model = PasswordModel(
            id: map['id']?.toString(),
            createdAt:
                map['createdAt']?.toString() ??
                DateTime.now().toIso8601String(),
            login: map['login']?.toString(),
            password: map['password']?.toString(),
          );
          result.add(model);
        } else if (item is IPasswordEntity) {
          result.add(item);
        }
      } catch (_) {
        // If anything fails, attempt best-effort conversion
        if (item is Map) {
          result.add(
            PasswordModel(
              id: item['id']?.toString(),
              createdAt:
                  item['createdAt']?.toString() ??
                  DateTime.now().toIso8601String(),
              login: item['login']?.toString(),
              password: item['password']?.toString(),
            ),
          );
        }
      }
    }
    return result;
  }

  Future<void> deleteAt(String id) async {
    await localDb.delete(key: id, boxName: passwordsKeyName);
  }

  Future<void> updateAt({
    required String id,
    required IPasswordEntity model,
  }) async {
    await localDb.update(key: id, value: model, boxName: passwordsKeyName);
  }

  ///Login related

  Future<IPasswordEntity?> getLoginPassword() async {
    final res = await localDb.read(key: loginKeyName, boxName: profileKeyName);
    try {
      if (res is Map) {
        final map = res.cast<String, dynamic>();
        final model = PasswordModel(
          id: map['id']?.toString(),
          createdAt:
              map['createdAt']?.toString() ?? DateTime.now().toIso8601String(),
          login: map['login']?.toString(),
          password: map['password']?.toString(),
        );
        return model;
      } else if (res is IPasswordEntity) {
        return res;
      }
    } catch (_) {
      // ignore and return null
    }
    return null;
  }

  Future<void> setLoginPassword(String newPassword) async {
    final IPasswordEntity passwordModel = PasswordModel(
      createdAt: DateTime.now().toIso8601String(),
      password: newPassword,
    );
    await localDb.update(
      key: loginKeyName,
      value: passwordModel,
      boxName: profileKeyName,
    );
  }
}
