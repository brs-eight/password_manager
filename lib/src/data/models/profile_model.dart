import 'package:password_manager/src/domain/entities/profile_entity.dart';

class ProfileModel implements IProfileEntity {
  @override
  final String? name;
  @override
  final String? image;

  ProfileModel({this.name, this.image});
}
