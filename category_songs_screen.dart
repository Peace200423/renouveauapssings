import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/category_songs_header_widget.dart';
import './widgets/empty_category_widget.dart';
import './widgets/song_list_item_widget.dart';
import './widgets/sort_filter_widget.dart';

class CategorySongsScreen extends StatefulWidget {
  const CategorySongsScreen({super.key});

  @override
  State<CategorySongsScreen> createState() => _CategorySongsScreenState();
}

class _CategorySongsScreenState extends State<CategorySongsScreen> {
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  bool _isSearching = false;
  bool _isLoading = false;
  SortOption _currentSort = SortOption.alphabetical;
  String _searchQuery = '';

  Map<String, dynamic>? _categoryData;
  List<Map<String, dynamic>> _allSongs = [];
  List<Map<String, dynamic>> _filteredSongs = [];

  // Mock categories with songs
  final Map<String, Map<String, dynamic>> _categoriesData = {
    'Louange': {
      'id': 1,
      'name': 'Louange',
      'description':
          'Chants de louange et d\'adoration pour élever nos cœurs vers Dieu',
      'bannerImage':
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=600&h=300&fit=crop',
      'songCount': 24,
      'songs': [
        {
          'id': 1,
          'title': 'Gloire à Ton Nom',
          'artist': 'Hillsong Worship',
          'duration': 245,
          'albumArt':
              'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=300&ixlib=rb-4.0.3',
          'isOffline': true,
          'playCount': 156,
          'dateAdded': '2024-08-25',
        },
        {
          'id': 2,
          'title': 'How Great Thou Art',
          'artist': 'Chris Tomlin',
          'duration': 318,
          'albumArt':
              'https://images.pexels.com/photos/1540406/pexels-photo-1540406.jpeg?auto=compress&cs=tinysrgb&w=300',
          'isOffline': true,
          'playCount': 203,
          'dateAdded': '2024-08-28',
        },
        {
          'id': 3,
          'title': 'Amazing Grace',
          'artist': 'Celtic Woman',
          'duration': 287,
          'albumArt':
              'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=300',
          'isOffline': true,
          'playCount': 189,
          'dateAdded': '2024-08-22',
        },
      ],
    },
    'Adoration': {
      'id': 2,
      'name': 'Adoration',
      'description': 'Moments intimes d\'adoration et de communion avec Dieu',
      'bannerImage':
          'https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?auto=compress&cs=tinysrgb&w=600&h=300&fit=crop',
      'songCount': 18,
      'songs': [
        {
          'id': 4,
          'title': 'Blessed Be Your Name',
          'artist': 'Matt Redman',
          'duration': 255,
          'albumArt':
              'https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?w=300',
          'isOffline': true,
          'playCount': 134,
          'dateAdded': '2024-08-20',
        },
        {
          'id': 5,
          'title': 'What a Beautiful Name',
          'artist': 'Hillsong Worship',
          'duration': 301,
          'albumArt':
              'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=300',
          'isOffline': true,
          'playCount': 178,
          'dateAdded': '2024-08-18',
        },
      ],
    },
    'Cantiques': {
      'id': 3,
      'name': 'Cantiques',
      'description': 'Cantiques traditionnels chrétiens et hymnes classiques',
      'bannerImage':
          'https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?w=600&h=300&fit=crop',
      'songCount': 31,
      'songs': [
        {
          'id': 6,
          'title': 'Il est un Rocher Séculaire',
          'artist': 'Chœur Traditionnel',
          'duration': 198,
          'albumArt':
              'https://images.unsplash.com/photo-1571019613454-1cb2f99b2d8b?fm=jpg&q=60&w=300',
          'isOffline': true,
          'playCount': 89,
          'dateAdded': '2024-08-15',
        },
        {
          'id': 7,
          'title': 'À Toi la Gloire',
          'artist': 'Chœur Traditionnel',
          'duration': 234,
          'albumArt':
              'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=300',
          'isOffline': false,
          'playCount': 67,
          'dateAdded': '2024-08-12',
        },
      ],
    },
    'Contemporain': {
      'id': 4,
      'name': 'Contemporain',
      'description': 'Musique chrétienne contemporaine et chants modernes',
      'bannerImage':
          'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=600&h=300&fit=crop',
      'songCount': 27,
      'songs': [
        {
          'id': 8,
          'title': 'Oceans',
          'artist': 'Hillsong United',
          'duration': 538,
          'albumArt':
              'https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?w=300',
          'isOffline': true,
          'playCount': 289,
          'dateAdded': '2024-08-30',
        },
        {
          'id': 9,
          'title': 'Reckless Love',
          'artist': 'Cory Asbury',
          'duration': 267,
          'albumArt':
              'https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=300',
          'isOffline': true,
          'playCount': 234,
          'dateAdded': '2024-08-26',
        },
      ],
    },
  };

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _loadCategoryData();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadCategoryData() {
    // Get category from arguments or default to Louange
    final args =
        ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;
    final categoryName = args?['categoryName'] as String? ?? 'Louange';

    setState(() {
      _categoryData = _categoriesData[categoryName];
      _allSongs =
          List<Map<String, dynamic>>.from(_categoryData?['songs'] ?? []);
      _filteredSongs = List.from(_allSongs);
    });

    _applySorting();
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
      builder: (context) => SortFilterWidget(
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
      msg: "${song['title']} sera joué ensuite",
      toastLength: Toast.LENGTH_SHORT,
      gravity: ToastGravity.BOTTOM,
    );
  }

  void _onViewLyrics(Map<String, dynamic> song) {
    HapticFeedback.lightImpact();
    Navigator.pushNamed(context, '/lyrics-display-screen', arguments: song);
  }

  Future<void> _onRefresh() async {
    setState(() {
      _isLoading = true;
    });

    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    setState(() {
      _isLoading = false;
    });

    Fluttertoast.showToast(
      msg: "Liste mise à jour",
      toastLength: Toast.LENGTH_SHORT,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_categoryData == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar with Search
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
                                    'Rechercher dans ${_categoryData!['name']}...',
                                border: InputBorder.none,
                                contentPadding:
                                    EdgeInsets.symmetric(horizontal: 4.w),
                              ),
                              onChanged: _filterSongs,
                            ),
                          )
                        : Center(
                            child: Text(
                              _categoryData!['name'] as String,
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
                        ? const EmptyCategoryWidget()
                        : CustomScrollView(
                            controller: _scrollController,
                            slivers: [
                              // Category banner header
                              if (!_isSearching && _searchQuery.isEmpty)
                                SliverToBoxAdapter(
                                  child: CategorySongsHeaderWidget(
                                    categoryName:
                                        _categoryData!['name'] as String,
                                    description:
                                        _categoryData!['description'] as String,
                                    songCount:
                                        _categoryData!['songCount'] as int,
                                    bannerImage:
                                        _categoryData!['bannerImage'] as String,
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
                                      return SongListItemWidget(
                                        song: song,
                                        onTap: () => _onSongTap(song),
                                        onPlayNext: () => _onPlayNext(song),
                                        onAddToQueue: () => _onAddToQueue(song),
                                        onViewLyrics: () => _onViewLyrics(song),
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
              backgroundColor: AppTheme.lightTheme.primaryColor,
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

enum SortOption {
  alphabetical,
  duration,
  recentlyAdded,
  mostPlayed,
}
