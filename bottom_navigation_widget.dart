import 'package:flutter/material.dart';

import '../../../core/app_export.dart';

class BottomNavigationWidget extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const BottomNavigationWidget({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (index) {
          switch (index) {
            case 0:
              // Home - already on home screen
              onTap(index);
              break;
            case 1:
              // Categories - stay on home or navigate to categories
              onTap(index);
              break;
            case 2:
              // Player
              Navigator.pushNamed(context, '/player-screen');
              break;
            case 3:
              // Settings - navigate to settings screen
              Navigator.pushNamed(context, '/settings-screen');
              break;
          }
        },
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppTheme.lightTheme.colorScheme.surface,
        selectedItemColor: AppTheme.lightTheme.primaryColor,
        unselectedItemColor: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
        selectedLabelStyle: AppTheme.lightTheme.textTheme.labelSmall?.copyWith(
          fontWeight: FontWeight.w600,
        ),
        unselectedLabelStyle: AppTheme.lightTheme.textTheme.labelSmall,
        elevation: 0,
        items: [
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: currentIndex == 0 ? 'home' : 'home_outlined',
              color: currentIndex == 0
                  ? AppTheme.lightTheme.primaryColor
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: currentIndex == 1 ? 'category' : 'category_outlined',
              color: currentIndex == 1
                  ? AppTheme.lightTheme.primaryColor
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            label: 'Catégories',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: currentIndex == 2
                  ? 'play_circle_filled'
                  : 'play_circle_outline',
              color: currentIndex == 2
                  ? AppTheme.lightTheme.primaryColor
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            label: 'Lecteur',
          ),
          BottomNavigationBarItem(
            icon: CustomIconWidget(
              iconName: currentIndex == 3 ? 'settings' : 'settings_outlined',
              color: currentIndex == 3
                  ? AppTheme.lightTheme.primaryColor
                  : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              size: 24,
            ),
            label: 'Paramètres',
          ),
        ],
      ),
    );
  }
}
