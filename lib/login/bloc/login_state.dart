part of 'login_bloc.dart';

sealed class LoginState {}

final class LoginInitial extends LoginState {}

final class Loading extends LoginState {}

final class Sucess extends LoginState {}

final class Error extends LoginState {
  final String errorMessage;
  Error(this.errorMessage);
}
