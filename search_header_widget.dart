import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class SearchHeaderWidget extends StatelessWidget {
  final String searchQuery;
  final VoidCallback onBackPressed;
  final VoidCallback onClearSearch;
  final VoidCallback onVoiceSearch;
  final VoidCallback onFilterPressed;
  final Function(String) onSearchChanged;

  const SearchHeaderWidget({
    Key? key,
    required this.searchQuery,
    required this.onBackPressed,
    required this.onClearSearch,
    required this.onVoiceSearch,
    required this.onFilterPressed,
    required this.onSearchChanged,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: AppTheme.lightTheme.scaffoldBackgroundColor,
        boxShadow: [
          BoxShadow(
            color: AppTheme.shadowLight,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            Row(
              children: [
                GestureDetector(
                  onTap: onBackPressed,
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    child: CustomIconWidget(
                      iconName: 'arrow_back',
                      color: AppTheme.textPrimary,
                      size: 6.w,
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                Expanded(
                  child: Container(
                    height: 6.h,
                    decoration: BoxDecoration(
                      color: AppTheme.surfaceGray,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.borderSubtle,
                        width: 1,
                      ),
                    ),
                    child: Row(
                      children: [
                        SizedBox(width: 4.w),
                        CustomIconWidget(
                          iconName: 'search',
                          color: AppTheme.textSecondary,
                          size: 5.w,
                        ),
                        SizedBox(width: 3.w),
                        Expanded(
                          child: TextField(
                            controller:
                                TextEditingController(text: searchQuery),
                            onChanged: onSearchChanged,
                            style: AppTheme.lightTheme.textTheme.bodyMedium,
                            decoration: InputDecoration(
                              hintText: 'Rechercher des chansons...',
                              hintStyle: AppTheme
                                  .lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: AppTheme.textSecondary
                                    .withValues(alpha: 0.7),
                              ),
                              border: InputBorder.none,
                              contentPadding: EdgeInsets.zero,
                            ),
                          ),
                        ),
                        if (searchQuery.isNotEmpty)
                          GestureDetector(
                            onTap: onClearSearch,
                            child: Container(
                              padding: EdgeInsets.all(2.w),
                              child: CustomIconWidget(
                                iconName: 'close',
                                color: AppTheme.textSecondary,
                                size: 4.w,
                              ),
                            ),
                          ),
                        GestureDetector(
                          onTap: onVoiceSearch,
                          child: Container(
                            padding: EdgeInsets.all(2.w),
                            child: CustomIconWidget(
                              iconName: 'mic',
                              color: AppTheme.accentRed,
                              size: 5.w,
                            ),
                          ),
                        ),
                        SizedBox(width: 2.w),
                      ],
                    ),
                  ),
                ),
                SizedBox(width: 3.w),
                GestureDetector(
                  onTap: onFilterPressed,
                  child: Container(
                    padding: EdgeInsets.all(2.w),
                    child: CustomIconWidget(
                      iconName: 'tune',
                      color: AppTheme.textPrimary,
                      size: 6.w,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
