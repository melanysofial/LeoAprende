import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class VoiceRecognitionScreen extends StatelessWidget {
  const VoiceRecognitionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Reconocimiento de Voz',
      message: 'Di la palabra en voz alta.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.mic_rounded,
          label: 'Hablar',
          onTap: () {},
        ),
      ),
    );
  }
}
