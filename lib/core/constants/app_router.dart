import 'package:go_router/go_router.dart';
import '../../features/harmony/screens/home_screen.dart';
import '../../features/harmony/screens/harmony_screen.dart';
import 'app_constants.dart';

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
  ],
);
