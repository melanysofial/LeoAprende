import 'package:flutter/material.dart';

import '../../../widgets/audio_auto_prompt.dart';
import '../../../widgets/large_icon_button.dart';
import '../../../core/responsive/ui_scaler.dart';

class PracticeScreen extends StatelessWidget {
  const PracticeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final scale = UiScaler.scale(context);

    return AudioAutoPrompt(
      message: 'Practica con juegos.',
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(20 * scale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Practica', style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 12),
              Expanded(
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16 * scale,
                  mainAxisSpacing: 16 * scale,
                  children: [
                    LargeIconButton(
                      icon: Icons.hearing_rounded,
                      label: 'Escucha',
                      onTap: () {},
                    ),
                    LargeIconButton(
                      icon: Icons.mic_rounded,
                      label: 'Repite',
                      onTap: () {},
                    ),
                    LargeIconButton(
                      icon: Icons.touch_app_rounded,
                      label: 'Toca',
                      onTap: () {},
                    ),
                    LargeIconButton(
                      icon: Icons.extension_rounded,
                      label: 'Juego',
                      onTap: () {},
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
