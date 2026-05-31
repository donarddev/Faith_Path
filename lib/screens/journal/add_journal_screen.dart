import 'package:flutter/material.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/core/utils/validators.dart';
import 'package:faith_path/data/models/journal_model.dart';
import 'package:faith_path/widgets/custom_button.dart';
import 'package:faith_path/widgets/custom_text_field.dart';

class AddJournalScreen extends StatefulWidget {
  const AddJournalScreen({super.key});

  @override
  State<AddJournalScreen> createState() => _AddJournalScreenState();
}

class _AddJournalScreenState extends State<AddJournalScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _reflectionController = TextEditingController();
  final _verseController = TextEditingController();
  String _mood = 'Peaceful';

  static const List<String> moods = [
    'Peaceful',
    'Grateful',
    'Hopeful',
    'Struggling',
    'Inspired',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _reflectionController.dispose();
    _verseController.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final entry = JournalEntry(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      reflection: _reflectionController.text.trim(),
      mood: _mood,
      createdAt: DateTime.now(),
      relatedVerse: _verseController.text.trim().isEmpty
          ? null
          : _verseController.text.trim(),
    );

    AppState.instance.addJournal(entry);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('New Journal Entry')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'Title',
                controller: _titleController,
                validator: (v) => Validators.required(v, fieldName: 'Title'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Reflection',
                controller: _reflectionController,
                maxLines: 6,
                validator: (v) => Validators.required(v, fieldName: 'Reflection'),
              ),
              const SizedBox(height: 16),
              Text('Mood', style: Theme.of(context).textTheme.labelLarge),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: moods.map((mood) {
                  final selected = _mood == mood;
                  return ChoiceChip(
                    label: Text(mood),
                    selected: selected,
                    onSelected: (_) => setState(() => _mood = mood),
                  );
                }).toList(),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Related Bible Verse (optional)',
                controller: _verseController,
                hint: 'e.g. Psalm 23:1',
              ),
              const SizedBox(height: 28),
              CustomButton(label: 'Save Entry', onPressed: _save),
            ],
          ),
        ),
      ),
    );
  }
}
