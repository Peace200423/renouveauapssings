import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../core/app_export.dart';
import './widgets/bottom_navigation_widget.dart';
import './widgets/category_card_widget.dart';
import './widgets/context_menu_widget.dart';
import './widgets/recently_played_widget.dart';
import './widgets/search_bar_widget.dart';
import './widgets/search_results_overlay_widget.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentBottomNavIndex = 0;
  String _searchQuery = '';
  bool _showSearchResults = false;
  Map<String, dynamic>? _selectedSongForMenu;
  final ScrollController _scrollController = ScrollController();

  // Mock data for recently played songs
  final List<Map<String, dynamic>> _recentlyPlayedSongs = [
    {
      "id": 1,
      "title": "Amazing Grace",
      "artist": "Chris Tomlin",
      "albumArt":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=400&h=400&fit=crop",
      "duration": "4:32",
      "audioUrl": "audio/amazing_grace.mp3",
    },
    {
      "id": 2,
      "title": "How Great Thou Art",
      "artist": "Hillsong Worship",
      "albumArt":
          "https://images.pexels.com/photos/1540406/pexels-photo-1540406.jpeg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "duration": "5:18",
      "audioUrl": "audio/how_great_thou_art.mp3",
    },
    {
      "id": 3,
      "title": "Blessed Be Your Name",
      "artist": "Matt Redman",
      "albumArt":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "duration": "4:15",
      "audioUrl": "audio/blessed_be_your_name.mp3",
    },
    {
      "id": 4,
      "title": "10,000 Reasons",
      "artist": "Matt Redman",
      "albumArt":
          "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=400&h=400&fit=crop",
      "duration": "4:04",
      "audioUrl": "audio/10000_reasons.mp3",
    },
    {
      "id": 5,
      "title": "Oceans",
      "artist": "Hillsong United",
      "albumArt":
          "https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "duration": "8:58",
      "audioUrl": "audio/oceans.mp3",
    },
  ];

  // Mock data for categories
  final List<Map<String, dynamic>> _categories = [
    {
      "id": 1,
      "name": "Louange",
      "songCount": 245,
      "image":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=600&h=300&fit=crop",
      "description": "Chants de louange et d'adoration",
    },
    {
      "id": 2,
      "name": "Adoration",
      "songCount": 189,
      "image":
          "https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?auto=compress&cs=tinysrgb&w=600&h=300&fit=crop",
      "description": "Moments intimes d'adoration",
    },
    {
      "id": 3,
      "name": "Cantiques",
      "songCount": 312,
      "image":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?auto=compress&cs=tinysrgb&w=600&h=300&fit=crop",
      "description": "Cantiques traditionnels chrétiens",
    },
    {
      "id": 4,
      "name": "Contemporain",
      "songCount": 278,
      "image":
          "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=600&h=300&fit=crop",
      "description": "Musique chrétienne contemporaine",
    },
  ];

  // All songs for search functionality
  final List<Map<String, dynamic>> _allSongs = [
    {
      "id": 1,
      "title": "Amazing Grace",
      "artist": "Chris Tomlin",
      "albumArt":
          "https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=400&h=400&fit=crop",
      "category": "Cantiques",
    },
    {
      "id": 2,
      "title": "How Great Thou Art",
      "artist": "Hillsong Worship",
      "albumArt":
          "https://images.pexels.com/photos/1540406/pexels-photo-1540406.jpeg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "category": "Louange",
    },
    {
      "id": 3,
      "title": "Blessed Be Your Name",
      "artist": "Matt Redman",
      "albumArt":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "category": "Adoration",
    },
    {
      "id": 4,
      "title": "10,000 Reasons",
      "artist": "Matt Redman",
      "albumArt":
          "https://images.unsplash.com/photo-1516450360452-9312f5e86fc7?fm=jpg&q=60&w=400&h=400&fit=crop",
      "category": "Louange",
    },
    {
      "id": 5,
      "title": "Oceans",
      "artist": "Hillsong United",
      "albumArt":
          "https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "category": "Contemporain",
    },
    {
      "id": 6,
      "title": "What a Beautiful Name",
      "artist": "Hillsong Worship",
      "albumArt":
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?fm=jpg&q=60&w=400&h=400&fit=crop",
      "category": "Adoration",
    },
    {
      "id": 7,
      "title": "Reckless Love",
      "artist": "Cory Asbury",
      "albumArt":
          "https://images.pexels.com/photos/1105666/pexels-photo-1105666.jpeg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "category": "Contemporain",
    },
    {
      "id": 8,
      "title": "Holy Spirit",
      "artist": "Francesca Battistelli",
      "albumArt":
          "https://images.pixabay.com/photo/2016/11/29/13/14/attractive-1869761_960_720.jpg?auto=compress&cs=tinysrgb&w=400&h=400&fit=crop",
      "category": "Adoration",
    },
  ];

  List<Map<String, dynamic>> _filteredSongs = [];

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String query) {
    setState(() {
      _searchQuery = query;
      if (query.isEmpty) {
        _showSearchResults = false;
        _filteredSongs = [];
      } else {
        _showSearchResults = true;
        _filteredSongs = _allSongs
            .where((song) =>
                (song['title'] as String)
                    .toLowerCase()
                    .contains(query.toLowerCase()) ||
                (song['artist'] as String)
                    .toLowerCase()
                    .contains(query.toLowerCase()) ||
                (song['category'] as String)
                    .toLowerCase()
                    .contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  void _onMicrophonePressed() {
    // Audio search functionality would be implemented here
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Recherche vocale activée - Parlez maintenant...',
          style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
            color: AppTheme.primaryWhite,
          ),
        ),
        backgroundColor: AppTheme.accentRed,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _onSongTap(Map<String, dynamic> song) {
    Navigator.pushNamed(context, '/player-screen');
  }

  void _onSongLongPress(Map<String, dynamic> song) {
    setState(() {
      _selectedSongForMenu = song;
    });
    _showContextMenu(song);
  }

  void _showContextMenu(Map<String, dynamic> song) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => ContextMenuWidget(
        song: song,
        onPlayNext: () {
          Navigator.pop(context);
          _hideContextMenu();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${song['title']} ajouté à la file d\'attente'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        onAddToQueue: () {
          Navigator.pop(context);
          _hideContextMenu();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${song['title']} sera joué ensuite'),
              duration: const Duration(seconds: 2),
            ),
          );
        },
        onViewLyrics: () {
          Navigator.pop(context);
          _hideContextMenu();
          Navigator.pushNamed(context, '/lyrics-display-screen');
        },
        onClose: () {
          Navigator.pop(context);
          _hideContextMenu();
        },
      ),
    );
  }

  void _hideContextMenu() {
    setState(() {
      _selectedSongForMenu = null;
    });
  }

  void _onCategoryTap(Map<String, dynamic> category) {
    Navigator.pushNamed(context, '/category-detail-screen');
  }

  void _onBottomNavTap(int index) {
    setState(() {
      _currentBottomNavIndex = index;
    });

    switch (index) {
      case 0:
        // Already on home screen
        break;
      case 1:
        Navigator.pushNamed(context, '/category-detail-screen');
        break;
      case 2:
        Navigator.pushNamed(context, '/player-screen');
        break;
      case 3:
        // Navigate to settings (not implemented in this scope)
        break;
    }
  }

  void _onRandomPlay() {
    Navigator.pushNamed(context, '/player-screen');
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Lecture aléatoire démarrée'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  Future<void> _onRefresh() async {
    // Simulate refresh delay
    await Future.delayed(const Duration(seconds: 1));

    // In a real app, this would sync with the database
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Contenu mis à jour'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.lightTheme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                // Search Bar
                SearchBarWidget(
                  onSearchChanged: _onSearchChanged,
                  onMicrophonePressed: _onMicrophonePressed,
                ),

                // Main Content
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _onRefresh,
                    color: AppTheme.accentRed,
                    child: SingleChildScrollView(
                      controller: _scrollController,
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 2.h),

                          // Recently Played Section
                          RecentlyPlayedWidget(
                            recentSongs: _recentlyPlayedSongs,
                            onSongTap: _onSongTap,
                            onSongLongPress: _onSongLongPress,
                          ),

                          SizedBox(height: 3.h),

                          // Categories Section
                          Padding(
                            padding: EdgeInsets.symmetric(
                                horizontal: 4.w, vertical: 1.h),
                            child: Text(
                              'Catégories',
                              style: AppTheme.lightTheme.textTheme.titleLarge
                                  ?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppTheme.textPrimary,
                              ),
                            ),
                          ),

                          // Category Cards
                          ListView.builder(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _categories.length,
                            itemBuilder: (context, index) {
                              final category = _categories[index];
                              return CategoryCardWidget(
                                category: category,
                                onTap: () => _onCategoryTap(category),
                              );
                            },
                          ),

                          SizedBox(height: 10.h), // Bottom padding for FAB
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Search Results Overlay
            if (_showSearchResults)
              Positioned(
                top: 12.h, // Below search bar
                left: 0,
                right: 0,
                child: SearchResultsOverlayWidget(
                  searchResults: _filteredSongs,
                  onResultTap: (song) {
                    setState(() {
                      _showSearchResults = false;
                      _searchQuery = '';
                    });
                    _onSongTap(song);
                  },
                  onClose: () {
                    setState(() {
                      _showSearchResults = false;
                      _searchQuery = '';
                    });
                  },
                ),
              ),
          ],
        ),
      ),

      // Floating Action Button for Random Play
      floatingActionButton: FloatingActionButton(
        onPressed: _onRandomPlay,
        backgroundColor: AppTheme.accentRed,
        child: CustomIconWidget(
          iconName: 'shuffle',
          color: AppTheme.primaryWhite,
          size: 7.w,
        ),
      ),

      // Bottom Navigation
      bottomNavigationBar: BottomNavigationWidget(
        currentIndex: _currentBottomNavIndex,
        onTap: _onBottomNavTap,
      ),
    );
  }
}
