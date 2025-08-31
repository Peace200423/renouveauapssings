import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/category_header_widget.dart';
import './widgets/empty_state_widget.dart';
import './widgets/song_card_widget.dart';
import './widgets/sort_bottom_sheet_widget.dart';

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({super.key});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isSearching = false;
  bool _isLoading = false;
  SortOption _currentSort = SortOption.alphabetical;
  String _searchQuery = '';

  // Mock category data
  final Map<String, dynamic> _categoryData = {
    "id": 1,
    "name": "Louange & Adoration",
    "description":
        "Des chants puissants pour élever nos cœurs vers Dieu et exprimer notre reconnaissance pour Sa bonté infinie.",
    "bannerImage":
        "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=3000&ixlib=rb-4.0.3",
    "songCount": 45,
  };

  // Mock songs data
  final List<Map<String, dynamic>> _allSongs = [
    {
      "id": 1,
      "title": "Gloire à Ton Nom",
      "artist": "Hillsong Worship",
      "duration": 245,
      "albumArt":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": true,
      "playCount": 156,
      "dateAdded": "2024-08-25",
    },
    {
      "id": 2,
      "title": "Jésus, Mon Sauveur",
      "artist": "Bethel Music",
      "duration": 312,
      "albumArt":
          "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": true,
      "playCount": 203,
      "dateAdded": "2024-08-28",
    },
    {
      "id": 3,
      "title": "Éternel Est Ton Amour",
      "artist": "Passion",
      "duration": 198,
      "albumArt":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": true,
      "playCount": 89,
      "dateAdded": "2024-08-20",
    },
    {
      "id": 4,
      "title": "Saint, Saint, Saint",
      "artist": "Elevation Worship",
      "duration": 267,
      "albumArt":
          "https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": true,
      "playCount": 134,
      "dateAdded": "2024-08-22",
    },
    {
      "id": 5,
      "title": "Merveilleux Conseiller",
      "artist": "Planetshakers",
      "duration": 289,
      "albumArt":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": false,
      "playCount": 67,
      "dateAdded": "2024-08-30",
    },
    {
      "id": 6,
      "title": "Roi des Rois",
      "artist": "Kari Jobe",
      "duration": 234,
      "albumArt":
          "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=300&ixlib=rb-4.0.3",
      "isOffline": true,
      "playCount": 178,
      "dateAdded": "2024-08-18",
    },
  ];

  List<Map<String, dynamic>> _filteredSongs = [];

  @override
  void initState() {
    super.initState();
    _filteredSongs = List.from(_allSongs);
    _applySorting();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _filterSongs(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _filteredSongs = List.from(_allSongs);
      } else {
        _filteredSongs = _allSongs.where((song) {
          final title = (song['title'] as String).toLowerCase();
          final artist = (song['artist'] as String).toLowerCase();
          final searchLower = query.toLowerCase();
          return title.contains(searchLower) || artist.contains(searchLower);
        }).toList();
      }
      _applySorting();
    });
  }

  void _applySorting() {
    setState(() {
      switch (_currentSort) {
        case SortOption.alphabetical:
          _filteredSongs.sort(
              (a, b) => (a['title'] as String).compareTo(b['title'] as String));
          break;
        case SortOption.duration:
          _filteredSongs.sort(
              (a, b) => (a['duration'] as int).compareTo(b['duration'] as int));
          break;
        case SortOption.recentlyAdded:
          _filteredSongs.sort((a, b) =>
              (b['dateAdded'] as String).compareTo(a['dateAdded'] as String));
          break;
        case SortOption.mostPlayed:
          _filteredSongs.sort((a, b) =>
              (b['playCount'] as int).compareTo(a['playCount'] as int));
          break;
      }
    });
  }

  void _onSortChanged(SortOption newSort) {
    setState(() {
      _currentSort = newSort;
    });
    _applySorting();
    HapticFeedback.lightImpact();
  }

  void _showSortBottomSheet() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => SortBottomSheetWidget(
        currentSort: _currentSort,
        onSortChanged: _onSortChanged,
      ),
    );
  }

  void _onSongTap(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/player-screen', arguments: song);
  }

  void _onPlayNext(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    Fluttertoast.showToast(
      msg: "${song['title']} ajouté à la file d'attente",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onAddToQueue(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    Fluttertoast.showToast(
      msg: "${song['title']} ajouté en file d'attente",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onViewLyrics(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/lyrics-display-screen', arguments: song);
  }

  void _onMoreOptions(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    _showSongOptionsBottomSheet(song);
  }

  void _showSongOptionsBottomSheet(Map<String, dynamic> song) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: EdgeInsets.all(4.w),
        decoration: BoxDecoration(
          color: AppTheme.lightTheme.colorScheme.surface,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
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

            // Song info
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: CustomImageWidget(
                    imageUrl: song['albumArt'] as String,
                    width: 15.w,
                    height: 15.w,
                    fit: BoxFit.cover,
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        song['title'] as String,
                        style: AppTheme.lightTheme.textTheme.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        song['artist'] as String,
                        style:
                            AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                          color:
                              AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            SizedBox(height: 3.h),

            // Options
            _buildOptionTile('Partager', 'share', () {
              Navigator.pop(context);
              Fluttertoast.showToast(
                  msg: "Fonctionnalité de partage bientôt disponible");
            }),
            _buildOptionTile('Ajouter aux favoris', 'favorite_border', () {
              Navigator.pop(context);
              Fluttertoast.showToast(
                  msg: "${song['title']} ajouté aux favoris");
            }),
            _buildOptionTile('Informations sur la chanson', 'info_outline', () {
              Navigator.pop(context);
              _showSongInfo(song);
            }),

            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }

  Widget _buildOptionTile(String title, String iconName, VoidCallback onTap) {
    return ListTile(
      leading: CustomIconWidget(
        iconName: iconName,
        color: AppTheme.lightTheme.colorScheme.onSurface,
        size: 24,
      ),
      title: Text(
        title,
        style: AppTheme.lightTheme.textTheme.bodyLarge,
      ),
      onTap: onTap,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    );
  }

  void _showSongInfo(Map<String, dynamic> song) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Informations sur la chanson'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Titre: ${song['title']}'),
            SizedBox(height: 1.h),
            Text('Artiste: ${song['artist']}'),
            SizedBox(height: 1.h),
            Text('Durée: ${_formatDuration(song['duration'] as int)}'),
            SizedBox(height: 1.h),
            Text('Écoutes: ${song['playCount']} fois'),
            SizedBox(height: 1.h),
            Text(
                'Statut: ${(song['isOffline'] as bool) ? 'Disponible hors ligne' : 'En ligne uniquement'}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Fermer'),
          ),
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate refresh delay
    await Future.delayed(Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    Fluttertoast.showToast(
      msg: "Liste des chansons mise à jour",
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  void _onExploreCategories() {
    Navigator.pushNamedAndRemoveUntil(
      context,
      '/home-screen',
      (route) => false,
    );
  }

  String _formatDuration(int seconds) {
    final minutes = seconds ~/ 60;
    final remainingSeconds = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${remainingSeconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Container(
              padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
              child: Row(
                children: [
                  // Back button
                  InkWell(
                    onTap: () => Navigator.pop(context),
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      child: CustomIconWidget(
                        iconName: 'arrow_back',
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        size: 24,
                      ),
                    ),
                  ),

                  // Title or Search
                  Expanded(
                    child: _isSearching
                        ? Container(
                            margin: EdgeInsets.symmetric(horizontal: 2.w),
                            child: TextField(
                              controller: _searchController,
                              autofocus: true,
                              decoration: InputDecoration(
                                hintText:
                                    'Rechercher dans ${_categoryData['name']}...',
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 4.w),
                              ),
                              onChanged: _filterSongs,
                            ),
                          )
                        : Center(
                            child: Text(
                              _categoryData['name'] as String,
                              style: AppTheme.lightTheme.textTheme.titleLarge
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                  ),

                  // Search button
                  InkWell(
                    onTap: () {
                      setState(() {
                        _isSearching = !_isSearching;
                        if (!_isSearching) {
                          _searchController.clear();
                          _filterSongs('');
                        }
                      });
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: EdgeInsets.all(2.w),
                      child: CustomIconWidget(
                        iconName: _isSearching ? 'close' : 'search',
                        color: AppTheme.lightTheme.colorScheme.onSurface,
                        size: 24,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: RefreshIndicator(
                onRefresh: _onRefresh,
                color: AppTheme.lightTheme.primaryColor,
                child: _filteredSongs.isEmpty && _searchQuery.isNotEmpty
                    ? _buildNoSearchResults()
                    : _filteredSongs.isEmpty
                        ? EmptyStateWidget(
                            onExploreCategories: _onExploreCategories)
                        : CustomScrollView(
                            controller: _scrollController,
                            slivers: [
                              // Category header
                              if (!_isSearching && _searchQuery.isEmpty)
                                SliverToBoxAdapter(
                                  child: CategoryHeaderWidget(
                                    categoryName:
                                        _categoryData['name'] as String,
                                    description:
                                        _categoryData['description'] as String,
                                    songCount:
                                        _categoryData['songCount'] as int,
                                    bannerImage:
                                        _categoryData['bannerImage'] as String,
                                  ),
                                ),

                              // Songs list
                              SliverPadding(
                                padding:
                                    EdgeInsets.only(top: 2.h, bottom: 10.h),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate(
                                    (context, index) {
                                      final song = _filteredSongs[index];
                                      return SongCardWidget(
                                        song: song,
                                        onTap: () => _onSongTap(song),
                                        onPlayNext: () => _onPlayNext(song),
                                        onAddToQueue: () => _onAddToQueue(song),
                                        onViewLyrics: () => _onViewLyrics(song),
                                        onMoreOptions: () =>
                                            _onMoreOptions(song),
                                      );
                                    },
                                    childCount: _filteredSongs.length,
                                  ),
                                ),
                              ),
                            ],
                          ),
              ),
            ),
          ],
        ),
      ),

      // Floating sort button
      floatingActionButton: _filteredSongs.isNotEmpty
          ? FloatingActionButton(
              onPressed: _showSortBottomSheet,
              child: CustomIconWidget(
                iconName: 'sort',
                color: AppTheme.lightTheme.colorScheme.onPrimary,
                size: 24,
              ),
            )
          : null,
    );
  }

  Widget _buildNoSearchResults() {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomIconWidget(
              iconName: 'search_off',
              color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 20.w,
            ),
            SizedBox(height: 3.h),
            Text(
              'Aucun résultat trouvé',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 1.h),
            Text(
              'Essayez de modifier votre recherche ou explorez d\'autres termes.',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
