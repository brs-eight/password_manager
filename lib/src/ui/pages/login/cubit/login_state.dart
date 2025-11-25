part of 'login_cubit.dart';

@immutable
sealed class LoginState {}

final class LoginInitial extends LoginState {}

class LoginSuccess extends LoginState {
  final IPasswordEntity passwordModel;
  final IProfileEntity profileModel;

  LoginSuccess({required this.passwordModel, required this.profileModel});
}

class LoginFailed extends LoginState {
  final String? errorText;
  LoginFailed({this.errorText});
}
