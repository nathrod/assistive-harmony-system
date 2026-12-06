import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/harmony/screens/home_screen.dart';
import '../../features/harmony/screens/harmony_screen.dart';
import '../../features/harmony/screens/tempo_screen.dart';
import '../../features/login/bloc/auth_bloc.dart';
import '../../features/login/screens/login_screen.dart';
import '../../features/login/screens/register_screen.dart';
import '../../features/shapes/models/guitar_shape.dart';
import '../../features/shapes/screens/chord_shapes_screen.dart';
import '../../features/shapes/screens/create_shape_screen.dart';
import '../../features/shapes/screens/shape_details_screen.dart';
import '../widgets/auth_guard.dart';
import 'app_constants.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppConstants.routeHome,
  routes: [
    // Tela inicial.
    GoRoute(
      path: AppConstants.routeHome,
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),

    // Campo harmônico.
    GoRoute(
      path: AppConstants.routeHarmony,
      name: 'harmony',
      builder: (context, state) => const HarmonyScreen(),
    ),

    // Controle de tempo.
    GoRoute(
      path: AppConstants.routeTimer,
      name: 'timer',
      builder: (context, state) => const TempoScreen(),
    ),

    // Listagem de Shapes de um acorde.
    GoRoute(
      path: AppConstants.routeChordShapes,
      name: 'chordShapes',
      builder: (context, state) {
        final chordName = state.pathParameters['chord']!;

        return ChordShapesScreen(
          chordName: chordName,
        );
      },
    ),

    // Detalhes de uma Shape.
    GoRoute(
      path: AppConstants.routeShapeDetails,
      name: 'shapeDetails',
      builder: (context, state) {
        final shapeId = state.pathParameters['id']!;

        return ShapeDetailsScreen(
          shapeId: shapeId,
        );
      },
    ),

    // Criação de Shape — requer autenticação.
    GoRoute(
      path: AppConstants.routeCreateShape,
      name: 'createShape',
      builder: (context, state) {
        final chordName = state.pathParameters['chord']!;

        return AuthGuard(
          child: CreateShapeScreen(
            chordName: chordName,
          ),
        );
      },
    ),

    // Edição de Shape — exclusiva para o proprietário.
    GoRoute(
      path: AppConstants.routeEditShape,
      name: 'editShape',
      redirect: (context, state) {
        final shape = state.extra;
        final shapeId = state.pathParameters['id']!;

        // Redireciona para os detalhes caso a Shape
        // não tenha sido encaminhada corretamente.
        if (shape is! GuitarShape || shape.id != shapeId) {
          return context.namedLocation(
            'shapeDetails',
            pathParameters: {'id': shapeId},
          );
        }

        return null;
      },
      builder: (context, state) {
        final shape = state.extra as GuitarShape;

        return AuthGuard(
          child: Builder(
            builder: (context) {
              final userId = context.watch<AuthBloc>().state.user?.uid;

              // Verifica se o usuário autenticado
              // é proprietário da Shape.
              if (userId == null || shape.ownerId != userId) {
                return Scaffold(
                  appBar: AppBar(
                    title: const Text('Editar Shape'),
                  ),
                  body: const Center(
                    child: Text(
                      'Você não pode editar esta Shape.',
                    ),
                  ),
                );
              }

              // Reutiliza a tela de criação no modo de edição.
              return CreateShapeScreen(
                chordName: shape.chordName,
                shape: shape,
              );
            },
          ),
        );
      },
    ),

    // Login e perfil do usuário autenticado.
    GoRoute(
      path: AppConstants.routeLogin,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),

    // Cadastro de usuário.
    GoRoute(
      path: AppConstants.routeRegister,
      name: 'register',
      builder: (context, state) => const RegisterScreen(),
    ),
  ],
);
