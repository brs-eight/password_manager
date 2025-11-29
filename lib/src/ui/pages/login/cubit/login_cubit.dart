import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:password_manager/src/constants/constants.dart';
import 'package:password_manager/src/data/models/profile_model.dart';
import 'package:password_manager/src/data/repository/profile_repository.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';
import 'package:password_manager/src/domain/entities/profile_entity.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';

part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit({required this.passwordRepo, required this.profileRepo})
    : super(LoginInitial());

  final PasswordRepository passwordRepo;
  final ProfileRepository profileRepo;

  void checkPassword({required String password}) async {
    try {
      final IPasswordEntity? passwordInDB = await passwordRepo
          .getLoginPassword();

      if (passwordInDB != null && passwordInDB.password == password) {
        final IProfileEntity? profileModel = await profileRepo.getProfileData();

        final IPasswordEntity passwordModel = passwordInDB;
        emit(
          LoginSuccess(
            passwordModel: passwordModel,
            profileModel: profileModel ?? ProfileModel(name: 'ERRORRRR'),
          ),
        );
      } else {
        emit(LoginFailed(errorText: 'Wrong password..'));
      }
    } catch (e) {
      emit(LoginFailed(errorText: e.toString()));
    }
  }

  void updatePassword({required String newPassword}) async {
    await passwordRepo.setLoginPassword(newPassword);
  }
}
