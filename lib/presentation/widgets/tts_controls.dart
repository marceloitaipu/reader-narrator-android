import 'package:flutter/material.dart';

/// TTS controls widget
class TtsControls extends StatelessWidget {
  final double speechRate;
  final double pitch;
  final double minSpeechRate;
  final double maxSpeechRate;
  final double minPitch;
  final double maxPitch;
  final ValueChanged<double> onSpeechRateChanged;
  final ValueChanged<double> onPitchChanged;
  final VoidCallback? onSpeechRateChangeEnd;
  final VoidCallback? onPitchChangeEnd;

  const TtsControls({
    super.key,
    required this.speechRate,
    required this.pitch,
    required this.minSpeechRate,
    required this.maxSpeechRate,
    required this.minPitch,
    required this.maxPitch,
    required this.onSpeechRateChanged,
    required this.onPitchChanged,
    this.onSpeechRateChangeEnd,
    this.onPitchChangeEnd,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            const Text('Velocidade'),
            Expanded(
              child: Slider(
                value: speechRate,
                min: minSpeechRate,
                max: maxSpeechRate,
                divisions: 12,
                label: speechRate.toStringAsFixed(2),
                onChanged: onSpeechRateChanged,
                onChangeEnd: (_) => onSpeechRateChangeEnd?.call(),
              ),
            ),
          ],
        ),
        Row(
          children: [
            const Text('Tom'),
            Expanded(
              child: Slider(
                value: pitch,
                min: minPitch,
                max: maxPitch,
                divisions: 14,
                label: pitch.toStringAsFixed(2),
                onChanged: onPitchChanged,
                onChangeEnd: (_) => onPitchChangeEnd?.call(),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
