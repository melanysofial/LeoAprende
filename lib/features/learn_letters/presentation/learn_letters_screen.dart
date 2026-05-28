import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class LearnLettersScreen extends StatelessWidget {
  const LearnLettersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Aprender Letras',
      message: 'Escucha y repite letras.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.abc_rounded,
          label: 'Empezar',
          onTap: () {},
        ),
      ),
    );
  }
}
