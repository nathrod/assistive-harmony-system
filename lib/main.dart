import 'package:flutter/material.dart';
import 'app.dart';
import 'features/harmony/data/audio_service.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/harmony/bloc/harmony_bloc.dart';
import 'features/harmony/bloc/harmony_event.dart';
import 'features/harmony/data/harmonic_field_provider.dart';

import 'features/shapes/bloc/shapes_bloc.dart';
import 'features/shapes/data/shape_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final audioService = AudioService();
  await audioService.init();

  final harmonicFieldProvider = HarmonicFieldProvider();
  final shapeProvider = ShapeProvider();

  runApp(
    MultiBlocProvider(
      providers:[
        BlocProvider(
          create: (_) => HarmonyBloc(
            harmonicFieldProvider: harmonicFieldProvider, audioService: audioService
          )..add(const LoadHarmonyFields()),
          child: const HarmonyApp(),
        ),
        BlocProvider(
          create: (_) => ShapesBloc(
            shapeProvider: shapeProvider,
          ),
        ),
      ],
      child: const HarmonyApp(),
    ),
  );
}
