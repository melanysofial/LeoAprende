import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class LearnScreen extends StatelessWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Aprender',
      message: 'Aprende letras, silabas y palabras.',
      child: ListView(
        children: [
          LargeIconButton(
            icon: Icons.abc_rounded,
            label: 'Letras',
            onTap: () => context.go(Routes.letters),
          ),
          const SizedBox(height: 16),
          LargeIconButton(
            icon: Icons.auto_awesome_rounded,
            label: 'Silabas',
            onTap: () => context.go(Routes.syllables),
          ),
          const SizedBox(height: 16),
          LargeIconButton(
            icon: Icons.spellcheck_rounded,
            label: 'Palabras',
            onTap: () => context.go(Routes.words),
          ),
          const SizedBox(height: 16),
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
