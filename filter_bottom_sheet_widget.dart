import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class FilterBottomSheetWidget extends StatefulWidget {
  final Map<String, dynamic> currentFilters;
  final Function(Map<String, dynamic>) onFiltersChanged;

  const FilterBottomSheetWidget({
    Key? key,
    required this.currentFilters,
    required this.onFiltersChanged,
  }) : super(key: key);

  @override
  State<FilterBottomSheetWidget> createState() =>
      _FilterBottomSheetWidgetState();
}

class _FilterBottomSheetWidgetState extends State<FilterBottomSheetWidget> {
  late Map<String, dynamic> _filters;

  final List<Map<String, dynamic>> _categories = [
    {'id': 'all', 'name': 'Toutes les catégories'},
    {'id': 'praise', 'name': 'Louange'},
    {'id': 'worship', 'name': 'Adoration'},
    {'id': 'hymns', 'name': 'Cantiques'},
    {'id': 'contemporary', 'name': 'Contemporain'},
    {'id': 'gospel', 'name': 'Gospel'},
    {'id': 'christmas', 'name': 'Noël'},
  ];

  final List<Map<String, dynamic>> _durations = [
    {'id': 'all', 'name': 'Toutes durées'},
    {'id': 'short', 'name': 'Courte (< 3 min)'},
    {'id': 'medium', 'name': 'Moyenne (3-5 min)'},
    {'id': 'long', 'name': 'Longue (> 5 min)'},
  ];

  final List<Map<String, dynamic>> _sortOptions = [
    {'id': 'relevance', 'name': 'Pertinence'},
    {'id': 'title', 'name': 'Titre A-Z'},
    {'id': 'artist', 'name': 'Artiste A-Z'},
    {'id': 'recent', 'name': 'Récemment ajouté'},
    {'id': 'duration', 'name': 'Durée'},
  ];

  @override
  void initState() {
    super.initState();
    _filters = Map<String, dynamic>.from(widget.currentFilters);
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.primaryWhite,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          Flexible(
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(horizontal: 4.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFilterSection('Catégorie', _categories, 'category'),
                  SizedBox(height: 3.h),
                  _buildFilterSection('Durée', _durations, 'duration'),
                  SizedBox(height: 3.h),
                  _buildFilterSection('Trier par', _sortOptions, 'sortBy'),
                  SizedBox(height: 4.h),
                ],
              ),
            ),
          ),
          _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: AppTheme.borderSubtle,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Filtrer les résultats',
              style: AppTheme.lightTheme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w500,
                color: AppTheme.textPrimary,
              ),
            ),
          ),
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: EdgeInsets.all(2.w),
              child: CustomIconWidget(
                iconName: 'close',
                color: AppTheme.textSecondary,
                size: 6.w,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterSection(
      String title, List<Map<String, dynamic>> options, String filterKey) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: AppTheme.lightTheme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w500,
            color: AppTheme.textPrimary,
          ),
        ),
        SizedBox(height: 2.h),
        ...options.map((option) => _buildFilterOption(option, filterKey)),
      ],
    );
  }

  Widget _buildFilterOption(Map<String, dynamic> option, String filterKey) {
    final bool isSelected = _filters[filterKey] == option['id'];

    return GestureDetector(
      onTap: () {
        setState(() {
          _filters[filterKey] = option['id'];
        });
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 1.h),
        padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 2.h),
        decoration: BoxDecoration(
          color: isSelected
              ? AppTheme.accentRed.withValues(alpha: 0.1)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? AppTheme.accentRed : AppTheme.borderSubtle,
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 5.w,
              height: 5.w,
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.accentRed : Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color:
                      isSelected ? AppTheme.accentRed : AppTheme.borderSubtle,
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Center(
                      child: CustomIconWidget(
                        iconName: 'check',
                        color: AppTheme.primaryWhite,
                        size: 3.w,
                      ),
                    )
                  : null,
            ),
            SizedBox(width: 3.w),
            Expanded(
              child: Text(
                option['name'] as String,
                style: AppTheme.lightTheme.textTheme.bodyMedium?.copyWith(
                  color: isSelected ? AppTheme.accentRed : AppTheme.textPrimary,
                  fontWeight: isSelected ? FontWeight.w500 : FontWeight.w400,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Container(
      padding: EdgeInsets.all(4.w),
      decoration: BoxDecoration(
        border: Border(
          top: BorderSide(
            color: AppTheme.borderSubtle,
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () {
                setState(() {
                  _filters = {
                    'category': 'all',
                    'duration': 'all',
                    'sortBy': 'relevance',
                  };
                });
              },
              child: Text('Réinitialiser'),
            ),
          ),
          SizedBox(width: 4.w),
          Expanded(
            flex: 2,
            child: ElevatedButton(
              onPressed: () {
                widget.onFiltersChanged(_filters);
                Navigator.pop(context);
              },
              child: Text('Appliquer les filtres'),
            ),
          ),
        ],
      ),
    );
  }
}
