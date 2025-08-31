import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyStateWidget extends StatelessWidget {
  final String searchQuery;
  final VoidCallback onBrowseCategories;

  const EmptyStateWidget({
    Key? key,
    required this.searchQuery,
    required this.onBrowseCategories,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(8.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 30.w,
            height: 30.w,
            decoration: BoxDecoration(
              color: AppTheme.surfaceGray,
              borderRadius: BorderRadius.circular(60),
            ),
            child: Center(
              child: CustomIconWidget(
                iconName: 'search_off',
                color: AppTheme.textSecondary.withValues(alpha: 0.5),
                size: 15.w,
              ),
            ),
          ),
          SizedBox(height: 4.h),
          Text(
            'Aucun résultat trouvé',
            style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w500,
              color: AppTheme.textPrimary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 2.h),
          Text(
            searchQuery.isNotEmpty
                ? 'Aucun résultat pour "${searchQuery}"\nEssayez des mots-clés différents'
                : 'Commencez à taper pour rechercher des chansons',
            style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
              color: AppTheme.textSecondary,
            ),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 4.h),
          Column(
            children: [
              Text(
                'Suggestions:',
                style: AppTheme.lightTheme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: AppTheme.textPrimary,
                ),
              ),
              SizedBox(height: 2.h),
              _buildSuggestionChip('Vérifiez l\'orthographe'),
              SizedBox(height: 1.h),
              _buildSuggestionChip('Utilisez des mots plus généraux'),
              SizedBox(height: 1.h),
              _buildSuggestionChip('Essayez des synonymes'),
              SizedBox(height: 3.h),
              ElevatedButton.icon(
                onPressed: onBrowseCategories,
                icon: CustomIconWidget(
                  iconName: 'category',
                  color: AppTheme.primaryWhite,
                  size: 5.w,
                ),
                label: Text(
                  'Parcourir les catégories',
                  style: AppTheme.lightTheme.textTheme.labelLarge?.copyWith(
                    color: AppTheme.primaryWhite,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.accentRed,
                  padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestionChip(String text) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: AppTheme.surfaceGray,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: AppTheme.borderSubtle,
          width: 1,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          CustomIconWidget(
            iconName: 'lightbulb_outline',
            color: AppTheme.textSecondary,
            size: 4.w,
          ),
          SizedBox(width: 2.w),
          Text(
            text,
            style: AppTheme.lightTheme.textTheme.bodySmall?.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}
