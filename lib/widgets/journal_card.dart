import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/data/models/journal_model.dart';

class JournalCard extends StatelessWidget {
  final JournalEntry entry;
  final VoidCallback onTap;

  const JournalCard({super.key, required this.entry, required this.onTap});

  IconData _moodIcon(String mood) {
    switch (mood) {
      case 'Peaceful':
        return Icons.spa_outlined;
      case 'Grateful':
        return Icons.favorite_outline;
      case 'Hopeful':
        return Icons.wb_sunny_outlined;
      case 'Struggling':
        return Icons.cloud_outlined;
      case 'Inspired':
        return Icons.auto_awesome_outlined;
      default:
        return Icons.edit_note;
    }
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(_moodIcon(entry.mood), color: AppColors.primary, size: 20),
                  const SizedBox(width: 8),
                  Text(entry.mood, style: Theme.of(context).textTheme.bodySmall),
                  const Spacer(),
                  Text(_formatDate(entry.createdAt),
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
              const SizedBox(height: 10),
              Text(entry.title, style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 6),
              Text(
                entry.reflection,
                style: Theme.of(context).textTheme.bodySmall,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
