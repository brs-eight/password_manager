import 'package:password_manager/src/domain/entities/password_entity.dart';

class PasswordModel implements IPasswordEntity {
  @override
  final String? id;
  @override
  final String? login;
  @override
  final String? password;
  @override
  final String createdAt;

  const PasswordModel({this.id, this.login, this.password, required this.createdAt});
}
