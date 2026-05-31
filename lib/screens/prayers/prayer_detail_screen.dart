import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/data/models/prayer_model.dart';

class PrayerDetailScreen extends StatelessWidget {
  const PrayerDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final prayer = ModalRoute.of(context)!.settings.arguments as Prayer;

    return Scaffold(
      appBar: AppBar(title: Text(prayer.title)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                prayer.category,
                style: const TextStyle(
                  color: AppColors.accent,
                  fontWeight: FontWeight.w600,
                  fontSize: 13,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              prayer.description,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textSecondary,
                  ),
            ),
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 16),
            Text('Prayer', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            Text(
              prayer.fullText,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.7),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
