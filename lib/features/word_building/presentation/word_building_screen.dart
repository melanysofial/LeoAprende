import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class WordBuildingScreen extends StatelessWidget {
  const WordBuildingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Construccion de Palabras',
      message: 'Une letras y crea palabras.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.spellcheck_rounded,
          label: 'Empezar',
          onTap: () {},
        ),
      ),
    );
  }
}
