import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Perfil',
      message: 'Tu progreso y ajustes.',
      child: ListView(
        children: [
          LargeIconButton(
            icon: Icons.emoji_events_rounded,
            label: 'Resultados',
            onTap: () => context.go(Routes.results),
          ),
          const SizedBox(height: 16),
          LargeIconButton(
            icon: Icons.wifi_off_rounded,
            label: 'Offline',
            onTap: () => context.go(Routes.offline),
          ),
        ],
      ),
    );
  }
}
