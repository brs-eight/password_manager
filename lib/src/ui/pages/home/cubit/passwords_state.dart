part of 'passwords_cubit.dart';

@immutable
sealed class PasswordsState {}

final class PasswordsInitial extends PasswordsState {}

class PasswordsLoaded extends PasswordsState {
  final List<IPasswordEntity> passwords;

  PasswordsLoaded({required this.passwords});
}
