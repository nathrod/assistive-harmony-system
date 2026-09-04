import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'app.dart';
import 'features/harmony/controllers/harmony_controller.dart';
import 'features/harmony/data/audio_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final audioService = AudioService();
  await audioService.init();

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => HarmonyController(audioService),
        ),
      ],
      child: const HarmonyApp(),
    ),
  );
}
