import 'package:password_manager/src/domain/entities/profile_entity.dart';
import 'package:hive/hive.dart';
part 'profile_model.g.dart';



@HiveType(typeId: 1)
class ProfileModel implements IProfileEntity {
  @override @HiveField(0)
  final String? name;
  @override @HiveField(1)
  final String? image;

  ProfileModel({this.name, this.image});
}
