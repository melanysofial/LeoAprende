import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Leo+ Aprende Espanol',
      message: 'Bienvenido. Toca para entrar.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.play_circle_fill_rounded,
          label: 'Entrar',
          onTap: () => context.go(Routes.login),
        ),
      ),
    );
  }
}
