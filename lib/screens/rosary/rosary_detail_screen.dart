import 'package:flutter/material.dart';
import 'package:faith_path/core/constants/app_colors.dart';
import 'package:faith_path/data/models/rosary_mystery_model.dart';
import 'package:faith_path/data/sample_data/sample_rosary_mysteries.dart';
import 'package:faith_path/widgets/custom_button.dart';

class RosaryDetailScreen extends StatefulWidget {
  const RosaryDetailScreen({super.key});

  @override
  State<RosaryDetailScreen> createState() => _RosaryDetailScreenState();
}

class _RosaryDetailScreenState extends State<RosaryDetailScreen> {
  int _currentStep = 0;
  late RosaryMystery _mystery;

  List<String> get _steps => SampleRosaryMysteries.rosarySteps;

  @override
  Widget build(BuildContext context) {
    _mystery = ModalRoute.of(context)!.settings.arguments as RosaryMystery;
    final progress = (_currentStep + 1) / _steps.length;

    return Scaffold(
      appBar: AppBar(title: Text(_mystery.name)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Prayed on ${_mystery.dayPrayed}',
                    style: Theme.of(context).textTheme.bodySmall),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.lightBeige,
                    color: AppColors.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Step ${_currentStep + 1} of ${_steps.length}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(
                        _steps[_currentStep],
                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                              height: 1.6,
                            ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('The Five Decades', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  ..._mystery.decades.asMap().entries.map(
                        (entry) => Card(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundColor: AppColors.accent.withValues(alpha: 0.2),
                              child: Text('${entry.key + 1}',
                                  style: const TextStyle(
                                      color: AppColors.primary,
                                      fontWeight: FontWeight.bold)),
                            ),
                            title: Text(entry.value.title),
                            subtitle: Text(entry.value.reflection),
                            isThreeLine: true,
                          ),
                        ),
                      ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: CustomButton(
                    label: 'Previous',
                    isOutlined: true,
                    onPressed: _currentStep > 0
                        ? () => setState(() => _currentStep--)
                        : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: CustomButton(
                    label: _currentStep < _steps.length - 1 ? 'Next' : 'Finish',
                    onPressed: () {
                      if (_currentStep < _steps.length - 1) {
                        setState(() => _currentStep++);
                      } else {
                        Navigator.pop(context);
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
