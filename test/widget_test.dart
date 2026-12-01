import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:harmony/features/harmony/bloc/harmony_bloc.dart';
import 'package:harmony/features/harmony/bloc/harmony_event.dart';
import 'package:harmony/features/harmony/data/audio_service.dart';
import 'package:harmony/features/harmony/data/harmonic_field_provider.dart';
import 'package:harmony/features/harmony/screens/home_screen.dart';

void main() {
  testWidgets(
    'HomeScreen displays harmonic fields',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        BlocProvider(
          create: (_) => HarmonyBloc(
            harmonicFieldProvider: HarmonicFieldProvider(),
            audioService: AudioService(),
          )..add(const LoadHarmonyFields()),
          child: const MaterialApp(
            home: HomeScreen(),
          ),
        ),
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Campos Harmônicos'),
        findsOneWidget,
      );

      expect(
        find.byType(ListView),
        findsOneWidget,
      );

      expect(
        find.text('C Maior'),
        findsOneWidget,
      );
    },
  );
}
