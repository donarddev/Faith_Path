import 'package:flutter/material.dart';
import 'package:faith_path/core/routes/app_routes.dart';
import 'package:faith_path/data/sample_data/sample_saints.dart';
import 'package:faith_path/widgets/saint_card.dart';

class SaintOfTheDayScreen extends StatelessWidget {
  const SaintOfTheDayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Saints')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: SampleSaints.saints.length,
        itemBuilder: (context, index) {
          final saint = SampleSaints.saints[index];
          return SaintCard(
            saint: saint,
            onTap: () => Navigator.pushNamed(
              context,
              AppRoutes.saintDetail,
              arguments: saint,
            ),
          );
        },
      ),
    );
  }
}
