import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/about_section_widget.dart';
import './widgets/settings_header_widget.dart';
import './widgets/settings_section_widget.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final ScrollController _scrollController = ScrollController();

  // Audio Preferences
  bool _highQualityAudio = true;
  double _crossfadeDuration = 3.0;
  bool _volumeNormalization = true;

  // Display Options
  String _selectedTheme = 'auto';
  double _textSize = 1.0;
  bool _showLyrics = true;

  // Storage Information
  String _cacheSize = '2.4 GB';
  String _offlineContent = '156 chansons';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _highQualityAudio = prefs.getBool('high_quality_audio') ?? true;
      _crossfadeDuration = prefs.getDouble('crossfade_duration') ?? 3.0;
      _volumeNormalization = prefs.getBool('volume_normalization') ?? true;
      _selectedTheme = prefs.getString('theme') ?? 'auto';
      _textSize = prefs.getDouble('text_size') ?? 1.0;
      _showLyrics = prefs.getBool('show_lyrics') ?? true;
    });
  }

  Future<void> _saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('high_quality_audio', _highQualityAudio);
    await prefs.setDouble('crossfade_duration', _crossfadeDuration);
    await prefs.setBool('volume_normalization', _volumeNormalization);
    await prefs.setString('theme', _selectedTheme);
    await prefs.setDouble('text_size', _textSize);
    await prefs.setBool('show_lyrics', _showLyrics);
  }

  void _onThemeChanged(String? value) {
    if (value != null) {
      setState(() {
        _selectedTheme = value;
      });
      _saveSettings();
      HapticFeedback.lightImpact();
    }
  }

  void _onTextSizeChanged(double value) {
    setState(() {
      _textSize = value;
    });
    _saveSettings();
  }

  void _onCrossfadeChanged(double value) {
    setState(() {
      _crossfadeDuration = value;
    });
    _saveSettings();
  }

  void _toggleHighQuality(bool value) {
    setState(() {
      _highQualityAudio = value;
    });
    _saveSettings();
    HapticFeedback.lightImpact();
  }

  void _toggleVolumeNormalization(bool value) {
    setState(() {
      _volumeNormalization = value;
    });
    _saveSettings();
    HapticFeedback.lightImpact();
  }

  void _toggleShowLyrics(bool value) {
    setState(() {
      _showLyrics = value;
    });
    _saveSettings();
    HapticFeedback.lightImpact();
  }

  void _clearCache() {
    HapticFeedback.mediumImpact();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Vider le cache'),
        content: const Text(
            'Êtes-vous sûr de vouloir vider le cache ? Cette action ne peut pas être annulée.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              setState(() {
                _cacheSize = '0 MB';
              });
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Cache vidé avec succès'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
            child:
                Text('Confirmer', style: TextStyle(color: AppTheme.accentRed)),
          ),
        ],
      ),
    );
  }

  void _manageOfflineContent() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        height: 50.h,
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          children: [
            // Handle bar
            Container(
              width: 12.w,
              height: 0.5.h,
              decoration: BoxDecoration(
                color: AppTheme.lightTheme.colorScheme.outline,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            SizedBox(height: 3.h),

            Text(
              'Contenu hors ligne',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: 2.h),

            Expanded(
              child: ListView(
                children: [
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'download',
                      color: AppTheme.lightTheme.colorScheme.primary,
                      size: 24,
                    ),
                    title: const Text('156 chansons téléchargées'),
                    subtitle: const Text('2.4 GB utilisés'),
                    trailing: TextButton(
                      onPressed: () {},
                      child: const Text('Gérer'),
                    ),
                  ),
                  ListTile(
                    leading: CustomIconWidget(
                      iconName: 'favorite',
                      color: AppTheme.accentRed,
                      size: 24,
                    ),
                    title: const Text('Favoris'),
                    subtitle: const Text('23 chansons'),
                    trailing: TextButton(
                      onPressed: () {},
                      child: const Text('Voir'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _onRefresh() async {
    await Future.delayed(const Duration(seconds: 1));
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Paramètres mis à jour'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _onRefresh,
          color: AppTheme.lightTheme.primaryColor,
          child: CustomScrollView(
            controller: _scrollController,
            slivers: [
              // Header
              const SliverToBoxAdapter(
                child: SettingsHeaderWidget(),
              ),

              // Audio Preferences Section
              SliverToBoxAdapter(
                child: SettingsSectionWidget(
                  title: 'Préférences Audio',
                  icon: 'music_note',
                  children: [
                    SwitchListTile(
                      title: const Text('Audio haute qualité'),
                      subtitle:
                          const Text('320 kbps pour une meilleure qualité'),
                      value: _highQualityAudio,
                      onChanged: _toggleHighQuality,
                      activeColor: AppTheme.lightTheme.primaryColor,
                    ),
                    ListTile(
                      title: const Text('Durée de transition'),
                      subtitle: Text('${_crossfadeDuration.toInt()} secondes'),
                      trailing: SizedBox(
                        width: 40.w,
                        child: Slider(
                          value: _crossfadeDuration,
                          min: 0,
                          max: 10,
                          divisions: 10,
                          onChanged: _onCrossfadeChanged,
                          activeColor: AppTheme.lightTheme.primaryColor,
                        ),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Normalisation du volume'),
                      subtitle:
                          const Text('Égalise le volume entre les chansons'),
                      value: _volumeNormalization,
                      onChanged: _toggleVolumeNormalization,
                      activeColor: AppTheme.lightTheme.primaryColor,
                    ),
                  ],
                ),
              ),

              // Display Options Section
              SliverToBoxAdapter(
                child: SettingsSectionWidget(
                  title: 'Options d\'affichage',
                  icon: 'display_settings',
                  children: [
                    ListTile(
                      title: const Text('Thème'),
                      subtitle: Text(_getThemeDisplayName()),
                      trailing: DropdownButton<String>(
                        value: _selectedTheme,
                        onChanged: _onThemeChanged,
                        items: const [
                          DropdownMenuItem(
                              value: 'light', child: Text('Clair')),
                          DropdownMenuItem(
                              value: 'dark', child: Text('Sombre')),
                          DropdownMenuItem(
                              value: 'auto', child: Text('Automatique')),
                        ],
                      ),
                    ),
                    ListTile(
                      title: const Text('Taille du texte'),
                      subtitle: Text(_getTextSizeDisplayName()),
                      trailing: SizedBox(
                        width: 40.w,
                        child: Slider(
                          value: _textSize,
                          min: 0.8,
                          max: 1.5,
                          divisions: 7,
                          onChanged: _onTextSizeChanged,
                          activeColor: AppTheme.lightTheme.primaryColor,
                        ),
                      ),
                    ),
                    SwitchListTile(
                      title: const Text('Afficher les paroles'),
                      subtitle: const Text(
                          'Paroles synchronisées pendant la lecture'),
                      value: _showLyrics,
                      onChanged: _toggleShowLyrics,
                      activeColor: AppTheme.lightTheme.primaryColor,
                    ),
                  ],
                ),
              ),

              // Storage Management Section
              SliverToBoxAdapter(
                child: SettingsSectionWidget(
                  title: 'Gestion du stockage',
                  icon: 'storage',
                  children: [
                    ListTile(
                      title: const Text('Taille de la base de données'),
                      subtitle: Text(_cacheSize),
                      trailing: TextButton(
                        onPressed: _clearCache,
                        child: Text('Vider',
                            style: TextStyle(color: AppTheme.accentRed)),
                      ),
                    ),
                    ListTile(
                      title: const Text('Contenu hors ligne'),
                      subtitle: Text(_offlineContent),
                      trailing: TextButton(
                        onPressed: _manageOfflineContent,
                        child: const Text('Gérer'),
                      ),
                    ),
                  ],
                ),
              ),

              // About Section
              const SliverToBoxAdapter(
                child: AboutSectionWidget(),
              ),

              // Bottom padding
              SliverToBoxAdapter(
                child: SizedBox(height: 10.h),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _getThemeDisplayName() {
    switch (_selectedTheme) {
      case 'light':
        return 'Clair';
      case 'dark':
        return 'Sombre';
      case 'auto':
        return 'Automatique';
      default:
        return 'Automatique';
    }
  }

  String _getTextSizeDisplayName() {
    if (_textSize < 0.9) return 'Petit';
    if (_textSize < 1.1) return 'Normal';
    if (_textSize < 1.3) return 'Grand';
    return 'Très grand';
  }
}
