import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class ResultsScreen extends StatelessWidget {
  const ResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Resultados',
      message: 'Mira tu progreso.',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LargeIconButton(
            icon: Icons.star_rounded,
            label: 'Logros',
            onTap: () {},
          ),
          const SizedBox(height: 16),
          LargeIconButton(
            icon: Icons.timeline_rounded,
            label: 'Progreso',
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
