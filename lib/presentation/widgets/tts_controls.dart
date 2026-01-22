import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// TTS controls widget with modern design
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
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.primaryColor.withOpacity(0.05),
            AppTheme.secondaryColor.withOpacity(0.05),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppTheme.primaryColor.withOpacity(0.1),
          width: 1,
        ),
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildSliderControl(
            context,
            icon: Icons.speed_rounded,
            label: 'Velocidade',
            value: speechRate,
            min: minSpeechRate,
            max: maxSpeechRate,
            divisions: 12,
            onChanged: onSpeechRateChanged,
            onChangeEnd: (_) => onSpeechRateChangeEnd?.call(),
            color: AppTheme.accentColor,
          ),
          const SizedBox(height: 20),
          _buildSliderControl(
            context,
            icon: Icons.graphic_eq_rounded,
            label: 'Tom',
            value: pitch,
            min: minPitch,
            max: maxPitch,
            divisions: 14,
            onChanged: onPitchChanged,
            onChangeEnd: (_) => onPitchChangeEnd?.call(),
            color: AppTheme.secondaryColor,
          ),
        ],
      ),
    );
  }

  Widget _buildSliderControl(
    BuildContext context, {
    required IconData icon,
    required String label,
    required double value,
    required double min,
    required double max,
    required int divisions,
    required ValueChanged<double> onChanged,
    required ValueChanged<double> onChangeEnd,
    required Color color,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [color, color.withOpacity(0.7)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: Theme.of(context).colorScheme.onBackground,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Text(
                value.toStringAsFixed(2),
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: color,
            inactiveTrackColor: color.withOpacity(0.2),
            thumbColor: color,
            overlayColor: color.withOpacity(0.2),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 24),
            trackHeight: 6,
            valueIndicatorColor: color,
            valueIndicatorTextStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            label: value.toStringAsFixed(2),
            onChanged: onChanged,
            onChangeEnd: onChangeEnd,
          ),
        ),
      ],
    );
  }
}
