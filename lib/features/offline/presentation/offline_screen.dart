import 'package:flutter/material.dart';

import '../../../widgets/feature_scaffold.dart';
import '../../../widgets/large_icon_button.dart';

class OfflineScreen extends StatelessWidget {
  const OfflineScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FeatureScaffold(
      title: 'Modo Offline',
      message: 'Puedes aprender sin internet.',
      child: Center(
        child: LargeIconButton(
          icon: Icons.offline_bolt_rounded,
          label: 'Continuar',
          onTap: () {},
        ),
      ),
    );
  }
}
