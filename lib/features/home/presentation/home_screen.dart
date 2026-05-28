import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../routes/app_router.dart';
import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Inicio',
      message: 'Bienvenido. Elige una opcion.',
      child: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        children: [
          LargeIconButton(
            icon: Icons.dashboard_rounded,
            label: 'Dashboard',
            onTap: () => context.go(Routes.dashboard),
          ),
          LargeIconButton(
            icon: Icons.menu_book_rounded,
            label: 'Aprender',
            onTap: () => context.go(Routes.learn),
          ),
          LargeIconButton(
            icon: Icons.sports_esports_rounded,
            label: 'Juegos',
            onTap: () => context.go(Routes.games),
          ),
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
