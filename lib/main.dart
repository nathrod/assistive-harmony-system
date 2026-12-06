import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:firebase_core/firebase_core.dart';

import 'app.dart';
import 'firebase_options.dart';

import 'features/harmony/bloc/harmony_bloc.dart';
import 'features/harmony/bloc/harmony_event.dart';
import 'features/harmony/data/audio_service.dart';
import 'features/harmony/data/harmonic_field_provider.dart';

import 'features/shapes/bloc/shapes_bloc.dart';
import 'features/shapes/data/shape_provider.dart';

import 'features/login/bloc/auth_bloc.dart';
import 'features/login/data/auth_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  final audioService = AudioService();
  await audioService.init();

  final harmonicFieldProvider = HarmonicFieldProvider();
  final shapeProvider = ShapeProvider();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<HarmonyBloc>(
          create: (_) => HarmonyBloc(
            harmonicFieldProvider: harmonicFieldProvider,
            audioService: audioService,
          )..add(const LoadHarmonyFields()),
        ),
        BlocProvider<AuthBloc>(
          lazy: false,
          create: (_) => AuthBloc(
            authProvider: AuthProvider(),
          ),
        ),
        BlocProvider<ShapesBloc>(
          create: (context) => ShapesBloc(
            shapeProvider: shapeProvider,
            authBloc: context.read<AuthBloc>(),
            audioService: audioService,
          ),
        ),
      ],
      child: const HarmonyApp(),
    ),
  );
}
