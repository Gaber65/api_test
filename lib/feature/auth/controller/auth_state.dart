
import '../models/auth_model.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class LoginLoading extends AuthState {}
class LoginSuccess extends AuthState {
  final AuthLogin authLogin;

  LoginSuccess(this.authLogin);
}
class LoginError extends AuthState {
  final String error;

  LoginError(this.error);
}





