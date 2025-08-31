import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class CategoryCardWidget extends StatelessWidget {
  final Map<String, dynamic> category;
  final VoidCallback onTap;

  const CategoryCardWidget({
    super.key,
    required this.category,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 1.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          children: [
            // Background Image
            SizedBox(
              height: 20.h,
              width: double.infinity,
              child: CustomImageWidget(
                imageUrl: category['image'] as String,
                fit: BoxFit.cover,
              ),
            ),

            // Gradient Overlay
            Container(
              height: 20.h,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withAlpha(77),
                    Colors.black.withAlpha(179),
                  ],
                  stops: const [0.0, 0.6, 1.0],
                ),
              ),
            ),

            // Content
            Positioned.fill(
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  onTap: () {
                    // Navigate to category songs screen with category data
                    Navigator.pushNamed(
                      context,
                      '/category-songs-screen',
                      arguments: {'categoryName': category['name']},
                    );
                  },
                  child: Padding(
                    padding: EdgeInsets.all(4.w),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Name
                        Text(
                          category['name'] as String,
                          style: AppTheme.lightTheme.textTheme.titleLarge
                              ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            shadows: [
                              Shadow(
                                offset: const Offset(0, 2),
                                blurRadius: 4,
                                color: Colors.black.withAlpha(128),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 1.h),

                        // Song Count
                        Row(
                          children: [
                            CustomIconWidget(
                              iconName: 'music_note',
                              color: Colors.white.withAlpha(230),
                              size: 16,
                            ),
                            SizedBox(width: 1.w),
                            Text(
                              '${category['songCount']} chansons',
                              style: AppTheme.lightTheme.textTheme.bodyMedium
                                  ?.copyWith(
                                color: Colors.white.withAlpha(230),
                                shadows: [
                                  Shadow(
                                    offset: const Offset(0, 1),
                                    blurRadius: 2,
                                    color: Colors.black.withAlpha(128),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),

                        // Description (optional)
                        if (category['description'] != null) ...[
                          SizedBox(height: 0.5.h),
                          Text(
                            category['description'] as String,
                            style: AppTheme.lightTheme.textTheme.bodySmall
                                ?.copyWith(
                              color: Colors.white.withAlpha(204),
                              shadows: [
                                Shadow(
                                  offset: const Offset(0, 1),
                                  blurRadius: 2,
                                  color: Colors.black.withAlpha(128),
                                ),
                              ],
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
