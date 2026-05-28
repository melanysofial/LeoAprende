import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Ingreso',
      message: 'Toca para comenzar.',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          LargeIconButton(
            icon: Icons.person_rounded,
            label: 'Entrar',
            onTap: () => context.go(Routes.home),
          ),
          const SizedBox(height: 16),
          LargeIconButton(
            icon: Icons.wifi_off_rounded,
            label: 'Sin internet',
            onTap: () => context.go(Routes.offline),
          ),
        ],
      ),
    );
  }
}
