import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/auth_repository.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthRepository authRepository;

  AuthBloc({required this.authRepository}) : super(AuthInitial()) {
    on<LoginEvent>(_onLoginEvent);
    on<RegisterEvent>(_onRegisterEvent);
    on<GoogleSignInEvent>(_onGoogleSignInEvent);
    on<LogoutEvent>(_onLogoutEvent);
    on<CheckAuthStatusEvent>(_onCheckAuthStatusEvent);
    on<ForgotPasswordEvent>(_onForgotPasswordEvent);
    on<ResetPasswordEvent>(_onResetPasswordEvent);
    on<VerifyResetTokenEvent>(_onVerifyResetTokenEvent);
  }

  Future<void> _onLoginEvent(LoginEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final authResponse = await authRepository.login(
        email: event.email,
        password: event.password,
      );
      emit(AuthSuccess(
        token: authResponse.accessToken,
        user: authResponse.user,
      ));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onRegisterEvent(RegisterEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    try {
      final authResponse = await authRepository.register(
        name: event.name,
        email: event.email,
        password: event.password,
        confirmPassword: event.confirmPassword,
      );
      emit(AuthSuccess(
        token: authResponse.accessToken,
        user: authResponse.user,
      ));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onGoogleSignInEvent(GoogleSignInEvent event, Emitter<AuthState> emit) async {
    emit(AuthGoogleLoading());
    try {
      final authResponse = await authRepository.googleSignIn();
      emit(AuthSuccess(
        token: authResponse.accessToken,
        user: authResponse.user,
      ));
    } catch (e) {
      emit(AuthFailure(e.toString()));
    }
  }

  Future<void> _onLogoutEvent(LogoutEvent event, Emitter<AuthState> emit) async {
    await authRepository.logout();
    emit(AuthInitial());
  }

  Future<void> _onCheckAuthStatusEvent(CheckAuthStatusEvent event, Emitter<AuthState> emit) async {
    try {
      final token = await authRepository.getToken();
      final user = await authRepository.getUser();
      if (token != null && user != null) {
        emit(AuthSuccess(token: token, user: user));
      } else {
        emit(AuthInitial());
      }
    } catch (e) {
      emit(AuthInitial());
    }
  }

  Future<void> _onForgotPasswordEvent(ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(ForgotPasswordLoading());
    try {
      final response = await authRepository.forgotPassword(email: event.email);
      if (response.success) {
        emit(ForgotPasswordSuccess(response.message));
      } else {
        emit(ForgotPasswordFailure(response.message));
      }
    } catch (e) {
      emit(ForgotPasswordFailure(e.toString()));
    }
  }

  Future<void> _onResetPasswordEvent(ResetPasswordEvent event, Emitter<AuthState> emit) async {
    emit(ResetPasswordLoading());
    try {
      final response = await authRepository.resetPassword(
        token: event.token,
        newPassword: event.newPassword,
        confirmPassword: event.confirmPassword,
      );
      if (response.success) {
        emit(ResetPasswordSuccess(response.message));
      } else {
        emit(ResetPasswordFailure(response.message));
      }
    } catch (e) {
      emit(ResetPasswordFailure(e.toString()));
    }
  }

  Future<void> _onVerifyResetTokenEvent(VerifyResetTokenEvent event, Emitter<AuthState> emit) async {
    try {
      final isValid = await authRepository.verifyResetToken(event.token);
      if (isValid) {
        emit(ResetTokenValid(event.token));
      } else {
        emit(ResetTokenInvalid('Invalid or expired reset token'));
      }
    } catch (e) {
      emit(ResetTokenInvalid('Error verifying token: $e'));
    }
  }
}