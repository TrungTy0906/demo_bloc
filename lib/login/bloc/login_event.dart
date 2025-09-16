part of 'login_bloc.dart';

sealed class LoginEvent {
  const LoginEvent();
}

final class LoginRequest extends LoginEvent {
  final String userName;
  final String password;
  const LoginRequest(this.userName, this.password);
}

final class LogoutPressed extends LoginEvent {}
