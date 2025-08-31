import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/album_artwork_widget.dart';
import './widgets/playback_controls_widget.dart';
import './widgets/progress_bar_widget.dart';
import './widgets/song_info_widget.dart';
import './widgets/volume_control_widget.dart';

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({Key? key}) : super(key: key);

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  // Mock data for current song
  final Map<String, dynamic> currentSong = {
    "id": 1,
    "title": "Amazing Grace",
    "artist": "Chris Tomlin",
    "album": "Worship Collection",
    "duration": "04:32",
    "imageUrl":
        "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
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

  // Player state
  bool _isPlaying = false;
  bool _isShuffleEnabled = false;
  String _repeatMode = 'off'; // 'off', 'all', 'one'
  Duration _currentPosition = const Duration(minutes: 1, seconds: 23);
  Duration _totalDuration = const Duration(minutes: 4, seconds: 32);
  double _volume = 0.7;
  bool _showLyrics = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              AppTheme.lightTheme.colorScheme.primary.withValues(alpha: 0.1),
              AppTheme.lightTheme.scaffoldBackgroundColor,
              AppTheme.lightTheme.scaffoldBackgroundColor,
            ],
          ),
        ),
        child: SafeArea(
          child: _showLyrics ? _buildLyricsView() : _buildPlayerView(),
        ),
      ),
    );
  }

  Widget _buildPlayerView() {
    return Column(
      children: [
        // Top navigation
        _buildTopNavigation(),
        SizedBox(height: 4.h),

        // Album artwork
        Expanded(
          flex: 3,
          child: Center(
            child: AlbumArtworkWidget(
              imageUrl: currentSong["imageUrl"] as String,
              onTap: () => _showArtworkOptions(),
            ),
          ),
        ),

        SizedBox(height: 4.h),

        // Song information
        SongInfoWidget(
          title: currentSong["title"] as String,
          artist: currentSong["artist"] as String,
        ),

        SizedBox(height: 3.h),

        // Progress bar
        ProgressBarWidget(
          currentPosition: _currentPosition,
          totalDuration: _totalDuration,
          onSeek: _onSeek,
        ),

        SizedBox(height: 4.h),

        // Playback controls
        PlaybackControlsWidget(
          isPlaying: _isPlaying,
          isShuffleEnabled: _isShuffleEnabled,
          repeatMode: _repeatMode,
          onPlayPause: _togglePlayPause,
          onPrevious: _playPrevious,
          onNext: _playNext,
          onShuffle: _toggleShuffle,
          onRepeat: _toggleRepeat,
        ),

        SizedBox(height: 3.h),

        // Volume control
        VolumeControlWidget(
          volume: _volume,
          onVolumeChanged: _onVolumeChanged,
        ),

        SizedBox(height: 2.h),

        // Lyrics button
        _buildLyricsButton(),

        SizedBox(height: 2.h),
      ],
    );
  }

  Widget _buildLyricsView() {
    return Column(
      children: [
        // Top navigation for lyrics
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () => setState(() => _showLyrics = false),
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  child: CustomIconWidget(
                    iconName: 'keyboard_arrow_down',
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                    size: 28,
                  ),
                ),
              ),
              Text(
                'Paroles',
                style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
              GestureDetector(
                onTap: () => _showMoreOptions(),
                child: Container(
                  padding: EdgeInsets.all(2.w),
                  child: CustomIconWidget(
                    iconName: 'more_vert',
                    color: AppTheme.lightTheme.colorScheme.onSurface,
                    size: 24,
                  ),
                ),
              ),
            ],
          ),
        ),

        // Song info in lyrics view
        Container(
          padding: EdgeInsets.symmetric(horizontal: 4.w),
          child: Column(
            children: [
              Text(
                currentSong["title"] as String,
                style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 0.5.h),
              Text(
                currentSong["artist"] as String,
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),

        SizedBox(height: 3.h),

        // Lyrics content
        Expanded(
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Text(
              currentSong["lyrics"] as String,
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                height: 1.8,
                fontSize: 16.sp,
              ),
              textAlign: TextAlign.center,
            ),
          ),
        ),

        // Mini player controls in lyrics view
        Container(
          padding: EdgeInsets.all(4.w),
          decoration: BoxDecoration(
            color: AppTheme.lightTheme.colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              GestureDetector(
                onTap: _playPrevious,
                child: CustomIconWidget(
                  iconName: 'skip_previous',
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                  size: 28,
                ),
              ),
              GestureDetector(
                onTap: _togglePlayPause,
                child: Container(
                  padding: EdgeInsets.all(3.w),
                  decoration: BoxDecoration(
                    color: AppTheme.lightTheme.colorScheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: CustomIconWidget(
                    iconName: _isPlaying ? 'pause' : 'play_arrow',
                    color: AppTheme.lightTheme.colorScheme.onPrimary,
                    size: 24,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _playNext,
                child: CustomIconWidget(
                  iconName: 'skip_next',
                  color: AppTheme.lightTheme.colorScheme.onSurface,
                  size: 28,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTopNavigation() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(2.w),
              child: CustomIconWidget(
                iconName: 'keyboard_arrow_down',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 28,
              ),
            ),
          ),
          Column(
            children: [
              Text(
                'EN COURS DE LECTURE',
                style: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 0.5.h),
              Text(
                currentSong["album"] as String,
                style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
                  color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
          GestureDetector(
            onTap: () => _showMoreOptions(),
            child: Container(
              padding: EdgeInsets.all(2.w),
              child: CustomIconWidget(
                iconName: 'more_vert',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLyricsButton() {
    return GestureDetector(
      onTap: () => setState(() => _showLyrics = true),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(
            color:
                AppTheme.lightTheme.colorScheme.outline.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomIconWidget(
              iconName: 'lyrics',
              color: AppTheme.lightTheme.colorScheme.primary,
              size: 20,
            ),
            SizedBox(width: 2.w),
            Text(
              'Voir les paroles',
              style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                color: AppTheme.lightTheme.colorScheme.primary,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _togglePlayPause() {
    setState(() {
      _isPlaying = !_isPlaying;
    });
  }

  void _playPrevious() {
    // Implement previous song logic
    setState(() {
      _currentPosition = Duration.zero;
    });
  }

  void _playNext() {
    // Implement next song logic
    setState(() {
      _currentPosition = Duration.zero;
    });
  }

  void _toggleShuffle() {
    setState(() {
      _isShuffleEnabled = !_isShuffleEnabled;
    });
  }

  void _toggleRepeat() {
    setState(() {
      switch (_repeatMode) {
        case 'off':
          _repeatMode = 'all';
          break;
        case 'all':
          _repeatMode = 'one';
          break;
        case 'one':
          _repeatMode = 'off';
          break;
      }
    });
  }

  void _onSeek(Duration position) {
    setState(() {
      _currentPosition = position;
    });
  }

  void _onVolumeChanged(double volume) {
    setState(() {
      _volume = volume;
    });
  }

  void _showArtworkOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'favorite_border',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Ajouter aux favoris',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement add to favorites
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'playlist_add',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Ajouter à une playlist',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement add to playlist
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'info_outline',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Détails de l\'album',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement show album details
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  void _showMoreOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppTheme.lightTheme.colorScheme.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline
                    .withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 3.h),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'share',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Partager',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement share functionality
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'download',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'Télécharger',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement download functionality
              },
            ),
            ListTile(
              leading: CustomIconWidget(
                iconName: 'queue_music',
                color: AppTheme.lightTheme.colorScheme.onSurface,
                size: 24,
              ),
              title: Text(
                'File d\'attente',
                style: AppTheme.lightTheme.textTheme.bodyLarge,
              ),
              onTap: () {
                Navigator.pop(context);
                // Implement show queue
              },
            ),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
