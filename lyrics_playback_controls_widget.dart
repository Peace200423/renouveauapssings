import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_icon_widget.dart';

class LyricsPlaybackControlsWidget extends StatelessWidget {
  final bool isPlaying;
  final VoidCallback onPlayPause;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  const LyricsPlaybackControlsWidget({
    Key? key,
    required this.isPlaying,
    required this.onPlayPause,
    required this.onPrevious,
    required this.onNext,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(16),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            // Previous button
            _buildControlButton(
              iconName: 'skip_previous',
              onTap: onPrevious,
              size: 32,
            ),

            // Play/Pause button
            _buildPlayPauseButton(),

            // Next button
            _buildControlButton(
              iconName: 'skip_next',
              onTap: onNext,
              size: 32,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required String iconName,
    required VoidCallback onTap,
    required double size,
  }) {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(3.w),
          child: CustomIconWidget(
            iconName: iconName,
            color: Theme.of(context).colorScheme.onSurface,
            size: size,
          ),
        ),
      ),
    );
  }

  Widget _buildPlayPauseButton() {
    return Builder(
      builder: (context) => GestureDetector(
        onTap: onPlayPause,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.3),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: CustomIconWidget(
            iconName: isPlaying ? 'pause' : 'play_arrow',
            color: Theme.of(context).colorScheme.onPrimary,
            size: 28,
          ),
        ),
      ),
    );
  }
}
