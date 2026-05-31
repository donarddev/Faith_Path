import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/core/services/app_state.dart';

class ConfessionGuideScreen extends StatefulWidget {
  const ConfessionGuideScreen({super.key});

  @override
  State<ConfessionGuideScreen> createState() => _ConfessionGuideScreenState();
}

class _ConfessionGuideScreenState extends State<ConfessionGuideScreen> {
  final Map<String, List<String>> _examinationCategories = {
    'Relationship with God': [
      'Have I prayed daily and attended Mass on Sundays?',
      'Have I put other things before God?',
      'Have I used God\'s name disrespectfully?',
    ],
    'Relationship with Family': [
      'Have I been patient and loving at home?',
      'Have I forgiven family members?',
      'Have I honored my parents and elders?',
    ],
    'Relationship with Others': [
      'Have I been kind to classmates, friends, or coworkers?',
      'Have I gossiped or spoken unkindly?',
      'Have I helped those in need?',
    ],
    'Honesty and Responsibility': [
      'Have I been truthful in words and actions?',
      'Have I completed my duties faithfully?',
      'Have I taken what does not belong to me?',
    ],
    'Thoughts, Words, and Actions': [
      'Have my thoughts been pure and charitable?',
      'Have I controlled anger or harsh speech?',
      'Have I avoided occasions that lead me away from God?',
    ],
  };

  bool _isChecked(String key) => AppState.instance.confessionChecklist[key] ?? false;

  void _toggleCheck(String key, bool? value) {
    setState(() {
      AppState.instance.confessionChecklist[key] = value ?? false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Confession Guide')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InfoCard(
            title: 'What is Confession?',
            content:
                'The Sacrament of Reconciliation is a gift of God\'s mercy. '
                'In confession, we honestly bring our sins to Christ through the priest '
                'and receive forgiveness and grace to begin again.',
          ),
          _InfoCard(
            title: 'Steps before Confession',
            content:
                'Pray for the Holy Spirit\'s light. Review your life with honesty and humility. '
                'Approach confession with trust in God\'s love, not fear.',
          ),
          const SizedBox(height: 8),
          Text('Examination of Conscience',
              style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            'Reflect gently. Your responses stay on this device only for this session.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 12),
          ..._examinationCategories.entries.map((entry) {
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                title: Text(entry.key,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                children: entry.value.map((item) {
                  final key = '${entry.key}::$item';
                  return CheckboxListTile(
                    value: _isChecked(key),
                    onChanged: (v) => _toggleCheck(key, v),
                    title: Text(item, style: const TextStyle(fontSize: 14)),
                    controlAffinity: ListTileControlAffinity.leading,
                  );
                }).toList(),
              ),
            );
          }),
          _InfoCard(
            title: 'During Confession',
            content:
                'Begin with the Sign of the Cross. Tell the priest how long it has been '
                'since your last confession. Confess your sins honestly. Listen to the priest\'s counsel '
                'and receive your penance.',
          ),
          _InfoCard(
            title: 'Act of Contrition',
            content:
                'O my God, I am heartily sorry for having offended You, and I detest all my sins '
                'because they offend You, my God, Who are all-good and deserving of all my love. '
                'I firmly resolve, with the help of Your grace, to sin no more and to avoid the near occasion of sin. Amen.',
          ),
          _InfoCard(
            title: 'After Confession',
            content:
                'Complete your penance with gratitude. Thank God for His mercy. '
                'Ask Mary and your guardian angel to help you live in peace and holiness.',
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String content;

  const _InfoCard({required this.title, required this.content});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.volunteer_activism, color: AppColors.primary, size: 22),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(title, style: Theme.of(context).textTheme.titleMedium),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(content, style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.5)),
          ],
        ),
      ),
    );
  }
}
