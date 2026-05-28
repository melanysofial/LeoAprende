import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/app_providers.dart';
import '../providers/audio_providers.dart';

class AudioAutoPrompt extends ConsumerStatefulWidget {
  const AudioAutoPrompt({super.key, required this.message, required this.child});

  final String message;
  final Widget child;

  @override
  ConsumerState<AudioAutoPrompt> createState() => _AudioAutoPromptState();
}

class _AudioAutoPromptState extends ConsumerState<AudioAutoPrompt> {
  bool _played = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_played) return;

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final enabled = ref.read(audioEnabledProvider);
      if (enabled) {
        ref.read(audioServiceProvider).speak(widget.message);
      }
    });

    _played = true;
  }

  @override
  Widget build(BuildContext context) {
    return widget.child;
  }
}
