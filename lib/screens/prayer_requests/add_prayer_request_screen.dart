import 'package:flutter/material.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/core/utils/validators.dart';
import 'package:faith_path/data/models/prayer_request_model.dart';
import 'package:faith_path/widgets/custom_button.dart';
import 'package:faith_path/widgets/custom_text_field.dart';

class AddPrayerRequestScreen extends StatefulWidget {
  const AddPrayerRequestScreen({super.key});

  @override
  State<AddPrayerRequestScreen> createState() => _AddPrayerRequestScreenState();
}

class _AddPrayerRequestScreenState extends State<AddPrayerRequestScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  String _category = 'Personal';
  bool _isAnonymous = false;

  static const List<String> categories = [
    'Family',
    'Healing',
    'Studies',
    'Guidance',
    'Thanksgiving',
    'Personal',
  ];

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final request = PrayerRequest(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      message: _messageController.text.trim(),
      category: _category,
      isAnonymous: _isAnonymous,
      createdAt: DateTime.now(),
    );

    AppState.instance.addPrayerRequest(request);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Prayer Request')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'Title',
                controller: _titleController,
                validator: (v) => Validators.required(v, fieldName: 'Title'),
              ),
              const SizedBox(height: 16),
              CustomTextField(
                label: 'Intention Message',
                controller: _messageController,
                maxLines: 4,
                validator: (v) => Validators.required(v, fieldName: 'Message'),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _category,
                decoration: const InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
                ),
                items: categories
                    .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                    .toList(),
                onChanged: (v) => setState(() => _category = v!),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Post anonymously'),
                value: _isAnonymous,
                onChanged: (v) => setState(() => _isAnonymous = v),
              ),
              const SizedBox(height: 24),
              CustomButton(label: 'Submit Request', onPressed: _submit),
            ],
          ),
        ),
      ),
    );
  }
}
