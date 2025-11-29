import 'package:password_manager/src/domain/entities/password_entity.dart';
import 'package:hive/hive.dart';
part 'password_model.g.dart';

@HiveType(typeId: 0)
class PasswordModel implements IPasswordEntity {
  @override
  @HiveField(0)
  final String? id;
  @override
  @HiveField(1)
  final String? login;
  @override
  @HiveField(2)
  final String? password;
  @override
  @HiveField(3)
  final String createdAt;
  @override
  @HiveField(4)
  final String? category;

  const PasswordModel({
    this.category,
    this.id,
    this.login,
    this.password,
    required this.createdAt,
  });
}
