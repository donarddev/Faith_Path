import 'package:flutter/material.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/data/models/prayer_model.dart';
import 'package:faith_path/data/sample_data/sample_prayers.dart';
import 'package:faith_path/widgets/prayer_card.dart';

class PrayersScreen extends StatefulWidget {
  const PrayersScreen({super.key});

  @override
  State<PrayersScreen> createState() => _PrayersScreenState();
}

class _PrayersScreenState extends State<PrayersScreen> {
  String _selectedCategory = 'All';

  List<Prayer> get _filteredPrayers {
    if (_selectedCategory == 'All') return SamplePrayers.prayers;
    return SamplePrayers.prayers
        .where((p) => p.category == _selectedCategory)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final categories = ['All', ...SamplePrayers.categories];

    return Scaffold(
      appBar: AppBar(title: const Text('Prayers')),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final cat = categories[index];
                final selected = cat == _selectedCategory;
                return FilterChip(
                  label: Text(cat),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedCategory = cat),
                );
              },
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _filteredPrayers.length,
              itemBuilder: (context, index) {
                final prayer = _filteredPrayers[index];
                return PrayerCard(
                  prayer: prayer,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.prayerDetail,
                    arguments: prayer,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
