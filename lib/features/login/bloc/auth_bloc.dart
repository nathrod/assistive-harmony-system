import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart' show User, FirebaseAuthException;
import 'package:flutter_bloc/flutter_bloc.dart';

import '../data/auth_provider.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final AuthProvider _authProvider;

  late final StreamSubscription<User?> _authSubscription;

  AuthBloc({
    required AuthProvider authProvider,
  })  : _authProvider = authProvider,
        super(const AuthState()) {
    on<AuthUserChanged>(_onUserChanged);
    on<AuthLoginRequested>(_onLoginRequested);
    on<AuthRegisterRequested>(_onRegisterRequested);
    on<AuthLogoutRequested>(_onLogoutRequested);
    on<AuthPasswordResetRequested>(_onPasswordResetRequested);

    _authSubscription = _authProvider.authStateChanges.listen(
      (user) {
        if (!isClosed) {
          add(AuthUserChanged(user));
        }
      },
    );
  }

  // Atualiza o estado da sessão.
  void _onUserChanged(
    AuthUserChanged event,
    Emitter<AuthState> emit,
  ) {
    emit(
      state.copyWith(
        status: event.user != null
            ? AuthStatus.authenticated
            : AuthStatus.unauthenticated,
        user: event.user,
        clearUser: event.user == null,
      ),
    );
  }

  // Login.
  Future<void> _onLoginRequested(
    AuthLoginRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _execute(
      emit,
      () async {
        await _authProvider.login(
          email: event.email,
          password: event.password,
        );
      },
    );
  }

  // Cadastro.
  Future<void> _onRegisterRequested(
    AuthRegisterRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _execute(
      emit,
      () async {
        await _authProvider.register(
          email: event.email,
          password: event.password,
        );
      },
    );
  }

  // Logout.
  Future<void> _onLogoutRequested(
    AuthLogoutRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _execute(
      emit,
      () => _authProvider.logout(),
    );
  }

  // Recuperação de senha.
  Future<void> _onPasswordResetRequested(
    AuthPasswordResetRequested event,
    Emitter<AuthState> emit,
  ) async {
    await _execute(
      emit,
      () => _authProvider.resetPassword(
        email: event.email,
      ),
      successMessage:
          'Se o e-mail estiver cadastrado, você receberá '
          'as instruções para recuperar sua senha.',
    );
  }

  // Centraliza o carregamento e o tratamento de erros.
  Future<void> _execute(
    Emitter<AuthState> emit,
    Future<void> Function() action, {
    String? successMessage,
  }) async {
    if (state.isLoading) return;

    emit(state.copyWith(isLoading: true));

    try {
      await action();

      emit(
        state.copyWith(
          isLoading: false,
          successMessage: successMessage,
        ),
      );
    } on FirebaseAuthException catch (error) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: _getErrorMessage(error.code),
        ),
      );
    } catch (_) {
      emit(
        state.copyWith(
          isLoading: false,
          errorMessage: 'Ocorreu um erro inesperado.',
        ),
      );
    }
  }

  // Converte os erros do Firebase em mensagens para o usuário.
  String _getErrorMessage(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Informe um e-mail válido.';

      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
      case 'invalid-login-credentials':
        return 'E-mail ou senha incorretos.';

      case 'email-already-in-use':
        return 'Este e-mail já está cadastrado.';

      case 'weak-password':
        return 'Escolha uma senha mais forte.';

      case 'user-disabled':
        return 'Esta conta foi desativada.';

      case 'too-many-requests':
        return 'Muitas tentativas. Tente novamente mais tarde.';

      case 'network-request-failed':
        return 'Verifique sua conexão com a internet.';

      case 'operation-not-allowed':
        return 'Este método de autenticação não está disponível.';

      default:
        return 'Não foi possível concluir a operação.';
    }
  }

  @override
  Future<void> close() async {
    await _authSubscription.cancel();
    await super.close();
  }
}