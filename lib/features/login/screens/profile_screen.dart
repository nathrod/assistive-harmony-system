import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/widgets/app_bottom_navigation_bar.dart';
import '../bloc/auth_bloc.dart';
import '../bloc/auth_event.dart';
import '../bloc/auth_state.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage,

      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
            ),
          );
        }
      },

      builder: (context, state) {
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(
                      radius: 48,
                      child: Icon(
                        Icons.person_outline,
                        size: 48,
                        color: theme.colorScheme.primary,
                      ),
                    ),

                    const SizedBox(height: 24),

                    Text(
                      'Minha conta',
                      style: theme.textTheme.headlineMedium,
                    ),

                    const SizedBox(height: 12),

                    Text(
                      state.user?.email ?? '',
                      style: theme.textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                    ),

                    const SizedBox(height: 12),

                    const Row(
                      mainAxisAlignment:
                          MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.check_circle_outline,
                          size: 18,
                        ),
                        SizedBox(width: 6),
                        Text('Autenticado'),
                      ],
                    ),

                    const SizedBox(height: 40),

                    OutlinedButton.icon(
                      onPressed: state.isLoading
                          ? null
                          : () {
                              context.read<AuthBloc>().add(
                                const AuthLogoutRequested(),
                              );
                            },

                      icon: state.isLoading
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.logout),

                      label: Text(
                        state.isLoading
                            ? 'Saindo...'
                            : 'Sair da conta',
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          bottomNavigationBar:
              const AppBottomNavigationBar(
            currentItem: AppNavigationItem.login,
          ),
        );
      },
    );
  }
}