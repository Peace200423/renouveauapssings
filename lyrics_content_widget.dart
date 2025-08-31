import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

class LyricsContentWidget extends StatefulWidget {
  final List<String> verses;
  final int currentVerseIndex;
  final double textSize;
  final ScrollController scrollController;
  final bool isAutoScrollEnabled;
  final Function(int) onVerseHighlight;

  const LyricsContentWidget({
    Key? key,
    required this.verses,
    required this.currentVerseIndex,
    required this.textSize,
    required this.scrollController,
    required this.isAutoScrollEnabled,
    required this.onVerseHighlight,
  }) : super(key: key);

  @override
  State<LyricsContentWidget> createState() => _LyricsContentWidgetState();
}

class _LyricsContentWidgetState extends State<LyricsContentWidget> {
  @override
  Widget build(BuildContext context) {
    if (widget.verses.isEmpty) {
      return _buildNoLyricsView();
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 6.w),
      child: ListView.builder(
        controller: widget.scrollController,
        physics: widget.isAutoScrollEnabled
            ? const NeverScrollableScrollPhysics()
            : const BouncingScrollPhysics(),
        itemCount: widget.verses.length,
        itemBuilder: (context, index) {
          return _buildVerseWidget(index);
        },
      ),
    );
  }

  Widget _buildVerseWidget(int index) {
    final isCurrentVerse = index == widget.currentVerseIndex;
    final verse = widget.verses[index];

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
      margin: EdgeInsets.symmetric(vertical: 2.h),
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: isCurrentVerse
            ? Theme.of(context).colorScheme.primary.withValues(alpha: 0.05)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: isCurrentVerse
            ? Border.all(
                color: Theme.of(context)
                    .colorScheme
                    .primary
                    .withValues(alpha: 0.2),
                width: 1,
              )
            : null,
      ),
      child: GestureDetector(
        onTap: () => widget.onVerseHighlight(index),
        child: AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 300),
          style: TextStyle(
            fontSize: widget.textSize,
            height: 1.8,
            color: isCurrentVerse
                ? Theme.of(context).colorScheme.onSurface
                : Theme.of(context).colorScheme.onSurfaceVariant,
            fontWeight: isCurrentVerse ? FontWeight.w500 : FontWeight.w400,
          ),
          child: Text(
            verse,
            textAlign: TextAlign.center,
            style: TextStyle(
              letterSpacing: 0.3,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNoLyricsView() {
    return Container(
      padding: EdgeInsets.all(8.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.lyrics_outlined,
            size: 15.w,
            color: Theme.of(context)
                .colorScheme
                .onSurfaceVariant
                .withValues(alpha: 0.5),
          ),
          SizedBox(height: 3.h),
          Text(
            'No Lyrics Available',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w500,
                ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 1.h),
          Text(
            'Lyrics for this song are not available at the moment.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context)
                      .colorScheme
                      .onSurfaceVariant
                      .withValues(alpha: 0.8),
                ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
