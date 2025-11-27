import 'package:equatable/equatable.dart';
import '../../domain/models/user_model.dart';

abstract class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object> get props => [];
}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String token;
  final User user;

  const AuthSuccess({required this.token, required this.user});

  @override
  List<Object> get props => [token, user];
}

class AuthFailure extends AuthState {
  final String message;

  const AuthFailure(this.message);

  @override
  List<Object> get props => [message];
}

class AuthGoogleLoading extends AuthState {}

class ForgotPasswordLoading extends AuthState {}

class ForgotPasswordSuccess extends AuthState {
  final String message;

  const ForgotPasswordSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class ForgotPasswordFailure extends AuthState {
  final String message;

  const ForgotPasswordFailure(this.message);

  @override
  List<Object> get props => [message];
}

class ResetPasswordLoading extends AuthState {}

class ResetPasswordSuccess extends AuthState {
  final String message;

  const ResetPasswordSuccess(this.message);

  @override
  List<Object> get props => [message];
}

class ResetPasswordFailure extends AuthState {
  final String message;

  const ResetPasswordFailure(this.message);

  @override
  List<Object> get props => [message];
}

class ResetTokenValid extends AuthState {
  final String token;

  const ResetTokenValid(this.token);

  @override
  List<Object> get props => [token];
}

class ResetTokenInvalid extends AuthState {
  final String message;

  const ResetTokenInvalid(this.message);

  @override
  List<Object> get props => [message];
}