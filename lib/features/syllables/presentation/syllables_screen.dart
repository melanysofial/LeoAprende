import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class SyllablesScreen extends StatelessWidget {
  const SyllablesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Silabas',
      message: 'Forma silabas con sonido.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.auto_awesome_rounded,
          label: 'Empezar',
          onTap: () {},
        ),
      ),
    );
  }
}
