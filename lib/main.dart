import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'features/harmony/controllers/harmony_controller.dart';
import 'features/harmony/data/audio_service.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'features/harmony/bloc/harmony_bloc.dart';
import 'features/harmony/bloc/harmony_event.dart';
import 'features/harmony/data/harmonic_field_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final audioService = AudioService();
  await audioService.init();

  final harmonicFieldProvider = HarmonicFieldProvider();

  runApp(
    // MultiProvider(
    //   providers: [
    //     ChangeNotifierProvider(
    //       create: (_) => HarmonyController(audioService),
    //     ),
    //   ],
    //   child: const HarmonyApp(),
    // ),
    BlocProvider(
      create: (_) => HarmonyBloc(
        harmonicFieldProvider: harmonicFieldProvider, audioService: audioService
      )..add(const LoadHarmonyFields()),
      child: ChangeNotifierProvider(
        create: (_) => HarmonyController(audioService),
        child: const HarmonyApp(),
      ),
    ),
  );
}
