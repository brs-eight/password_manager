import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/domain/entities/profile_entity.dart';
import 'package:password_manager/src/domain/services/local_database/db_abstract.dart';
import 'package:talker_flutter/talker_flutter.dart';

class ProfileRepository {
  ProfileRepository({required this.localDataBase});

  final ILocalDataBase localDataBase;

  Future<IProfileEntity?> getProfileData() async {
    var data = await localDataBase.read(
      key: profileKeyName,
      boxName: profileKeyName,
    );
    if (data is IProfileEntity) {
      return data;
    } else {
      Talker().error('ERROR ERROR IN PROFILE GETTING');
      return null;
    }
  }
}
