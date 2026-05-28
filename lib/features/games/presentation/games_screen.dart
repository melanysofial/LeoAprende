import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class GamesScreen extends StatelessWidget {
  const GamesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Juegos',
      message: 'Juega y practica.',
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          LargeIconButton(
            icon: Icons.extension_rounded,
            label: 'Memoria',
            onTap: () {},
          ),
          LargeIconButton(
            icon: Icons.touch_app_rounded,
            label: 'Toca',
            onTap: () {},
          ),
          LargeIconButton(
            icon: Icons.emoji_events_rounded,
            label: 'Resultados',
            onTap: () => context.go(Routes.results),
          ),
          LargeIconButton(
            icon: Icons.flag_rounded,
            label: 'Reto',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
