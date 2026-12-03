import 'package:go_router/go_router.dart';
import '../../features/harmony/screens/home_screen.dart';
import '../../features/harmony/screens/harmony_screen.dart';
import '../../features/harmony/screens/tempo_screen.dart';
import '../../features/shapes/screens/chord_shapes_screen.dart';
import '../../features/shapes/screens/shape_details_screen.dart';
import 'app_constants.dart';
import '../../features/shapes/screens/create_shape_screen.dart';
import '../../features/login/screens/login_screen.dart';
import '../../features/login/screens/register_screen.dart';
import '../widgets/auth_guard.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: AppConstants.routeHome,
  routes: [
    GoRoute(
      path: AppConstants.routeHome,
      name: 'home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: AppConstants.routeHarmony,
      name: 'harmony',
      builder: (context, state) => const HarmonyScreen(),
    ),
    GoRoute(
      path: AppConstants.routeTimer,
      name: 'timer',
      builder: (context, state) => const TempoScreen(),
    ),
    GoRoute(
      path: AppConstants.routeChordShapes,
      name: 'chordShapes',
      builder: (context, state) {
        final chordName =
            state.pathParameters['chord']!;

        return ChordShapesScreen(
          chordName: chordName,
        );
      },
    ),
    GoRoute(
      path:
          AppConstants.routeShapeDetails,
      name: 'shapeDetails',
      builder: (context, state) {
        final shapeId =
            state.pathParameters['id']!;

        return ShapeDetailsScreen(
          shapeId: shapeId,
        );
      },
    ),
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
    GoRoute(
      path: AppConstants.routeLogin,
      name: 'login',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: AppConstants.routeRegister,
      name: 'register',
      builder: (context, state) => const RegisterScreen(),
    ),
  ],
);
