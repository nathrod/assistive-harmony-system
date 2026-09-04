import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../controllers/harmony_controller.dart';
import '../../../core/constants/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<HarmonyController>();
    final fields = controller.fields;

    return Scaffold(
      appBar: AppBar(
        title: const Text(AppConstants.appName),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu, size: 22),
            onPressed: () {
              // fase 2
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 28),
            child: Text(
              'Selecione o\nCampo Harmônico',
              style: Theme.of(context).textTheme.displaySmall,
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFF2F2F2),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  itemCount: fields.length,
                  separatorBuilder: (_, __) => const Divider(
                    height: 1,
                    indent: 56,
                    endIndent: 16,
                  ),
                  itemBuilder: (context, index) {
                    final field = fields[index];
                    return ListTile(
                      leading: const Icon(
                        Icons.play_arrow_outlined,
                        size: 20,
                        color: Colors.black54,
                      ),
                      title: Text(
                        field.name,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      trailing: const Icon(
                        Icons.chevron_right,
                        size: 18,
                        color: Colors.black38,
                      ),
                      onTap: () {
                        controller.selectField(field);
                        context.go(AppConstants.routeHarmony);
                      },
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
