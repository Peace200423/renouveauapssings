import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import '../../theme/app_theme.dart';
import './widgets/category_result_card_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/filter_bottom_sheet_widget.dart';
import './widgets/search_header_widget.dart';
import './widgets/song_result_card_widget.dart';

class SearchResultsScreen extends StatefulWidget {
  const SearchResultsScreen({Key? key}) : super(key: key);

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final AudioRecorder _audioRecorder = AudioRecorder();

  String _searchQuery = 'Jésus';
  bool _isRecording = false;
  bool _isLoading = false;

  Map<String, dynamic> _currentFilters = {
    'category': 'all',
    'duration': 'all',
    'sortBy': 'relevance',
  };

  // Mock data for search results
  final List<Map<String, dynamic>> _allSongs = [
    {
      'id': 1,
      'title': 'Amazing Grace',
      'artist': 'John Newton',
      'duration': '4:32',
      'artwork':
          'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?w=400&h=400&fit=crop',
      'category': 'hymns',
      'audioUrl': 'assets/audio/amazing_grace.mp3',
    },
    {
      'id': 2,
      'title': 'How Great Thou Art',
      'artist': 'Carl Boberg',
      'duration': '3:45',
      'artwork':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=400&fit=crop',
      'category': 'worship',
      'audioUrl': 'assets/audio/how_great_thou_art.mp3',
    },
    {
      'id': 3,
      'title': 'Jésus, mon Sauveur',
      'artist': 'Groupe Évangélique',
      'duration': '5:12',
      'artwork':
          'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?w=400&h=400&fit=crop',
      'category': 'praise',
      'audioUrl': 'assets/audio/jesus_mon_sauveur.mp3',
    },
    {
      'id': 4,
      'title': 'Blessed Assurance',
      'artist': 'Fanny Crosby',
      'duration': '3:28',
      'artwork':
          'https://images.unsplash.com/photo-1445985543470-41fba5c3144a?w=400&h=400&fit=crop',
      'category': 'hymns',
      'audioUrl': 'assets/audio/blessed_assurance.mp3',
    },
    {
      'id': 5,
      'title': 'Gloire à Jésus',
      'artist': 'Chorale Céleste',
      'duration': '4:15',
      'artwork':
          'https://images.unsplash.com/photo-1470225620780-dba8ba36b745?w=400&h=400&fit=crop',
      'category': 'contemporary',
      'audioUrl': 'assets/audio/gloire_a_jesus.mp3',
    },
  ];

  final List<Map<String, dynamic>> _allCategories = [
    {
      'id': 'praise',
      'name': 'Louange',
      'icon': 'music_note',
      'songCount': 245,
    },
    {
      'id': 'worship',
      'name': 'Adoration',
      'icon': 'favorite',
      'songCount': 189,
    },
    {
      'id': 'hymns',
      'name': 'Cantiques',
      'icon': 'library_music',
      'songCount': 156,
    },
    {
      'id': 'contemporary',
      'name': 'Contemporain',
      'icon': 'queue_music',
      'songCount': 98,
    },
  ];

  List<Map<String, dynamic>> _filteredSongs = [];
  List<Map<String, dynamic>> _filteredCategories = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _performSearch();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _audioRecorder.dispose();
    super.dispose();
  }

  void _performSearch() {
    setState(() {
      _isLoading = true;
    });

    // Simulate search delay
    Future.delayed(const Duration(milliseconds: 500), () {
      if (mounted) {
        setState(() {
          _filteredSongs = _allSongs.where((song) {
            final titleMatch = (song['title'] as String)
                .toLowerCase()
                .contains(_searchQuery.toLowerCase());
            final artistMatch = (song['artist'] as String)
                .toLowerCase()
                .contains(_searchQuery.toLowerCase());
            final categoryMatch = _currentFilters['category'] == 'all' ||
                song['category'] == _currentFilters['category'];

            return (titleMatch || artistMatch) && categoryMatch;
          }).toList();

          _filteredCategories = _allCategories.where((category) {
            return (category['name'] as String)
                .toLowerCase()
                .contains(_searchQuery.toLowerCase());
          }).toList();

          _isLoading = false;
        });
      }
    });
  }

  Future<void> _startVoiceSearch() async {
    if (_isRecording) {
      await _stopVoiceSearch();
      return;
    }

    final hasPermission = await Permission.microphone.request().isGranted;
    if (!hasPermission) {
      _showErrorMessage(
          'Permission microphone requise pour la recherche vocale');
      return;
    }

    try {
      setState(() {
        _isRecording = true;
      });

      if (await _audioRecorder.hasPermission()) {
        await _audioRecorder
            .start(const RecordConfig(encoder: AudioEncoder.wav), path: 'temp_voice_search.wav');

        // Auto-stop after 5 seconds
        Future.delayed(const Duration(seconds: 5), () {
          if (_isRecording) {
            _stopVoiceSearch();
          }
        });
      }
    } catch (e) {
      setState(() {
        _isRecording = false;
      });
      _showErrorMessage('Erreur lors du démarrage de l\'enregistrement');
    }
  }

  Future<void> _stopVoiceSearch() async {
    if (!_isRecording) return;

    try {
      final path = await _audioRecorder.stop();
      setState(() {
        _isRecording = false;
      });

      if (path != null) {
        // Simulate voice-to-text conversion
        await Future.delayed(const Duration(milliseconds: 1000));
        setState(() {
          _searchQuery = 'Jésus Christ'; // Mock result
        });
        _performSearch();
        _showSuccessMessage('Recherche vocale terminée');
      }
    } catch (e) {
      setState(() {
        _isRecording = false;
      });
      _showErrorMessage('Erreur lors de l\'arrêt de l\'enregistrement');
    }
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheetWidget(
        currentFilters: _currentFilters,
        onFiltersChanged: (filters) {
          setState(() {
            _currentFilters = filters;
          });
          _performSearch();
        },
      ),
    );
  }

  void _showErrorMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.errorLight,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _showSuccessMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: AppTheme.successGreen,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void _playSong(Map<String, dynamic> song) {
    Navigator.pushNamed(context, '/player-screen', arguments: song);
  }

  void _viewCategory(Map<String, dynamic> category) {
    Navigator.pushNamed(context, '/category-detail-screen',
        arguments: category);
  }

  void _addToPlayNext(Map<String, dynamic> song) {
    _showSuccessMessage('${song['title']} ajouté à "Lire ensuite"');
  }

  void _addToQueue(Map<String, dynamic> song) {
    _showSuccessMessage('${song['title']} ajouté à la file d\'attente');
  }

  void _viewLyrics(Map<String, dynamic> song) {
    Navigator.pushNamed(context, '/lyrics-display-screen', arguments: song);
  }

  Future<void> _refreshResults() async {
    setState(() {
      _isLoading = true;
    });

    await Future.delayed(const Duration(seconds: 1));
    _performSearch();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: Column(
        children: [
          SearchHeaderWidget(
            searchQuery: _searchQuery,
            onBackPressed: () => Navigator.pop(context),
            onClearSearch: () {
              setState(() {
                _searchQuery = '';
              });
              _performSearch();
            },
            onVoiceSearch: _isRecording ? _stopVoiceSearch : _startVoiceSearch,
            onFilterPressed: _showFilterBottomSheet,
            onSearchChanged: (query) {
              setState(() {
                _searchQuery = query;
              });
              // Debounce search
              Future.delayed(const Duration(milliseconds: 500), () {
                if (_searchQuery == query) {
                  _performSearch();
                }
              });
            },
          ),
          if (_searchQuery.isNotEmpty) ...[
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: TabBar(
                controller: _tabController,
                labelColor: AppTheme.accentRed,
                unselectedLabelColor: AppTheme.textSecondary,
                indicatorColor: AppTheme.accentRed,
                tabs: [
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Chansons'),
                        if (_filteredSongs.isNotEmpty) ...[
                          SizedBox(width: 2.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: AppTheme.accentRed,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${_filteredSongs.length}',
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme.primaryWhite,
                                fontSize: 10.sp,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  Tab(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('Catégories'),
                        if (_filteredCategories.isNotEmpty) ...[
                          SizedBox(width: 2.w),
                          Container(
                            padding: EdgeInsets.symmetric(
                                horizontal: 2.w, vertical: 0.5.h),
                            decoration: BoxDecoration(
                              color: AppTheme.accentRed,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              '${_filteredCategories.length}',
                              style: AppTheme.lightTheme.textTheme.bodySmall
                                  ?.copyWith(
                                color: AppTheme.primaryWhite,
                                fontSize: 10.sp,
                              ),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        CircularProgressIndicator(
                          color: AppTheme.accentRed,
                        ),
                        SizedBox(height: 2.h),
                        Text(
                          _isRecording
                              ? 'Écoute en cours...'
                              : 'Recherche en cours...',
                          style: AppTheme.lightTheme.textTheme.bodyMedium
                              ?.copyWith(
                            color: AppTheme.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  )
                : _searchQuery.isEmpty
                    ? EmptyStateWidget(
                        searchQuery: _searchQuery,
                        onBrowseCategories: () =>
                            Navigator.pushNamed(context, '/home-screen'),
                      )
                    : _filteredSongs.isEmpty && _filteredCategories.isEmpty
                        ? EmptyStateWidget(
                            searchQuery: _searchQuery,
                            onBrowseCategories: () =>
                                Navigator.pushNamed(context, '/home-screen'),
                          )
                        : TabBarView(
                            controller: _tabController,
                            children: [
                              _buildSongsTab(),
                              _buildCategoriesTab(),
                            ],
                          ),
          ),
        ],
      ),
    );
  }

  Widget _buildSongsTab() {
    if (_filteredSongs.isEmpty) {
      return EmptyStateWidget(
        searchQuery: _searchQuery,
        onBrowseCategories: () => Navigator.pushNamed(context, '/home-screen'),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshResults,
      color: AppTheme.accentRed,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        itemCount: _filteredSongs.length,
        itemBuilder: (context, index) {
          final song = _filteredSongs[index];
          return SongResultCardWidget(
            song: song,
            onTap: () => _playSong(song),
            onPlayNext: () => _addToPlayNext(song),
            onAddToQueue: () => _addToQueue(song),
            onViewLyrics: () => _viewLyrics(song),
          );
        },
      ),
    );
  }

  Widget _buildCategoriesTab() {
    if (_filteredCategories.isEmpty) {
      return EmptyStateWidget(
        searchQuery: _searchQuery,
        onBrowseCategories: () => Navigator.pushNamed(context, '/home-screen'),
      );
    }

    return RefreshIndicator(
      onRefresh: _refreshResults,
      color: AppTheme.accentRed,
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 2.h),
        itemCount: _filteredCategories.length,
        itemBuilder: (context, index) {
          final category = _filteredCategories[index];
          return CategoryResultCardWidget(
            category: category,
            onTap: () => _viewCategory(category),
          );
        },
      ),
    );
  }
}