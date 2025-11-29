import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:meta/meta.dart';
import 'package:password_manager/src/data/models/password_model.dart';
import 'package:password_manager/src/data/repository/password_repository.dart';
import 'package:password_manager/src/domain/entities/password_entity.dart';

part 'passwords_state.dart';

class PasswordsCubit extends Cubit<PasswordsState> {
  PasswordsCubit({required this.passwordRepo}) : super(PasswordsInitial());

  final PasswordRepository passwordRepo;

  void getAllPasswords() async {
    final passwords = await passwordRepo.getAllCredentials();

    emit(PasswordsLoaded(passwords: passwords));
  }

  void addPassword({required String login, required String password}) async {
    passwordRepo.addCredential(
      PasswordModel(
        createdAt: DateTime.now().toString(),
        login: login,
        password: password,
        id: UniqueKey().toString(),
      ),
    );
  }
}
