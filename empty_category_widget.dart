import 'package:flutter/material.dart';
import 'package:sizer/sizer.dart';

import '../../../core/app_export.dart';

class EmptyCategoryWidget extends StatelessWidget {
  const EmptyCategoryWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: EdgeInsets.all(8.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Empty state image
            Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
              ),
              clipBehavior: Clip.hardEdge,
              child: CustomImageWidget(
                imageUrl:
                    'https://images.unsplash.com/photo-1493225457124-a3eb161ffa5f?fm=jpg&q=60&w=200&h=200&fit=crop',
                width: 40.w,
                height: 40.w,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 4.h),

            // Title
            Text(
              'Aucune chanson disponible',
              style: AppTheme.lightTheme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.lightTheme.colorScheme.onSurface,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 2.h),

            // Description
            Text(
              'Cette catégorie ne contient pas encore de chansons. Revenez bientôt pour découvrir de nouveaux contenus !',
              style: AppTheme.lightTheme.textTheme.bodyLarge?.copyWith(
                color: AppTheme.lightTheme.colorScheme.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 4.h),

            // Action button
            ElevatedButton.icon(
              onPressed: () {
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  '/home-screen',
                  (route) => false,
                );
              },
              icon: CustomIconWidget(
                iconName: 'home',
                color: Colors.white,
                size: 20,
              ),
              label: const Text(
                'Retour à l\'accueil',
                style: TextStyle(color: Colors.white),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.lightTheme.primaryColor,
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.5.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}