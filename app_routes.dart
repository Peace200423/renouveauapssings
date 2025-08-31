import 'package:flutter/material.dart';
import '../presentation/search_results_screen/search_results_screen.dart';
import '../presentation/splash_screen/splash_screen.dart';
import '../presentation/category_detail_screen/category_detail_screen.dart';
import '../presentation/player_screen/player_screen.dart';
import '../presentation/home_screen/home_screen.dart';
import '../presentation/lyrics_display_screen/lyrics_display_screen.dart';
import '../presentation/settings_screen/settings_screen.dart';
import '../presentation/category_songs_screen/category_songs_screen.dart';

class AppRoutes {
  // TODO: Add your routes here
  static const String initial = '/';
  static const String searchResults = '/search-results-screen';
  static const String splash = '/splash-screen';
  static const String categoryDetail = '/category-detail-screen';
  static const String player = '/player-screen';
  static const String home = '/home-screen';
  static const String lyricsDisplay = '/lyrics-display-screen';
  static const String settingsScreen = '/settings-screen';
  static const String categorySongsScreen = '/category-songs-screen';

  static Map<String, WidgetBuilder> routes = {
    initial: (context) => const SplashScreen(),
    searchResults: (context) => const SearchResultsScreen(),
    splash: (context) => const SplashScreen(),
    categoryDetail: (context) => const CategoryDetailScreen(),
    player: (context) => const PlayerScreen(),
    home: (context) => const HomeScreen(),
    lyricsDisplay: (context) => const LyricsDisplayScreen(),
    settingsScreen: (context) => const SettingsScreen(),
    categorySongsScreen: (context) => const CategorySongsScreen(),
    // TODO: Add your other routes here
  };
}
