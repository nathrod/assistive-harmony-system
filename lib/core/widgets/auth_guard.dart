import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/login/bloc/auth_bloc.dart';
import '../../features/login/bloc/auth_state.dart';
import '../constants/app_constants.dart';

class AuthGuard extends StatelessWidget {
  final Widget child;

  const AuthGuard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (previous, current) =>
          previous.status != current.status,

      builder: (context, state) {
        if (state.status == AuthStatus.initial) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (state.status == AuthStatus.authenticated) {
          return child;
        }

        final theme = Theme.of(context);

        return Scaffold(
          appBar: AppBar(
            title: const Text('Acesso restrito'),
          ),

          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.lock_outline,
                      size: 64,
                      color: theme.colorScheme.primary,
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Autenticação necessária',
                      style: theme.textTheme.titleLarge,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      'Entre na sua conta para acessar '
                      'esta funcionalidade.',
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 28),

                    FilledButton(
                      onPressed: () {
                        context.go(AppConstants.routeLogin);
                      },
                      child: const Text('Fazer login'),
                    ),

                    const SizedBox(height: 12),

                    TextButton(
                      onPressed: () {
                        if (context.canPop()) {
                          context.pop();
                        } else {
                          context.go(AppConstants.routeHome);
                        }
                      },
                      child: const Text('Voltar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}