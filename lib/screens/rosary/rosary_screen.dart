import 'package:flutter/material.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/data/sample_data/sample_rosary_mysteries.dart';
import 'package:faith_path/widgets/faith_card.dart';

class RosaryScreen extends StatelessWidget {
  const RosaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Rosary Guide')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'How to Pray the Rosary',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Select a mystery set below to view the decades and use the step-by-step guide.',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          ...SampleRosaryMysteries.mysteries.map(
            (mystery) => FaithCard(
              icon: Icons.radio_button_checked,
              title: mystery.name,
              subtitle: 'Prayed on ${mystery.dayPrayed}',
              onTap: () => Navigator.pushNamed(
                context,
                AppRoutes.rosaryDetail,
                arguments: mystery,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
