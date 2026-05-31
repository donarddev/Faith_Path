import 'package:flutter/material.dart';
import 'package:faith_path/core/services/app_state.dart';
import 'package:faith_path/screens/journal/add_journal_screen.dart';
import 'package:faith_path/screens/journal/journal_detail_screen.dart';
import 'package:faith_path/widgets/empty_state.dart';
import 'package:faith_path/widgets/journal_card.dart';

class JournalScreen extends StatefulWidget {
  const JournalScreen({super.key});

  @override
  State<JournalScreen> createState() => _JournalScreenState();
}

class _JournalScreenState extends State<JournalScreen> {
  @override
  Widget build(BuildContext context) {
    final journals = AppState.instance.journals;

    return Scaffold(
      appBar: AppBar(title: const Text('Spiritual Journal')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const AddJournalScreen()),
          );
          setState(() {});
        },
        icon: const Icon(Icons.add),
        label: const Text('New Entry'),
      ),
      body: journals.isEmpty
          ? EmptyState(
              icon: Icons.book_outlined,
              title: 'Your journal is empty',
              message: 'Write your first reflection to begin your spiritual journal.',
              buttonLabel: 'Write Entry',
              onButtonPressed: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const AddJournalScreen()),
                );
                setState(() {});
              },
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 88),
              itemCount: journals.length,
              itemBuilder: (context, index) {
                final entry = journals[index];
                return JournalCard(
                  entry: entry,
                  onTap: () async {
                    await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => JournalDetailScreen(entry: entry),
                      ),
                    );
                    setState(() {});
                  },
                );
              },
            ),
    );
  }
}
