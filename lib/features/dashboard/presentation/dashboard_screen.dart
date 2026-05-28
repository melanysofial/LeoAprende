import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Dashboard',
      message: 'Elige una actividad.',
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          LargeIconButton(
            icon: Icons.abc_rounded,
            label: 'Letras',
            onTap: () => context.go(Routes.letters),
          ),
          LargeIconButton(
            icon: Icons.auto_awesome_rounded,
            label: 'Silabas',
            onTap: () => context.go(Routes.syllables),
          ),
          LargeIconButton(
            icon: Icons.spellcheck_rounded,
            label: 'Palabras',
            onTap: () => context.go(Routes.words),
          ),
          LargeIconButton(
            icon: Icons.mic_rounded,
            label: 'Voz',
            onTap: () => context.go(Routes.voice),
          ),
        ],
      ),
    );
  }
}
