import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class VolumeControlWidget extends StatelessWidget {
  final double volume;
  final ValueChanged<double>? onVolumeChanged;

  const VolumeControlWidget({
    Key? key,
    required this.volume,
    this.onVolumeChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 70.w,
      padding: EdgeInsets.symmetric(horizontal: 4.w),
      child: Row(
        children: [
          CustomIconWidget(
            iconName: volume == 0
                ? 'volume_off'
                : volume < 0.5
                    ? 'volume_down'
                    : 'volume_up',
            color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
            size: 20,
          ),
          SizedBox(width: 3.w),
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: 3,
                thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6),
                overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
                activeTrackColor: AppTheme.lightTheme.colorScheme.primary,
                inactiveTrackColor: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
                thumbColor: AppTheme.lightTheme.colorScheme.primary,
                overlayColor: AppTheme.lightTheme.colorScheme.primary
                    .withValues(alpha: 0.2),
              ),
              child: Slider(
                value: volume.clamp(0.0, 1.0),
                onChanged: onVolumeChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
