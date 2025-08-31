import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_icon_widget.dart';
import './widgets/lyrics_content_widget.dart';
import './widgets/lyrics_header_widget.dart';
import './widgets/lyrics_playback_controls_widget.dart';

class LyricsDisplayScreen extends StatefulWidget {
  const LyricsDisplayScreen({Key? key}) : super(key: key);

  @override
  State<LyricsDisplayScreen> createState() => _LyricsDisplayScreenState();
}

class _LyricsDisplayScreenState extends State<LyricsDisplayScreen>
    with TickerProviderStateMixin {
  late AnimationController _slideController;
  late AnimationController _fadeController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // Song data from navigation arguments
  Map<String, dynamic> _songData = {};

  // Lyrics state
  final ScrollController _scrollController = ScrollController();
  double _textSize = 16.0;
  bool _isAutoScrollEnabled = true;
  bool _showControls = true;
  int _currentVerseIndex = 0;
  List<String> _lyricsVerses = [];

  // Player state
  bool _isPlaying = false;
  Duration _currentPosition = const Duration(minutes: 1, seconds: 23);
  Duration _totalDuration = const Duration(minutes: 4, seconds: 32);

  // Preferences
  static const String _textSizeKey = 'lyrics_text_size';
  static const double _minTextSize = 12.0;
  static const double _maxTextSize = 24.0;

  @override
  void initState() {
    super.initState();
    _initializeAnimations();
    _loadPreferences();

    // Get song data from arguments after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadSongData();
    });
  }

  void _initializeAnimations() {
    _slideController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _fadeController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0.0, 1.0),
      end: Offset.zero,
    ).animate(CurvedAnimation(
      parent: _slideController,
      curve: Curves.easeOutCubic,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    ));

    // Start animations
    _slideController.forward();
    _fadeController.forward();
  }

  void _loadSongData() {
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (args != null) {
      setState(() {
        _songData = args;
        _parseLyrics();
      });
    } else {
      // Fallback mock data
      setState(() {
        _songData = {
          "title": "Amazing Grace",
          "artist": "Chris Tomlin",
          "lyrics": """Amazing grace! How sweet the sound
That saved a wretch like me!
I once was lost, but now am found;
Was blind, but now I see.

'Twas grace that taught my heart to fear,
And grace my fears relieved;
How precious did that grace appear
The hour I first believed.

Through many dangers, toils, and snares,
I have already come;
'Tis grace hath brought me safe thus far,
And grace will lead me home.""",
        };
        _parseLyrics();
      });
    }
  }

  void _parseLyrics() {
    final lyrics = _songData["lyrics"] as String? ?? "";
    _lyricsVerses =
        lyrics.split('\n\n').where((verse) => verse.trim().isNotEmpty).toList();
  }

  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _textSize = prefs.getDouble(_textSizeKey) ?? 16.0;
    });
  }

  Future<void> _saveTextSize(double size) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_textSizeKey, size);
  }

  @override
  void dispose() {
    _slideController.dispose();
    _fadeController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black.withValues(alpha: 0.5),
      body: GestureDetector(
        onTap: _toggleControlsVisibility,
        onVerticalDragEnd: (details) {
          if (details.primaryVelocity! > 0) {
            _dismissLyrics();
          }
        },
        child: SlideTransition(
          position: _slideAnimation,
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: Container(
              margin: EdgeInsets.only(top: 10.h),
              decoration: BoxDecoration(
                color: Theme.of(context).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(20),
                ),
              ),
              child: Column(
                children: [
                  // Header with drag indicator
                  _buildDragIndicator(),

                  // Lyrics header
                  LyricsHeaderWidget(
                    title: _songData["title"] as String? ?? "",
                    artist: _songData["artist"] as String? ?? "",
                    onClose: _dismissLyrics,
                    onShare: _shareLyrics,
                  ),

                  // Lyrics content
                  Expanded(
                    child: GestureDetector(
                      onScaleStart: (_) => _handleScaleStart(),
                      onScaleUpdate: (details) => _handleScaleUpdate(details),
                      onDoubleTap: _toggleAutoScroll,
                      onLongPress: _enableTextSelection,
                      child: LyricsContentWidget(
                        verses: _lyricsVerses,
                        currentVerseIndex: _currentVerseIndex,
                        textSize: _textSize,
                        scrollController: _scrollController,
                        isAutoScrollEnabled: _isAutoScrollEnabled,
                        onVerseHighlight: _onVerseHighlight,
                      ),
                    ),
                  ),

                  // Bottom playback controls
                  AnimatedOpacity(
                    opacity: _showControls ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 300),
                    child: LyricsPlaybackControlsWidget(
                      isPlaying: _isPlaying,
                      onPlayPause: _togglePlayPause,
                      onPrevious: _playPrevious,
                      onNext: _playNext,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDragIndicator() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 1.h),
      child: Center(
        child: Container(
          width: 10.w,
          height: 0.5.h,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.outline.withValues(alpha: 0.3),
            borderRadius: BorderRadius.circular(2),
          ),
        ),
      ),
    );
  }

  void _handleScaleStart() {
    setState(() {
      _isAutoScrollEnabled = false;
    });
  }

  void _handleScaleUpdate(ScaleUpdateDetails details) {
    if (details.scale != 1.0) {
      final newSize =
          (_textSize * details.scale).clamp(_minTextSize, _maxTextSize);

      if (newSize != _textSize) {
        setState(() {
          _textSize = newSize;
        });
        _saveTextSize(_textSize);

        // Haptic feedback for text size change
        HapticFeedback.selectionClick();
      }
    }
  }

  void _toggleAutoScroll() {
    setState(() {
      _isAutoScrollEnabled = !_isAutoScrollEnabled;
    });

    if (_isAutoScrollEnabled) {
      _scrollToCurrentVerse();
    }

    HapticFeedback.lightImpact();
  }

  void _enableTextSelection() {
    HapticFeedback.mediumImpact();

    showModalBottomSheet(
      context: context,
      backgroundColor: Theme.of(context).colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: CustomIconWidget(
                iconName: 'content_copy',
                color: Theme.of(context).colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Copy Lyrics',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                _copyLyrics();
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: Theme.of(context).colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Share Lyrics',
                style: Theme.of(context).textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                _shareLyrics();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _copyLyrics() {
    final lyrics = _songData["lyrics"] as String? ?? "";
    Clipboard.setData(ClipboardData(text: lyrics));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Lyrics copied to clipboard'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareLyrics() {
    final title = _songData["title"] as String? ?? "";
    final artist = _songData["artist"] as String? ?? "";
    final lyrics = _songData["lyrics"] as String? ?? "";

    final shareText = "$title by $artist\n\n$lyrics";

    // This would use the platform's native sharing functionality
    // For now, copy to clipboard as fallback
    Clipboard.setData(ClipboardData(text: shareText));

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Lyrics ready to share (copied to clipboard)'),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _toggleControlsVisibility() {
    setState(() {
      _showControls = !_showControls;
    });
  }

  void _onVerseHighlight(int verseIndex) {
    setState(() {
      _currentVerseIndex = verseIndex;
    });

    if (_isAutoScrollEnabled) {
      _scrollToCurrentVerse();
    }

    // Haptic feedback for verse change
    HapticFeedback.selectionClick();
  }

  void _scrollToCurrentVerse() {
    if (_scrollController.hasClients && _lyricsVerses.isNotEmpty) {
      final targetOffset =
          _currentVerseIndex * 100.0; // Approximate verse height

      _scrollController.animateTo(
        targetOffset.clamp(0.0, _scrollController.position.maxScrollExtent),
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeOutCubic,
      );
    }
  }

  void _dismissLyrics() {
    _slideController.reverse().then((_) {
      Navigator.of(context).pop();
    });
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
    HapticFeedback.lightImpact();
  }

  void _playPrevious() {
    HapticFeedback.lightImpact();
    // Implement previous song logic
  }

  void _playNext() {
    HapticFeedback.lightImpact();
    // Implement next song logic
  }
}
