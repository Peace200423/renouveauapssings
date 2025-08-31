import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';
import '../category_songs_screen.dart';

class SortFilterWidget extends StatelessWidget {
  final SortOption currentSort;
  final Function(SortOption) onSortChanged;

  const SortFilterWidget({
    super.key,
    required this.currentSort,
    required this.onSortChanged,
  });

  String _getSortTitle(SortOption option) {
    switch (option) {
      case SortOption.alphabetical:
        return 'Alphabétique';
      case SortOption.duration:
        return 'Durée';
      case SortOption.recentlyAdded:
        return 'Récemment ajouté';
      case SortOption.mostPlayed:
        return 'Plus écouté';
    }
  }

  String _getSortIcon(SortOption option) {
    switch (option) {
      case SortOption.alphabetical:
        return 'sort_by_alpha';
      case SortOption.duration:
        return 'schedule';
      case SortOption.recentlyAdded:
        return 'new_releases';
      case SortOption.mostPlayed:
        return 'trending_up';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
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

          // Title
          Text(
            'Trier par',
            style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          SizedBox(height: 2.h),

          // Sort options
          ...SortOption.values.map((option) => ListTile(
                leading: CustomIconWidget(
                  iconName: _getSortIcon(option),
                  color: currentSort == option
                      ? AppTheme.lightTheme.primaryColor
                      : AppTheme.lightTheme.colorScheme.onSurfaceVariant,
                  size: 24,
                ),
                title: Text(
                  _getSortTitle(option),
                  style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                    color: currentSort == option
                        ? AppTheme.lightTheme.primaryColor
                        : AppTheme.lightTheme.colorScheme.onSurface,
                    fontWeight: currentSort == option
                        ? FontWeight.w600
                        : FontWeight.normal,
                  ),
                ),
                trailing: currentSort == option
                    ? CustomIconWidget(
                        iconName: 'check',
                        color: AppTheme.lightTheme.primaryColor,
                        size: 20,
                      )
                    : null,
                onTap: () {
                  onSortChanged(option);
                  Navigator.pop(context);
                },
              )),

          SizedBox(height: 2.h),
        ],
      ),
    );
  }
}
